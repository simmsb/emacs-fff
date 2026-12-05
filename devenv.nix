{ pkgs, lib, config, inputs, ... }:

let
  cargo-zigbuild = pkgs.cargo-zigbuild.overrideAttrs (finalAttrs: prev: {
    version = "0.24.1";
    src = pkgs.fetchFromGitHub {
      owner = "rust-cross";
      repo = "cargo-zigbuild";
      tag = "v${finalAttrs.version}";
      hash = "sha256-8kwrI0pPCfFoA9tEsle5X/BBtrHFcfw8cMvStHTYaz4=";
    };
    cargoHash = "sha256-pq09R4V0o99HvcnddaAkY4/0PUtMXL+BRg/nWvO+/GU=";
    # Newer tests write to the cargo-zigbuild cache dir under $HOME.
    preCheck = (prev.preCheck or "") + ''
      export HOME=$(mktemp -d)
    '';
  });
in
{
  packages = with pkgs; [
    just

    zig
    cargo-zigbuild
  ];

  languages.rust = {
    enable = true;
    channel = "stable";
    targets = [ "x86_64-apple-darwin" ];
  };
}

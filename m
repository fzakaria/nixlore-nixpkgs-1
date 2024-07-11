From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.141.3 -> 0.144.4
Date: Thu, 11 Jul 2024 00:18:21 +0000
Message-ID: <324549.c2221753351@nixpkgs.nixlore.dev>
In-Reply-To: <324549@nixpkgs.nixlore.dev>
References: <324549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324549#issuecomment-2221753351
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for people who can't wait to try this version (but don't mind rebuilding the whole world and waiting for it), you can use:
```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=83aaf6183611b2816a35d3d437eb99177d43378f";
    nixpkgs_zed_pr.url = "github:nixos/nixpkgs?ref=f62f4aa5819324640d60158f38c8ed333b4de18f";
    utils.url = "github:numtide/flake-utils";
  };
  outputs = { self, nixpkgs, utils, nixpkgs_zed_pr }: utils.lib.eachDefaultSystem (system:
    let
      pkgs = nixpkgs.legacyPackages.${system};
      zed-editor = pkgs.callPackage "${nixpkgs_zed_pr}/pkgs/by-name/ze/zed-editor/package.nix" { };

      zed-fhs = pkgs.buildFHSUserEnv {
        name = "zed";
        targetPkgs = pkgs:
          [
            zed-editor
          ];
        runScript = "zed";
      };
    in
    {
      devShell = pkgs.mkShell {
        buildInputs = [
          zed-fhs
        ];
      };
    }
  );
}
```
  for 0.144.3 with cachix (x86_64-linux)
```sh
# only use my cachix cache if you trust me or think I'm harmless due to my size
  --extra-substituters https://tmp-zed-editor.cachix.org \
  --extra-trusted-public-keys tmp-zed-editor.cachix.org-1:2DQ+hjnBkcLDsmRpcjq5IY8+A88ctaZ+G7eJRisPQ8Y=
```
```nix
{
  inputs = {
    nixpkgs.url = "github:bbigras/nixpkgs/zed-editor";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs = inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ "x86_64-linux" "aarch64-darwin" "x86_64-darwin" ];
      perSystem = { config, self', inputs', pkgs, system, ... }:
        let
          zed-fhs = pkgs.buildFHSUserEnv {
            name = "zed";
            targetPkgs = pkgs:
              with pkgs; [
                zed-editor
              ];
            runScript = "zed";
          };
        in
        {
          packages.default = zed-fhs;
        };
    };
}
```
or
```sh
nix build \
  --extra-substituters https://tmp-zed-editor.cachix.org \
  --extra-trusted-public-keys tmp-zed-editor.cachix.org-1:2DQ+hjnBkcLDsmRpcjq5IY8+A88ctaZ+G7eJRisPQ8Y= \
  "github:nixos/nixpkgs?ref=d641859cf6c9c74506396720049baf3e68182a41#zed-editor"
```

From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: marimo
Date: Sun, 10 Mar 2024 18:56:39 +0000
Message-ID: <279873.c1987331366@nixpkgs.nixlore.dev>
In-Reply-To: <279873@nixpkgs.nixlore.dev>
References: <279873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279873#issuecomment-1987331366
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, noty sure what I was on about. Easily packages through just pypi (see pr). But with pnpm isn't too much more difficult. Followed what [kiwitalk did](https://github.com/NixOS/nixpkgs/blob/02fb2e43409d5922597ec990d299918bcd8e2d58/pkgs/by-name/ki/kiwitalk/package.nix#L37)

and works just as well
```nix
{
  description = "Marimo as a flake";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs";
  outputs = { self, nixpkgs, flake-utils }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
      };
      python.pkgs = with pkgs.python310Packages; [
        click
        jedi
        markdown
        pymdown-extensions
        pygments
        tomlkit
        uvicorn
        starlette
        websockets
        docutils
        black
      ];
      python.shell = pkgs.python310.withPackages (_: python.pkgs);
      pname = "marimo";
      version = "0.3.1";
      marimo-dev.src = pkgs.fetchFromGitHub {
        owner = "marimo-team";
        repo = pname;
        rev = version;
        sha256 = "sha256-70bMv/J0Q2IeKBAvsO0BmX1d0Mtskus3NEA6GmTp/MU=";
      };
      pnpm-deps = pkgs.stdenvNoCC.mkDerivation {
        pname = "${pname}-pnpm-deps";
        src = "${marimo-dev.src}/frontend";
        inherit version;
        nativeBuildInputs = with pkgs;[
          jq
          moreutils
          nodePackages.pnpm
          cacert
        ];
        installPhase = ''
          export HOME=$(mktemp -d)
          pnpm config set store-dir $out
          pnpm install --frozen-lockfile --ignore-script
          # Remove timestamp and sort the json files.
          rm -rf $out/v3/tmp
          for f in $(find $out -name "*.json"); do
            sed -i -E -e 's/"checkedAt":[0-9]+,//g' $f
            jq --sort-keys . $f | sponge $f
          done
        '';
        dontBuild = true;
        dontFixup = true;
        outputHashMode = "recursive";
        outputHash = {
          x86_64-linux = "sha256-ZdSxMluQBKUxZIP3dMuJEv8GSTUuQrZ18LX2F8HskFM=";
        }.${pkgs.stdenv.system} or (throw "Unsupported system: ${pkgs.stdenv.system}");
      };
    in
    {
      # A Nix environment with your specified packages
      devShell = pkgs.mkShell {
        buildInputs = [ python.shell ];
      };
      packages."${system}" = rec {
        marimo = pkgs.python310Packages.buildPythonApplication rec {
          inherit pname version;
          format = "pyproject";
          nativeBuildInputs = with pkgs.python310Packages; [
            setuptools
            pkgs.util-linux
            pkgs.nodePackages.pnpm
          ];
          propagatedBuildInputs = python.pkgs;
          preBuild = ''
            export HOME=$(mktemp -d)
            cd frontend
            pnpm config set store-dir ${pnpm-deps}
            pnpm install --offline --frozen-lockfile --ignore-script
            pnpm build
            mkdir -p ../marimo/_lsp/
            cp -R dist/* ../marimo/_lsp/
            mkdir -p ../marimo/_static/
            cp -R dist/* ../marimo/_static/
            cd ..
          '';
          src = marimo-dev.src;
        };
        default = marimo;
      };
    };
}
```

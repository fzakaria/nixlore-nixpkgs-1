From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: marimo
Date: Thu, 11 Jan 2024 21:10:45 +0000
Message-ID: <279873.c1887967645@nixpkgs.nixlore.dev>
In-Reply-To: <279873@nixpkgs.nixlore.dev>
References: <279873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279873#issuecomment-1887967645
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a brief stab at it, and you are absolutely correct. PNPM seems like a pain- and this package, in particular, contains something that tries to force PNPM. I don't see a way around this until better, broader support for pnpm or changes are made upstream.

This is the furthest I got
marimo-dev.frontend =
        pkgs.stdenv.mkDerivation {
          name = "marimo-dev.frontend";

          # Use source
          src = "${marimo-dev.src}/frontend";
          buildInputs = [
            pkgs.util-linux
            pkgs.nodePackages.node2nix
            pkgs.nodePackages_latest.pnpm
          ];
          postPatch = ''
            sed -i -e 's/(.*)//g' -e '7353,7360d' pnpm-lock.yaml
            sed -i -e '/"preinstall":/d' package.json
            ${pkgs.pnpm-lock-export}/bin/pnpm-lock-export
          '';
          buildPhase = ''
            node2nix -l package-lock.json
          '';
          # Installing simply means copying all files to the output directory
          installPhase = ''# Build source files and copy them over.
              mkdir -p $out/
              cp *.json $out/
              # lol and but not the flake file since the hash would have to be
              # dependent on itself.
              cp default.nix $out/
              cp node-env.nix $out/
              cp node-packages.nix $out/
          '';
        };

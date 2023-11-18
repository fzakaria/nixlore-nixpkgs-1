From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.editableInstallHook: init
Date: Sat, 18 Nov 2023 23:10:03 +0000
Message-ID: <265375.c1817672694@nixpkgs.nixlore.dev>
In-Reply-To: <265375@nixpkgs.nixlore.dev>
References: <265375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265375#issuecomment-1817672694
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took it for a spin in a flake with the following devshell:
```nix
    devShells = forAllSystems ({ system, pkgs, ... }: rec {
      fix-my-functions = self.packages.${system}.fix-my-functions.overridePythonAttrs (old: with pkgs.python3.pkgs; {
        nativeBuildInputs = old.nativeBuildInputs ++ [
          editableInstallHook
        ];
        nativeCheckInputs = [
          pytest
          pdoc3
          pytest
          python-lsp-server
        ] ++ python-lsp-server.optional-dependencies.all;
      });
      default = fix-my-functions;
    });
```
Works quite well, LGTM.

Future work might consider adding a helper function which applies such an override

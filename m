From: "clot27" <clot27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pylyzer-0.0.51
Date: Mon, 22 Apr 2024 12:02:19 +0000
Message-ID: <295735.c2069218860@nixpkgs.nixlore.dev>
In-Reply-To: <295735@nixpkgs.nixlore.dev>
References: <295735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295735#issuecomment-2069218860
X-GitHub-Login: clot27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uttarayan21 How can I integrate that overlay in my flake.nix? it currently looks something like this:
```
{
  description = "A Nix-flake-based Python development environment";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = {
    self,
    nixpkgs,
  }: let
    supportedSystems = ["x86_64-linux"];
    forEachSupportedSystem = f:
      nixpkgs.lib.genAttrs supportedSystems (system:
        f {
          pkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = true;
          };
        });
  in {
    devShells = forEachSupportedSystem ({pkgs}: {
      default = pkgs.mkShell {
        packages = with pkgs; [
          python312
          uv
          pre-commit
          rustc
          cargo
          pylyzer # Not working
        ];
        shellHook = ''
          export PIP_NO_BINARY="ruff"
        '';
      };
    });
  };
}

```
I have installed rustc, cargo 1.75 through a different rust flake.nix.

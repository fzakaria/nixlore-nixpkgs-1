From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spyder IDE crashes on start
Date: Sun, 17 Dec 2023 08:45:02 +0000
Message-ID: <270899.c1859075559@nixpkgs.nixlore.dev>
In-Reply-To: <270899@nixpkgs.nixlore.dev>
References: <270899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270899#issuecomment-1859075559
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not quite sure how the backporting process works 😅 but I can look into it.

Personally I got my setup working with this flake.nix (using https://github.com/nix-community/pyproject.nix):
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/master";
    systems.url = "github:nix-systems/default";
    pyproject-nix = {
      url = "github:nix-community/pyproject.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    devenv.url = "github:cachix/devenv";
  };

  nixConfig = {
    extra-trusted-public-keys = "devenv.cachix.org-1:w1cLUi8dv3hnoSPGAuibQv+f9TZLr6cv/Hm9XgU50cw=";
    extra-substituters = "https://devenv.cachix.org";
  };

  outputs = { self, nixpkgs, devenv, systems, pyproject-nix, ... } @ inputs:
    let
      forEachSystem = nixpkgs.lib.genAttrs (import systems);
    in
    {
      packages = forEachSystem (system: {
        devenv-up = self.devShells.${system}.default.config.procfileScript;
      });

      devShells = forEachSystem
        (system:
          let
            pkgs = nixpkgs.legacyPackages.${system};
            project = pyproject-nix.lib.project.loadPyproject {
              projectRoot = ./.;
            };
            python = pkgs.python3;
            pythonEnv = python.withPackages (project.renderers.withPackages { inherit python; });
          in
          {
            default = devenv.lib.mkShell {
              inherit inputs pkgs;
              modules = [
                {
                  packages =
                    (with pkgs; [ ruff ])
                    ++ [ pythonEnv ];
                }
              ];
            };
          });
    };
}

```
and this pyproject.toml:
```toml
[project]
name = "[redacted]"
version = "0.0.0"
description = "[redacted]"
readme = "README.md"

dependencies = [
  "ortools",
  "requests",
  "parse",
  "python-lsp-server",
  "python-lsp-ruff",
  "pylsp-mypy",
  "flake8",
  "spyder-kernels",
  "pyls-spyder",
  "spyder",
]

[tool.pylsp-mypy]
strict = true

```

not guaranteed to be minimal

From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python environment with `matplotlib` and `jupyter` causes run-time Qt version conflicts in LXQt desktop environment
Date: Tue, 30 Jul 2024 18:07:58 +0000
Message-ID: <299385.c2258921171@nixpkgs.nixlore.dev>
In-Reply-To: <299385@nixpkgs.nixlore.dev>
References: <299385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299385#issuecomment-2258921171
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I have a very related problem. 

My set-up is:

`flake.nix`
```nix
{
  description = "Reproducer";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-24.05";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
        myPyPkgs = pkgs.python3Packages;

        base-dependencies = with myPyPkgs; [ matplotlib numpy ];
        bad-jupyter = with myPyPkgs; [ jupyter ];
        good-jupyter = with myPyPkgs; [ pkgs.jupyter ];

      in {
        devShells.default = pkgs.mkShell {
          nativeBuildInputs = base-dependencies;
        };

        devShells."badJupyter" = pkgs.mkShell {
          nativeBuildInputs = base-dependencies ++ bad-jupyter;
        };

        devShells."goodJupyter" = pkgs.mkShell {
          nativeBuildInputs = base-dependencies ++ good-jupyter;
        };

      });
}
```
`flake.lock`
```nix
{
  "nodes": {
    "flake-utils": {
      "inputs": {
        "systems": "systems"
      },
      "locked": {
        "lastModified": 1710146030,
        "narHash": "sha256-SZ5L6eA7HJ/nmkzGG7/ISclqe6oZdOZTNoesiInkXPQ=",
        "owner": "numtide",
        "repo": "flake-utils",
        "rev": "b1d9ab70662946ef0850d488da1c9019f3a9752a",
        "type": "github"
      },
      "original": {
        "owner": "numtide",
        "repo": "flake-utils",
        "type": "github"
      }
    },
    "nixpkgs": {
      "locked": {
        "lastModified": 1722221733,
        "narHash": "sha256-sga9SrrPb+pQJxG1ttJfMPheZvDOxApFfwXCFO0H9xw=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "12bf09802d77264e441f48e25459c10c93eada2e",
        "type": "github"
      },
      "original": {
        "id": "nixpkgs",
        "ref": "nixos-24.05",
        "type": "indirect"
      }
    },
    "root": {
      "inputs": {
        "flake-utils": "flake-utils",
        "nixpkgs": "nixpkgs"
      }
    },
    "systems": {
      "locked": {
        "lastModified": 1681028828,
        "narHash": "sha256-Vy1rq5AaRuLzOxct8nz4T6wlgyUR7zLU309k9mBC768=",
        "owner": "nix-systems",
        "repo": "default",
        "rev": "da67096a3b9bf56a91d16901293e51ba5b49a27e",
        "type": "github"
      },
      "original": {
        "owner": "nix-systems",
        "repo": "default",
        "type": "github"
      }
    }
  },
  "root": "root",
  "version": 7
}
```

`main.py`
```py
import matplotlib.pyplot as plt
import numpy as np

arr = np.ones((12, 12))
plt.imshow(arr)
plt.savefig("foobar.png")
```


When I run
```
nix develop .
python3 main.py
```
all is good.

When I run
```
nix develop .#badJupyter
python3 main.py
```
I get:
```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```
When I run
```
nix develop .#goodJupyter
python3 main.py
```
all is good again.

@lovek323 @veprbl, do you have any insights on this? Apparently `python3Packages.jupyter` is without maintainers at the moment.

Currently `python3Packages.jupyter` just packages https://pypi.org/project/jupyter/ from PyPI which installs all kind of things including a qtconsole which is probably incompatible with other Nix components.

What shall we do? Does it make sense to remove `python3Packages.jupyter` and just point to the `jupyter` package?

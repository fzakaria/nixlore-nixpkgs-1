From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FreeCAD: libmount error on start up (nixos-unstable)
Date: Fri, 31 May 2024 16:12:15 +0000
Message-ID: <316204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316204
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When attempting to launch FreeCAD, an error is printed to the log, and very few options are available in the application proper.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch FreeCAD using the following flake.nix
```
{
  inputs = {
    flakeUtils.url = "github:numtide/flake-utils";
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };
  outputs = { self, ... } @ inputs:
    inputs.flakeUtils.lib.eachSystem [ "x86_64-linux" ] (system:
      let
        pkgs = import inputs.nixpkgs {
          inherit system;
        };

      in rec {
        devShells = {
          # The activation script can be used as dev-shell
          default = with pkgs; mkShell {
            buildInputs = [
              freecad
            ];
          };
        };

        devShell = devShells.default;
      }
    );
}
```
and the following flake.lock (for reproducibility, it is simply the most current versions as of this post):
```
{
  "nodes": {
    "flakeUtils": {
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
        "lastModified": 1716948383,
        "narHash": "sha256-SzDKxseEcHR5KzPXLwsemyTR/kaM9whxeiJohbL04rs=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "ad57eef4ef0659193044870c731987a6df5cf56b",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "flakeUtils": "flakeUtils",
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
2. Note the error in the log and stdout:
```
ddon Manager Warning: Could not import QtWebEngineWidgets -- README data will display as text-only
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/3ii8im8kp432qmr9pbzr5lzsphslzv7q-shiboken2-5.15.11/lib/python3.11/site-packages/shiboken2/files.dir/shibokensupport/feature.py", line 139, in _import
    return original_import(name, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
<class 'ImportError'>: /nix/store/g1kaiwnzbhm50gfi1i903s4wga91ws1q-util-linux-2.39.2-lib/lib/libmount.so.1: version `MOUNT_2_40' not found (required by /nix/store/c2v6ycn0sjcpx9ww8x7j4ima6xnpssry-glib-2.80.2/lib/libgio-2.0.so.0)
/nix/store/g1kaiwnzbhm50gfi1i903s4wga91ws1q-util-linux-2.39.2-lib/lib/libmount.so.1: version `MOUNT_2_40' not found (required by /nix/store/c2v6ycn0sjcpx9ww8x7j4ima6xnpssry-glib-2.80.2/lib/libgio-2.0.so.0)
connect failed: No such file or directory
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/3ii8im8kp432qmr9pbzr5lzsphslzv7q-shiboken2-5.15.11/lib/python3.11/site-packages/shiboken2/files.dir/shibokensupport/feature.py", line 139, in _import
    return original_import(name, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
<class 'ImportError'>: /nix/store/g1kaiwnzbhm50gfi1i903s4wga91ws1q-util-linux-2.39.2-lib/lib/libmount.so.1: version `MOUNT_2_40' not found (required by /nix/store/c2v6ycn0sjcpx9ww8x7j4ima6xnpssry-glib-2.80.2/lib/libgio-2.0.so.0)
/nix/store/g1kaiwnzbhm50gfi1i903s4wga91ws1q-util-linux-2.39.2-lib/lib/libmount.so.1: version `MOUNT_2_40' not found (required by /nix/store/c2v6ycn0sjcpx9ww8x7j4ima6xnpssry-glib-2.80.2/lib/libgio-2.0.so.0)
```
### Expected behavior
To launch properly without error, such as the version in nixos-23.11

### Screenshots
![Screenshot_20240531_110751-1](https://github.com/NixOS/nixpkgs/assets/1538622/33743704-f628-4afd-87f2-5a2b2192e1b2)

### Additional context
N/A

### Notify maintainers

@viric @gebner @AndersonTorres

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.87, NixOS, 23.11 (Tapir), 23.11.20240421.a5e4bbc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-unstable, nixpkgs-unstable"`
 - channels(omnipotententity): `"nixpkgs"`
 - nixpkgs: `/home/omnipotententity/.nix-defexpr/channels/nixpkgs`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316204

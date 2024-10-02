From: "PlasmaShift" <PlasmaShift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dkjson
Date: Wed, 02 Oct 2024 17:19:53 +0000
Message-ID: <345965.c2389205130@nixpkgs.nixlore.dev>
In-Reply-To: <345965@nixpkgs.nixlore.dev>
References: <345965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345965#issuecomment-2389205130
X-GitHub-Login: PlasmaShift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also having this isssue

```nix
dkjson-2.8.tar.gz> 100 17442  100 17442    0     0  14862      0  0:00:01  0:00:01 --:--:-- 14869
error: hash mismatch in fixed-output derivation '/nix/store/xldxkrh87vnxpdm3si720c49771jmrva-dkjson-2.8.tar.gz.drv':
         specified: sha256-CfpgoEECteMiqwa51Zt6oPKcChnHVCFfikHzoWT5SUs=
            got:    sha256-JOjNO+uRwchh63uz+8m9QYu/+a1KpdBHGBYlgjajFTI=
error: 1 dependencies of derivation '/nix/store/86q933a9bmx1j2g1jg54vc7kha56y0b7-luajit2.1-dkjson-2.8-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z3q6mngf9c1k38jfbx31p3bqq9jnpris-luajit2.1-lua-lsp-0.1.0-2.drv' failed to build
copying path '/nix/store/ggmvjwbxpw9hg2ap7r53dqvv9h8pr42d-nixos-render-docs-0.0' from 'https://cache.nixos.org'
error: 1 dependencies of derivation '/nix/store/cpwddikkabjp6ldabzh1yd16spm4zwn4-neovim-0.10.1.drv' failed to build
copying path '/nix/store/b9czbq78g8ng05ysfvwfs3gklzxp5qnk-python3.12-pygobject-3.48.2' from 'https://cache.nixos.org'
error: 1 dependencies of derivation '/nix/store/86j4v6avgmphx0wpkn4y810l0fphjdv0-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sn9yqhszs33cpd75qd2yb07i6n6mmnr7-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/npg7p1h1bgirgm72rz3abmsif3yqrp6n-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h9hjwdx3k1kr5bvmdb4zbiwpnjal2npx-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/965yqzqin4s0gx3m8g08cl158vvi6kwc-nixos-system-DragonDesktop-24.11.20241001.27e30d1.drv' failed to build








┏━ 1 Errors: 
┃ error: hash mismatch in fixed-output derivation '/nix/store/xldxkrh87vnxpdm3si720c…
┃          specified: sha256-CfpgoEECteMiqwa51Zt6oPKcChnHVCFfikHzoWT5SUs=
┃             got:    sha256-JOjNO+uRwchh63uz+8m9QYu/+a1KpdBHGBYlgjajFTI=
┣━ Dependency Graph:
``` 
In my flake.lock file
```nix
    "nixpkgs": {
      "locked": {
        "lastModified": 1727348695,
        "narHash": "sha256-J+PeFKSDV+pHL7ukkfpVzCOO7mBSrrpJ3svwBFABbhI=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "1925c603f17fc89f4c8f6bf6f631a802ad85d784",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "nixpkgs-stable": {
      "locked": {
        "lastModified": 1727672256,
        "narHash": "sha256-9/79hjQc9+xyH+QxeMcRsA6hDyw6Z9Eo1/oxjvwirLk=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "1719f27dd95fd4206afb9cec9f415b539978827e",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-24.05",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "nixpkgs-stable_2": {
      "locked": {
        "lastModified": 1727672256,
        "narHash": "sha256-9/79hjQc9+xyH+QxeMcRsA6hDyw6Z9Eo1/oxjvwirLk=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "1719f27dd95fd4206afb9cec9f415b539978827e",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-24.05",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "nixpkgs_2": {
      "locked": {
        "lastModified": 1727802920,
        "narHash": "sha256-HP89HZOT0ReIbI7IJZJQoJgxvB2Tn28V6XS3MNKnfLs=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "27e30d177e57d912d614c88c622dcfdb2e6e6515",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "nixpkgs_3": {
      "locked": {
        "lastModified": 1725194671,
        "narHash": "sha256-tLGCFEFTB5TaOKkpfw3iYT9dnk4awTP/q4w+ROpMfuw=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "b833ff01a0d694b910daca6e2ff4a3f26dee478c",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixpkgs-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "emacs-overlay": "emacs-overlay",
        "fine-cmdline": "fine-cmdline",
        "home-manager": "home-manager",
        "hyprland": "hyprland",
        "hyprland-plugins": "hyprland-plugins",
        "nixos-cosmic": "nixos-cosmic",
        "nixpkgs": "nixpkgs_2",
        "stylix": "stylix"
      }
    },
```

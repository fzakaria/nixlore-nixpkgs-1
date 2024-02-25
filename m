From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] river-filtile: init at 1.2.1
Date: Sun, 25 Feb 2024 19:06:52 +0000
Message-ID: <291392.c1963031650@nixpkgs.nixlore.dev>
In-Reply-To: <291392@nixpkgs.nixlore.dev>
References: <291392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291392#issuecomment-1963031650
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typically we test a package by running
```shell
[~/Desktop]$ nix build --show-trace --print-build-logs <nixpkgs local root>#<package name>
```
where

- `<nixpkgs local root>`  is the full path of the directory of your local Nixpkgs clone (where you will find `flake.nix`) **without** the ending slash `/`;
- `<package name>` is the name you gave to the package.
  - Usually it is the same name you put on `<nixpkgs local root>/pkgs/top-level/all-packages.nix`, like:
     ```nix
        river-filtile = callPackage ../applications/misc/river-filtile/default.nix { };
     ```
    or the most  typical alternative

     ```nix
        river-filtile = callPackage ../applications/misc/river-filtile { };
     ```
Since RFC 140, this is largely simplified: instead of using `pkgs/applications/misc/river-filtile/default.nix`, you throw this same file into `pkgs/by-name/ri/river-filtile/package.nix` (and **do not touch** all-packages.nix).

**Warning**: always `git add .` before running the building command above.

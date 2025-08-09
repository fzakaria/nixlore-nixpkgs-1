From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-pijul: init
Date: Sat, 09 Aug 2025 17:09:19 +0000
Message-ID: <405600.c3171929733@nixpkgs.nixlore.dev>
In-Reply-To: <405600@nixpkgs.nixlore.dev>
References: <405600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405600#issuecomment-3171929733
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relatedly (not required for the scope of `nix-prefetch-pijul`) with the choice of `remote` over `url` to match the Pijul API, should `fetchpijul` switch too?
```console
$ pijul clone --help
Clones an existing pijul repository

Usage: pijul clone [OPTIONS] <REMOTE> [PATH] [SALT]

Arguments:
  <REMOTE>  Clone this remote
  [PATH]    Path where to clone the repository. If missing, the inferred name of the remote repository is used
  [SALT]    
```
It would be a breaking change, but currently, nothing is using `fetchpijul` (which I would hope tooling like `nix-prefetch-pijul` could help.
```console
$ rg "fetchpijul"
pkgs/build-support/fetchpijul/nix-prefetch-pijul
4:name="fetchpijul"

pkgs/build-support/fetchpijul/default.nix
15:    name ? "fetchpijul",

pkgs/top-level/all-packages.nix
517:  fetchpijul = callPackage ../build-support/fetchpijul { };

pkgs/tools/package-management/nix-prefetch-scripts/default.nix
79:  nix-prefetch-pijul = mkPrefetchScript "pijul" ../../../build-support/fetchpijul/nix-prefetch-pijul [
```

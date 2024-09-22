From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.zstd: init at 0-unstable-2020-06-03
Date: Sun, 22 Sep 2024 15:59:05 +0000
Message-ID: <343489.rc1770584479@nixpkgs.nixlore.dev>
In-Reply-To: <343489.patch.10c8d2b894ab@nixpkgs.nixlore.dev>
References: <343489@nixpkgs.nixlore.dev> <343489.patch.10c8d2b894ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343489#discussion_r1770584479
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -29,6 +29,8 @@ lib.packagesFromDirectoryRecursive {
>  
>    tree-sitter-langs = callPackage ./manual-packages/tree-sitter-langs { final = self; };
>  
> +  zstd = callPackage ./manual-packages/zstd/package.nix { inherit (pkgs) stdenv zstd; };

nit:

- by convention, package.nix should be renamed to default.nix
- stdenv does not need to be inherited

```suggestion
  zstd = callPackage ./manual-packages/zstd { inherit (pkgs) zstd; };
```

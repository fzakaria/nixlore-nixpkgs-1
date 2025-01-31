From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.lua: init at 0-unstable-2025-01-27
Date: Fri, 31 Jan 2025 18:20:10 +0000
Message-ID: <378241.rc1937741176@nixpkgs.nixlore.dev>
In-Reply-To: <378241.patch.ec5a00eea798@nixpkgs.nixlore.dev>
References: <378241@nixpkgs.nixlore.dev> <378241.patch.ec5a00eea798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378241#discussion_r1937741176
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -17,6 +17,8 @@ lib.packagesFromDirectoryRecursive {
>  
>    elpaca = callPackage ./manual-packages/elpaca { inherit (pkgs) git; };
>  
> +  lua = callPackage ./manual-packages/lua/package.nix { inherit (pkgs) stdenv lua; };

```suggestion
  lua = callPackage ./manual-packages/lua { inherit (pkgs) lua; };
```

Please also move this line after lsp-bridge to keep them sorted.

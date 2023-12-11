From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Mon, 11 Dec 2023 00:19:35 +0000
Message-ID: <270537.rc1421848367@nixpkgs.nixlore.dev>
In-Reply-To: <270537.patch.090b929b8ab9@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.patch.090b929b8ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1421848367
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -148,10 +159,131 @@ in
> [...]
> +            filterAttrs supported (readDir subdirectory);
> +
> +          directoryEntryToPackageEntries = basename: type:
> +            let
> +              path = subdirectory + "/${basename}";
> +            in
> +            {
> +              name = removeSuffix ".nix" basename;

Very minor bug, but I think it's important to conform to the docs: If a directory ends with `.nix`, it would turn into an attribute name without the `.nix`.

It's probably best to have completely separate code branches for files and directories.

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Tue, 05 Dec 2023 01:31:36 +0000
Message-ID: <270537.rc1414736222@nixpkgs.nixlore.dev>
In-Reply-To: <270537.patch.090b929b8ab9@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.patch.090b929b8ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1414736222
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -148,10 +160,193 @@ in
> [...]
> +            filterAttrs supported (readDir subdirectory);
> +
> +          directoryEntryToPackageEntries = basename: type:
> +            let
> +              path = subdirectory + "/${basename}";
> +            in
> +            {
> +              name = replaceStrings [ ".nix" ] [ "" ] basename;

Use `hasSuffix ".nix"` and `removeSuffix ".nix"` instead. The `replaceStrings` is slightly incorrect because it can also replace parts of the beginning of the string.

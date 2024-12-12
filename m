From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.packagesFromDirectoryRecursive: refactor (v2)
Date: Thu, 12 Dec 2024 23:02:39 +0000
Message-ID: <361424.rc1883005417@nixpkgs.nixlore.dev>
In-Reply-To: <361424.patch.065b48084f27@nixpkgs.nixlore.dev>
References: <361424@nixpkgs.nixlore.dev> <361424.patch.065b48084f27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361424#discussion_r1883005417
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -361,51 +364,29 @@ in
> [...]
> -        in
> -        if pathExists defaultPackagePath
> -        then callPackage defaultPackagePath { }
> -        else mapAttrs'
> -          (directoryEntryToAttrPair path)
> -          (packageDirectoryEntries path);
> +      inherit (lib) concatMapAttrs removeSuffix;
> +      inherit (lib.path) append;

Usually this would be added to the very top of this file, but after thinking about it, the performance benefit is also there if you do it here. In any case, that's a tiny detail and not worth nitpicking over further :)

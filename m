From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.packagesFromDirectoryRecursive: refactor (v2)
Date: Sat, 04 Jan 2025 13:39:26 +0000
Message-ID: <361424.rc1903101404@nixpkgs.nixlore.dev>
In-Reply-To: <361424.patch.065b48084f27@nixpkgs.nixlore.dev>
References: <361424@nixpkgs.nixlore.dev> <361424.patch.065b48084f27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361424#discussion_r1903101404
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -361,51 +364,29 @@ in
> [...]
> -        if pathExists defaultPackagePath
> -        then callPackage defaultPackagePath { }
> -        else mapAttrs'
> -          (directoryEntryToAttrPair path)
> -          (packageDirectoryEntries path);
> +      inherit (lib) concatMapAttrs removeSuffix;
> +      inherit (lib.path) append;
> +      defaultPath = append directory "package.nix";

Previously `directory` could be a string but this forces it to be a path.
But I guess this change is heading in the right direction and users should adapt?

for e.g. https://github.com/9999years/git-prole/blob/68b4ba943a4bbb3d8452c67bbf50b0ba3f58956a/nix/makePackages.nix#L12

thought I could do `append /. "string-dir"` and pass it as the directory, but it is not allowed either.

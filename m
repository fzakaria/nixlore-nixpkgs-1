From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.packagesFromDirectoryRecursive: refactor (v2)
Date: Wed, 29 Jan 2025 23:42:07 +0000
Message-ID: <361424.rc1934813568@nixpkgs.nixlore.dev>
In-Reply-To: <361424.rc1903101404@nixpkgs.nixlore.dev>
References: <361424@nixpkgs.nixlore.dev> <361424.rc1903101404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361424#discussion_r1934813568
X-GitHub-Login: 9999years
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

This seems like a pretty pointless limitation that makes it very hard to interface with various parts of Nix, which is pretty lackadaisical about what it considers to be a path:

- `outPath` on derivations and Flake inputs is not a path.
- Derivations can be coerced to their `outPath` in string interpolation, but that produces strings, not paths.
- `builtins.path`, bizarrely, returns a string instead of a path (not that the documentation makes this clear).

This is a frustrating change, especially since `lib.path.append` is defined as generic concatenation with `+` anyways, just with error messages where there weren't any before.

One reason I wanted to support strings with the original implementation is strings make it a lot easier to avoid footguns like https://github.com/NixOS/nix/issues/9428 which can (for industrial use cases) lead to gigabytes of data being uselessly copied around the Nix store. The fact that strings can be used with `builtins.readDir` and `builtins.pathExists` without copying paths to the Nix store is a feature, not a bug!

From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.packagesFromDirectoryRecursive: refactor (v2)
Date: Sun, 12 Jan 2025 09:36:21 +0000
Message-ID: <361424.rc1912407693@nixpkgs.nixlore.dev>
In-Reply-To: <361424.rc1903101404@nixpkgs.nixlore.dev>
References: <361424@nixpkgs.nixlore.dev> <361424.rc1903101404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361424#discussion_r1912407693
X-GitHub-Login: nicoonoclaste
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

Oof, good point, that wasn't an intended regression; if it was, at the very least it should be documented as such.

On the one hand, pushing for more-structured path handling makes sense.  On the other, breaking an API present in stable releases (esp. in a relatively-subtle way) is not how I'd prefer to push that forward.

I'll shortly prepare a PR to fix this, thanks a lot for the report.
PS: “shortly” might take longer than expected, everything hurts today  :grimacing:

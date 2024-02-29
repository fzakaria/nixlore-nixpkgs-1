From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] zfs: rename zfsStable -> zfs_2_2; zfsUnstable -> zfs_unstable; remove enableUnstable option in favor of package
Date: Thu, 29 Feb 2024 01:00:47 +0000
Message-ID: <291951.rc1506857429@nixpkgs.nixlore.dev>
In-Reply-To: <291951.patch.29a1b11f916e@nixpkgs.nixlore.dev>
References: <291951@nixpkgs.nixlore.dev> <291951.patch.29a1b11f916e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291951#discussion_r1506857429
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28729,13 +28729,13 @@ with pkgs;
> [...]
>      configFile = "user";
>    };
> -  zfsUnstable = callPackage ../os-specific/linux/zfs/unstable.nix {
> +  zfs_unstable = callPackage ../os-specific/linux/zfs/unstable.nix {
>      configFile = "user";
>    };
> -  zfs = zfsStable;
> +  zfs = zfs_2_2;

This is the one annoying unanticipated edge case with RFC 140. I do like how it encourages refactorings though: In this case a `pkgs.zfsVersions` like described in https://github.com/NixOS/nixpkgs/pull/287918#issuecomment-1939243084 would work great, I'd love to see that, it's my recommendation here.

However, merging this PR as is indeed won't break master (I have [a PR](https://github.com/NixOS/nixpkgs/pull/290743) to make this clearer), but we really shouldn't normalise merging with red checks (that's how we ended up with https://github.com/NixOS/nixpkgs/issues/289649).

Instead I'd like to improve the error messages and documentation to show how such refactorings can be done (and manually responding to pings as here until then).

Edit: Now opened https://github.com/NixOS/nixpkgs/pull/292214 to document this better

---

As a last resort, it's also possible to weaken the check for new packages to not trigger in such cases. This will be easy to do once the code for the automated migration is in place (working on it). I hope this won't be necessary with the improved error message/docs though.

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] zfs: rename zfsStable -> zfs_2_2; zfsUnstable -> zfs_unstable; remove enableUnstable option in favor of package
Date: Thu, 29 Feb 2024 02:33:17 +0000
Message-ID: <291951.rc1506920465@nixpkgs.nixlore.dev>
In-Reply-To: <291951.rc1506857429@nixpkgs.nixlore.dev>
References: <291951@nixpkgs.nixlore.dev> <291951.rc1506857429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291951#discussion_r1506920465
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

> Package sets also have downsides: they are more awkward to overlay and adding aliases requires foregoing all the tooling builtin to `aliases.nix` and manually dealing with `allowAliases`.

Oh yeah that's a good point. I just opened https://github.com/NixOS/nixpkgs/pull/292214 to have a better recommendation that can be applied more generally. Shouldn't be a problem with that.

> One alternative that to consider (nowhere near an opinion) is changing pkgs/by-name migration check to add a comment to the PR when merging is still “okay but discouraged”, rather than a failing check.

That's a good idea, I'll keep it in mind and might use it if this becomes a bigger problem. For now I'm hoping the PR I just opened will give a good path forward, and once merged I intend to change the CI check to link to that documentation.

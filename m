From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] zfs: rename zfsStable -> zfs_2_2; zfsUnstable -> zfs_unstable; remove enableUnstable option in favor of package
Date: Thu, 29 Feb 2024 02:26:18 +0000
Message-ID: <291951.rc1506916893@nixpkgs.nixlore.dev>
In-Reply-To: <291951.rc1506857429@nixpkgs.nixlore.dev>
References: <291951@nixpkgs.nixlore.dev> <291951.rc1506857429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291951#discussion_r1506916893
X-GitHub-Login: amarshall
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

> In this case a pkgs.zfsVersions

This is the opposite of what is described in [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/c6caed479a521fd96b847d287c3fbdc611ffdca3/pkgs/README.md#package-naming, that suggests multiple versions should be top-level (the example in the doc being `json-c_0_9`, never suggesting package sets. Package sets also have downsides: they are more awkward to overlay and adding aliases requires foregoing all the tooling builtin to `aliases.nix` and manually dealing with `allowAliases`.

> we really shouldn't normalise merging with red checks

Agreed, and I appreciate the pause given here (and in another recent PR of mine that renamed—fortunately it was amenable to migration and so it was done (and in general I like pkgs/by-name).

One alternative to consider (nowhere near an opinion) is changing pkgs/by-name migration check to add a comment to the PR when merging is still “okay but discouraged”, rather than a failing check.

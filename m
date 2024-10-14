From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `tmp.nix`: mount `/tmp` on a `tmpfs`
Date: Mon, 14 Oct 2024 21:09:32 +0000
Message-ID: <338181.rc1800139513@nixpkgs.nixlore.dev>
In-Reply-To: <338181.rc1796853714@nixpkgs.nixlore.dev>
References: <338181@nixpkgs.nixlore.dev> <338181.rc1796853714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338181#discussion_r1800139513
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -359,6 +359,9 @@
>  - The `antennas` package and the `services.antennas` module have been
>    removed as they only work with `tvheadend` (see above).
>  
> +- `/tmp` is now mounted on a `tmpfs`, which is more in-line with both the File Hierarchy Standard (FHS) and most distros.
> +  - `nix-daemon` will be manually set to use `/var/tmp` on Linux, although this should ultimately be configured better by `nix` itself.

The "tmp on tmpfs" change: (https://github.com/NixOS/nixpkgs/pull/338181/commits/94d970d3e07d384515eb96ca8dd0dd79ba53c27f)

Like mentioned in my latest comment, I am not quite sure where to change Nix-daemon its default TMPDIR. I did check `nixos/modules/config/nix.nix` and `nixos/modules/services/system/nix-daemon.nix`. Once I figure that out I'll make that secondary change and reorder the commits.
Perhaps we should even wait for https://github.com/NixOS/nix/issues/8995

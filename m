From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `tmp.nix`: mount `/tmp` on a `tmpfs`
Date: Tue, 15 Oct 2024 14:40:02 +0000
Message-ID: <338181.rc1801315870@nixpkgs.nixlore.dev>
In-Reply-To: <338181.rc1796853714@nixpkgs.nixlore.dev>
References: <338181@nixpkgs.nixlore.dev> <338181.rc1796853714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338181#discussion_r1801315870
X-GitHub-Login: benaryorg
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

I think [around the `CA_BUNDLE` env var override](https://github.com/NixOS/nixpkgs/blob/02e5f3cda511d5096a1d0334396591660efb2361/nixos/modules/services/system/nix-daemon.nix#L190) would do nicely since [the `nix.envVars` option seems to be applied on a wider scale](https://github.com/NixOS/nixpkgs/blob/02e5f3cda511d5096a1d0334396591660efb2361/nixos/modules/services/system/nix-daemon.nix#L242) which would affect much more than just the nix-daemon.

Adding a separate option for this probably isn't necessary since one can `lib.mkForce` that specific environment variable[citation needed].

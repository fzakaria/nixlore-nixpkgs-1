From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: allow running shellcheck on generated systemd scripts
Date: Fri, 07 Jun 2024 10:10:42 +0000
Message-ID: <311394.rc1630983866@nixpkgs.nixlore.dev>
In-Reply-To: <311394.r2104164969@nixpkgs.nixlore.dev>
References: <311394@nixpkgs.nixlore.dev> <311394.r2104164969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311394#discussion_r1630983866
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -871,12 +872,12 @@ in
> [...]
> -          ${cfgZfs.package}/bin/zpool scrub -w ${
> +          ${cfgZfs.package}/bin/zpool scrub -w "${
>              if cfgScrub.pools != [] then
>                (concatStringsSep " " cfgScrub.pools)
>              else
>                "$(${cfgZfs.package}/bin/zpool list -H -o name)"
> -            }
> +            }"

This is not correct. Notice the mode where it does `concatStringsSep`. This change will cause them all to be one argument to `zpool scrub`, which will break. They need to be separate args.

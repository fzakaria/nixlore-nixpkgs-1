From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: allow running shellcheck on generated systemd scripts
Date: Sat, 29 Jun 2024 12:54:13 +0000
Message-ID: <311394.rc1659811228@nixpkgs.nixlore.dev>
In-Reply-To: <311394.rc1630983866@nixpkgs.nixlore.dev>
References: <311394@nixpkgs.nixlore.dev> <311394.rc1630983866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311394#discussion_r1659811228
X-GitHub-Login: phaer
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

Sorry, I only saw this notification now. I think your assumption is correct; thanks for the catch @ElvishJerricco. Its just that I am in a train right now and won't be able to properly test this on a zfs machine for a good week, when I return home

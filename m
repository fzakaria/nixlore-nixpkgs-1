From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: allow running shellcheck on generated systemd scripts
Date: Fri, 07 Jun 2024 10:23:07 +0000
Message-ID: <311394.rc1630997357@nixpkgs.nixlore.dev>
In-Reply-To: <311394.rc1630983866@nixpkgs.nixlore.dev>
References: <311394@nixpkgs.nixlore.dev> <311394.rc1630983866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311394#discussion_r1630997357
X-GitHub-Login: r-vdp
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

@phaer I think we don't need the quotes around the nix interpolation, do we? It should be sufficient to properly quote the generated bash code.

Could you test if that works? I think you made this change because of your zfs config, right?

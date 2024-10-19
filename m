From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: fix shellcheck findings with enableStrictShellChecks enabled
Date: Sat, 19 Oct 2024 00:36:00 +0000
Message-ID: <349560.rc1807122814@nixpkgs.nixlore.dev>
In-Reply-To: <349560.patch.0594e3ec56df@nixpkgs.nixlore.dev>
References: <349560@nixpkgs.nixlore.dev> <349560.patch.0594e3ec56df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349560#discussion_r1807122814
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -869,7 +870,7 @@ in
>              if cfgScrub.pools != [] then
>                (lib.concatStringsSep " " cfgScrub.pools)
>              else
> -              "$(${cfgZfs.package}/bin/zpool list -H -o name)"
> +              "\"$(${cfgZfs.package}/bin/zpool list -H -o name)\""

This is not correct. This is passing all pool names as a single argument. That one argument is a string with newlines between each pool name, but it's one argument and `zpool scrub` will not accept it.

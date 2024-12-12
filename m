From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: allow disabling the -d flag during zpool import
Date: Thu, 12 Dec 2024 04:02:32 +0000
Message-ID: <364171.rc1881349637@nixpkgs.nixlore.dev>
In-Reply-To: <364171.rc1881199743@nixpkgs.nixlore.dev>
References: <364171@nixpkgs.nixlore.dev> <364171.rc1881199743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364171#discussion_r1881349637
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -58,6 +58,7 @@ let
>    # (eventually) boot even with a degraded pool.
>    importLib = {zpoolCmd, awkCmd, pool}: let
>      devNodes = if pool != null && cfgZfs.pools ? ${pool} then cfgZfs.pools.${pool}.devNodes else cfgZfs.devNodes;
> +    devArgs = if devNodes != null then "-d \"${devNodes}\"" else "";

done

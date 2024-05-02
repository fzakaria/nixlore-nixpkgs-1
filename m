From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plex: Harden plex service
Date: Thu, 02 May 2024 00:38:16 +0000
Message-ID: <293118.rc1586949719@nixpkgs.nixlore.dev>
In-Reply-To: <293118.rc1586927836@nixpkgs.nixlore.dev>
References: <293118@nixpkgs.nixlore.dev> <293118.rc1586927836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293118#discussion_r1586949719
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/plex.nix b/nixos/modules/services/misc/plex.nix
> @@ -93,6 +93,15 @@ in
> [...]
>        };
>  
> +      accelerationDevices = mkOption {
> +        type = types.listOf types.str;
> +        default = [];
> +        description = ''
> +          A list of device paths to hardware acceleration devices that Plex should
> +          have access to. This is useful for transcoding media files.

Yeah, makes perfect sense. Maybe the default could be a subset of devices which are common, even going forward worth state version greater than 24.04

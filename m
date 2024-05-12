From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plex: Harden plex service
Date: Sun, 12 May 2024 02:49:06 +0000
Message-ID: <293118.rc1597539394@nixpkgs.nixlore.dev>
In-Reply-To: <293118.rc1586927836@nixpkgs.nixlore.dev>
References: <293118@nixpkgs.nixlore.dev> <293118.rc1586927836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293118#discussion_r1597539394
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

Ok, made the default allow all, and added an example.

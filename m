From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plex: Harden plex service
Date: Fri, 03 May 2024 07:48:06 +0000
Message-ID: <293118.rc1588859624@nixpkgs.nixlore.dev>
In-Reply-To: <293118.rc1586927836@nixpkgs.nixlore.dev>
References: <293118@nixpkgs.nixlore.dev> <293118.rc1586927836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293118#discussion_r1588859624
X-GitHub-Login: pbsds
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

we just crossed the "no more breaking changes" timelimit, so the cutouf would have to be 24.11.

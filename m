From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gphoto2: Add option for group name
Date: Sat, 08 Mar 2025 21:04:20 +0000
Message-ID: <296832.rc1986154921@nixpkgs.nixlore.dev>
In-Reply-To: <296832.rc1986152508@nixpkgs.nixlore.dev>
References: <296832@nixpkgs.nixlore.dev> <296832.rc1986152508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296832#discussion_r1986154921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgphoto2/package.nix b/pkgs/by-name/li/libgphoto2/package.nix
> @@ -1,20 +1,25 @@
> [...]
> +  curl,
> +  libxml2,
> +  gd,
>  }:
> -
> +let
> +  inherit (nixos { }) config;
> +  group = config.programs.gphoto2.group or "camera";

The option already has a fallback but I thought we need this when where are not on a nixos system and just use nixpkgs. Not sure if we then eval the module system just for that.

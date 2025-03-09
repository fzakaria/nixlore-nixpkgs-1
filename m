From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gphoto2: Add option for group name
Date: Sun, 09 Mar 2025 10:22:34 +0000
Message-ID: <296832.rc1986283729@nixpkgs.nixlore.dev>
In-Reply-To: <296832.rc1986152508@nixpkgs.nixlore.dev>
References: <296832@nixpkgs.nixlore.dev> <296832.rc1986152508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296832#discussion_r1986283729
X-GitHub-Login: l0b0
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

Hmh, writing a test it turns out I don't know how to get the current `config.programs.gphoto2.group` value in `pkgs/by-name/li/libgphoto2/package.nix`. I've tried a few variants, but I don't understand how other packages are getting [things like `config.pulseaudio`](https://github.com/l0b0/nixpkgs/blob/gphoto2-group-name-config/pkgs/by-name/ae/aegisub/package.nix#L37-L37) seemingly without descending into `config.services` first.

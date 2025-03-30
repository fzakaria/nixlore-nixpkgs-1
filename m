From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gphoto2: Add option for group name
Date: Sun, 30 Mar 2025 09:42:06 +0000
Message-ID: <296832.rc2020110894@nixpkgs.nixlore.dev>
In-Reply-To: <296832.rc1986152508@nixpkgs.nixlore.dev>
References: <296832@nixpkgs.nixlore.dev> <296832.rc1986152508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296832#discussion_r2020110894
X-GitHub-Login: bjornfor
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

I think that will work.

However, I'm not so happy about having to rebuild software just to change group config. In your PR message you say the point is to not use magic string in config, but that can be solved by hardcoding the group in the package and making a read-only NixOS option that propagates that value.

Alternatively, if you really want to be able to change the group in NixOS config, I think the option docstring should warn about the rebuild cost.

Note: this is not me blocking the PR, but I'm not comfortable approving it either. If anyone else think it's fine, they can merge.

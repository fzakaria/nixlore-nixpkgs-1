From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gphoto2: Add option for group name
Date: Fri, 22 Mar 2024 13:56:26 +0000
Message-ID: <296832.rc1535628227@nixpkgs.nixlore.dev>
In-Reply-To: <296832@nixpkgs.nixlore.dev>
References: <296832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296832#discussion_r1535628227
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgphoto2/default.nix b/pkgs/development/libraries/libgphoto2/default.nix
> @@ -14,7 +15,10 @@
>  , libxml2
>  , gd
>  }:
> -
> +let
> +  inherit (nixos {}) config;
> +  group = config.programs.gphoto2.group;

Won't this reference the default value and not the one from the users' nixos config? Maybe it's better to make the option read-only (I think that's possible), so that at least the magic string goes away?

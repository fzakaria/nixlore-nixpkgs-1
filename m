From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprpaper: 0.6.0 -> 0.7.0
Date: Sun, 05 May 2024 19:44:53 +0000
Message-ID: <309255.rc1590397451@nixpkgs.nixlore.dev>
In-Reply-To: <309255.patch.470a55471207@nixpkgs.nixlore.dev>
References: <309255@nixpkgs.nixlore.dev> <309255.patch.470a55471207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309255#discussion_r1590397451
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprpaper/default.nix b/pkgs/applications/window-managers/hyprwm/hyprpaper/default.nix
> @@ -2,28 +2,39 @@
> [...]
> +, pcre
> +, pcre2
>  , pkg-config
> +, util-linux
>  , wayland
>  , wayland-protocols
>  , wayland-scanner
> +, debug ? false

why make this an argument? im sure those who want to specifically build a debug version can use `hyprpaper.overrideAttrs { cmakeBuildType = "Debug"; }` over `hyprpaper.override { debug = true; }`

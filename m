From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/icons: add `fallbackThemes` option
Date: Sun, 29 Sep 2024 06:02:07 +0000
Message-ID: <345057.rc1779916709@nixpkgs.nixlore.dev>
In-Reply-To: <345057.rc1779451516@nixpkgs.nixlore.dev>
References: <345057@nixpkgs.nixlore.dev> <345057.rc1779451516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345057#discussion_r1779916709
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/icons.nix b/nixos/modules/config/xdg/icons.nix
> @@ -13,6 +13,14 @@
>          [XDG Icon Theme specification](https://specifications.freedesktop.org/icon-theme-spec/icon-theme-spec-latest.html).
>        '';
>      };
> +    xdg.icons.fallbackThemes = lib.mkOption {
> +      type = lib.types.listOf lib.types.str;
> +      default = [];
> +      description = ''
> +        Names of the fallback icon/cursor themes, in order of preference, to be used when no other icon can be found.

On Fedora, it's a part of libXcursor package (which doesn't look like a good decision given that xcb-cursor, wayland-cursor and even toolkits use it too)
https://src.fedoraproject.org/rpms/libXcursor/blob/rawhide/f/libXcursor.spec#_69

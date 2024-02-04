From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: unstable-2022-11-06 -> 1.2.0, resholve
Date: Sun, 04 Feb 2024 01:37:34 +0000
Message-ID: <285233.rc1477157857@nixpkgs.nixlore.dev>
In-Reply-To: <285233.patch.cee13123c01a@nixpkgs.nixlore.dev>
References: <285233@nixpkgs.nixlore.dev> <285233.patch.cee13123c01a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285233#discussion_r1477157857
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
> @@ -15,73 +16,233 @@ let
> [...]
> +        "exo-open"
> +        "gconftool-2"
> +        "gdbus"
> +        "gio"
> +        "gnome-open"
> +        "gvfs-open"
> +        "qtxdg-mat"
> +        "xdg-email-hook.sh"

Looks like this is a user-definable hook. I think this should at least leave a breadcrumb that anyone who needs this should put a script of this name on PATH before invoking, o r update this expression to support passing in a package for this (and only set the fake when it isn't supplied)
```suggestion
        # xdg-email supports this user-definable hook. If you need it:
        # 1. Put a script of this name on PATH before you invoke
        # 2. Update this expression to make this a passable argument
        #     (but still add it to fake here when it isn't passed)
        "xdg-email-hook.sh"
```

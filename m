From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/icons: add `fallbackThemes` option
Date: Sun, 29 Sep 2024 05:27:03 +0000
Message-ID: <345057.rc1779912119@nixpkgs.nixlore.dev>
In-Reply-To: <345057.rc1779451516@nixpkgs.nixlore.dev>
References: <345057@nixpkgs.nixlore.dev> <345057.rc1779451516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345057#discussion_r1779912119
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

> Looks like you are right https://web.archive.org/web/20021017204142/http://www.freedesktop.org/standards/icon-theme-spec/icon-theme-spec.html#directory_layout

It seems they have a leftover which might be the reason it's still alive (copypasting to newly created themes): https://gitlab.freedesktop.org/xdg/default-icon-theme/-/blob/master/spec/icon-theme-spec.xml?ref_type=heads#L676

> Yeah, so our options for naming here are "slightly too generic" and "slightly too specific". I think I prefer the more generic one, because it at least covers all the potential weirdness this can cause.

The only problem is that it might be quite confusing to the user, especially if other distros name it such as [default-cursors](https://archlinux.org/packages/extra/any/default-cursors/). At least Fedora should have a similar package and I guess it's also named with cursors in the name...

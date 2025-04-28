From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/i18n: add `extraLocales` option
Date: Mon, 28 Apr 2025 15:06:19 +0000
Message-ID: <356477.rc2063872424@nixpkgs.nixlore.dev>
In-Reply-To: <356477.rc2063816569@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev> <356477.rc2063816569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477#discussion_r2063872424
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
> @@ -118,6 +118,29 @@
> [...]
> +            builtins.map
> +              (l: (lib.replaceStrings [ "utf8" "utf-8" "UTF8" ] [ "UTF-8" "UTF-8" "UTF-8" ] l) + "/UTF-8")
> +              (
> +                [ config.i18n.defaultLocale ]
> +                ++ config.i18n.extraLocales
> +                ++ (lib.attrValues (lib.filterAttrs (n: v: n != "LANGUAGE") config.i18n.extraLocaleSettings))
> +              )
> +          )) != [ ]

Ok, refactored it into an aggregated variable.

I removed the default value description, but kept the other description and example because I think it should still be useful for future maintainers.

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/i18n: add `extraLocales` option
Date: Mon, 28 Apr 2025 14:42:06 +0000
Message-ID: <356477.rc2063816569@nixpkgs.nixlore.dev>
In-Reply-To: <356477.patch.07dde5f4c468@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev> <356477.patch.07dde5f4c468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477#discussion_r2063816569
X-GitHub-Login: doronbehar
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

BTW I'm sorry to be so demanding, but: Do you think you can define this function externally? It is very repetitive. Also, perhaps the `supportedLocales.defaultText` that also copy pastes this logic almost precisely, can be removed since this option is now hidden? What do you think? It could be a great improvement I think.

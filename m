From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/i18n: add `extraLocales` option
Date: Sun, 27 Apr 2025 19:57:10 +0000
Message-ID: <356477.rc2062710164@nixpkgs.nixlore.dev>
In-Reply-To: <356477.rc2062689561@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev> <356477.rc2062689561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477#discussion_r2062710164
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
> @@ -118,6 +118,25 @@
> [...]
> +          )) != [ ]
> +        )
> +        ''
> +          It looks like that you've overriden `i18n.supportedLocales`, but
> +          forgot to include some locales specified in `i18n.defaultLocale`,
> +          `i18n.extraLocales` or `i18n.extraLocaleSettings`. If you're trying to
> +          install additional locales, use `i18n.extraLocales` instead.
> +        '';

IMO this is more complexity than it's worth. The warning is meant to gently nudge the user to a better option in case they were mis-using it, rather than to serve as a versatile diagnostic tool. If you're getting this warning, the likely best course of action for you is to migrate to `extraLocales`.

But let me know what you think.

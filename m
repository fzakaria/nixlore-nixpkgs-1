From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/i18n: add `extraLocales` option
Date: Sun, 27 Apr 2025 18:00:42 +0000
Message-ID: <356477.rc2062689561@nixpkgs.nixlore.dev>
In-Reply-To: <356477.patch.07dde5f4c468@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev> <356477.patch.07dde5f4c468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477#discussion_r2062689561
X-GitHub-Login: doronbehar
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

Hmm I know I am sort of asking for perhaps too much. Would it be possible to generate a slightly more detailed warning message? Maybe tell the user _which_ setting (`i18n.defaultLocale`, `i18n.extraLocales` or `i18n.extraLocaleSettings`) includes which locale that is missing from `supportedLocales`? TBH I'm not sure exactly how to implement this, but I am under the impression you are pretty competent and can figure out how to do that :).

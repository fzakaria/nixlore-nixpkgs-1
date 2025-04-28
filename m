From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/i18n: add `extraLocales` option
Date: Mon, 28 Apr 2025 08:55:34 +0000
Message-ID: <356477.rc2063220000@nixpkgs.nixlore.dev>
In-Reply-To: <356477.patch.07dde5f4c468@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev> <356477.patch.07dde5f4c468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477#discussion_r2063220000
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
> @@ -100,6 +118,25 @@
> [...]
> +              )
> +          )) != [ ]
> +        )
> +        ''
> +          It looks like that you've overriden `i18n.supportedLocales`, but
> +          forgot to include some locales specified in `i18n.defaultLocale`,
> +          `i18n.extraLocales` or `i18n.extraLocaleSettings`. If you're trying to
> +          install additional locales, use `i18n.extraLocales` instead.

> IMO this is more complexity than it's worth. The warning is meant to gently nudge the user to a better option in case they were mis-using it, rather than to serve as a versatile diagnostic tool. If you're getting this warning, the likely best course of action for you is to migrate to `extraLocales`.
> 
> But let me know what you think.

Hmm well, you have a point - if we want to discourage people from using `supportedLocales`, then a versatile diagnostic would be too much indeed. However, the warning message doesn't reflect this aim of ours. First of all, I wonder, is it possible to mark an option as deprecated? In addition to `visible = false;`? Such that any user using it explicitly will get a warning evaluation message?

Eitherway, maybe the following rephrasing would be a bit better:

```suggestion
          `i18n.supportedLocales` is deprecated in favor of `i18n.extraLocales`,
          and it seems you are using `i18n.supportedLocales` and forgot to include
          some locales specified in `i18n.defaultLocale`, `i18n.extraLocales` or
          `i18n.extraLocaleSettings`. If you're trying to install additional
          locales not specified in use ``i18n.defaultLocale` or
          `i18n.extraLocaleSettings`, consider adding only those locales to
          `i18n.extraLocales`.
```

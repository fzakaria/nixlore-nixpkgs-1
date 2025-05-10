From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: non UTF-8 locales are broken
Date: Sat, 10 May 2025 02:07:59 +0000
Message-ID: <404758.c2868223357@nixpkgs.nixlore.dev>
In-Reply-To: <404758@nixpkgs.nixlore.dev>
References: <404758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404758#issuecomment-2868223357
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  It shouldn't warn you unless your supportedLocales is missing some locales that you configured elsewhere.

Aah, indeed, turns out my LC_TIME was missing.

The warning is very misleading though:

```
evaluation warning: `i18n.supportedLocales` is deprecated in favor of `i18n.extraLocales`,
                    and it seems you are using `i18n.supportedLocales` and forgot to
                    include some locales specified in `i18n.defaultLocale`,
                    `i18n.extraLocales` or `i18n.extraLocaleSettings`.

                    If you're trying to install additional locales not specified in
                    `i18n.defaultLocale` or `i18n.extraLocaleSettings`, consider adding
                    only those locales to `i18n.extraLocales`.
```

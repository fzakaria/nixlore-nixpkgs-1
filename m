From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/i18n: add `extraLocales` option
Date: Sun, 27 Apr 2025 10:19:45 +0000
Message-ID: <356477.c2833371488@nixpkgs.nixlore.dev>
In-Reply-To: <356477@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477#issuecomment-2833371488
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I would agree that `i18n.supportedLocales` is rather un-intuitive. 

I've searched through GitHub for occurrences of `supportedLocales` and I've actually found a few instances where the user forgot to add some locales to `supportedLocales`, which shows how easy it is to mis-use it.

We could make `i18n.supportedLocales` less of a footgun by adding asserts, but IMO it's still rather cumbersome and error-prone to have to verbosely repeat all the locales twice in separate options.

IMO `supportedLocales` should generally be discouraged, because I can't think of a use-case where the user would want to *remove* locales installed by `defaultLocale` and `extraLocaleSettings`. Pretty much *100%* of the time, the user would want to *append* to that list. And `extraLocales` would give them exactly that, in a way that is easy to understand (without having to trigger run-time asserts).

While adding asserts would definitely help, IMO adding an option with a narrowly-scoped blast radius that better covers the common (and possibly *only*) use-case is a lot more beginner-friendly.

In the future, maybe we can simply hide `supportedLocales` from the documentation with `visible = false`.

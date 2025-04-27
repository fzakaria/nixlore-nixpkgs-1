From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/i18n: add `extraLocales` option
Date: Sun, 27 Apr 2025 10:55:19 +0000
Message-ID: <356477.c2833386353@nixpkgs.nixlore.dev>
In-Reply-To: <356477@nixpkgs.nixlore.dev>
References: <356477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356477#issuecomment-2833386353
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> without having to trigger run-time asserts

Technically these are called eval*-time.

> IMO it's still rather cumbersome and error-prone to have to verbosely repeat all the locales twice in separate options.

Cumbersome I agree, but not error-prone if the evaluation would protect you against forgetting locales.

> IMO `supportedLocales` should generally be discouraged, because I can't think of a use-case where the user would want to _remove_ locales installed by `defaultLocale` and `extraLocaleSettings`. Pretty much _100%_ of the time, the user would want to _append_ to that list. And `extraLocales` would give them exactly that, in a way that is easy to understand (without having to trigger run-time asserts).
> 
> While adding asserts would definitely help, IMO adding an option with a narrowly-scoped blast radius that better covers the common (and possibly _only_) use-case is a lot more beginner-friendly.
> 
> In the future, maybe we can simply hide `supportedLocales` from the documentation with `visible = false`.

I agree that in general, with this PR merged as it is, `supportedLocales` is not needed at all, and could be hidden / deprecated / removed. Why not take that step even now? We could also even mark this option as renamed to `extraLocales`, and maybe find a way to somehow put an evaluation warning message that explains the previous behavior and the current behavior you are aiming at, which I agree is much more intuitive and beginner friendly.

I also think that even the changes in their current state should be documented in the manual or at least in the release notes.

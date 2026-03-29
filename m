From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: LANGUAGE is not processed properly
Date: Sun, 29 Mar 2026 23:26:45 +0000
Message-ID: <409306.c4151305317@nixpkgs.nixlore.dev>
In-Reply-To: <409306@nixpkgs.nixlore.dev>
References: <409306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409306#issuecomment-4151305317
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened #504742 and then closed it as not planned after [a comment](https://github.com/NixOS/nixpkgs/issues/504742#issuecomment-4151005845) from @0n-s and as a duplicate (somewhat) of this issue

I came to the same conclusion of @gravndal :
> `LANGUAGE` really can't be trivially parsed into a list of valid locales. Even if you write some function that's a perfect one-to-one match with gettext's behaviour, you also need to encode historic data about locales that have at some point been renamed (however rare that is)

However, I think it is a reasonable implementation.

I'm thinking of making it parse the `LANGUAGE` value and to install for each, if valid, every locales that could be matched as per https://www.gnu.org/software/gettext/manual/html_node/The-LANGUAGE-variable.html, which would mean in my understanding at maximum all whose prefix match (i.e. `i18n.extraLocaleSettings.LANGUAGE = "en:fr"` would install `en_*` and `fr_*`)

The alternative to installing `en_*` and `fr_*` would be to actually call `gettext` with each parsed element and determine which exact locale it expects

This implementation could also share parts with a warning mechanism which would raise a warning if the algorithm couldn't match any locale with one or more of the parsed `LANGUAGE` value

If accepted, I could reopen #504742

---

However, https://github.com/NixOS/nixpkgs/issues/504742#issuecomment-4151005845 from @0n-s :

> LANGUAGE, strictly speaking, doesn't have anything to do with locales (as in, the locale functionality of the C library). It is used by the gettext library to specify languages, but it works perfectly well without it since it doesn't depend on having the locale available in the C library.
> 
> E.g. if you are on GNOME, you can open a Czech-translated version of Settings, regardless of whether you have a Czech locale installed, like so:
> ```
> LANGUAGE='cs:en_GB:en_US' gnome-control-center
> ```
> 
> In the previous discussion on this I mentioned that a matching locale for LC\_CTYPE must be provided, but that was just me misreading gettext docs.

I do not know to which extent does `LANGUAGE` not rely on any installed locale, but if it doesn't in any case, then my suggestion is pointless and the current implementation is good as is **but** `extraLocaleSettings.documentation` :

https://github.com/NixOS/nixpkgs/blob/7a71fd422935cf6ea2b302b6056bce67c4d55cc8/nixos/modules/config/i18n.nix#L100-L104

Would benefit from a precision

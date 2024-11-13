From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages: deprecate 'format = "other/pyproject"'
Date: Wed, 13 Nov 2024 12:41:59 +0000
Message-ID: <355654.rc1840202172@nixpkgs.nixlore.dev>
In-Reply-To: <355654.rc1840163584@nixpkgs.nixlore.dev>
References: <355654@nixpkgs.nixlore.dev> <355654.rc1840163584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355654#discussion_r1840202172
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -154,6 +154,7 @@ in
>  , ... } @ attrs:
>  
>  assert (pyproject != null) -> (format == null);
> +assert lib.assertMsg (format != "other") "${namePrefix}${attrs.pname}: `format = \"other\"` is deprecated. Use `pyproject = false` instead.";

> Since these changes are just replacements, and the release included is 25.05 in 6 months, I think we could throw an error.

That will still be a show stopper for people using unstable channel. Such changes are not completely unacceptable, but we generally don't do this.

> We easily miss warnings, and I'm exhausted of pointing them out in reviews.

Ofborg will turn it into an error so such new patterns won't be accepted into Nixpkgs.

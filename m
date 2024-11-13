From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages: deprecate 'format = "other/pyproject"'
Date: Wed, 13 Nov 2024 12:19:39 +0000
Message-ID: <355654.rc1840163584@nixpkgs.nixlore.dev>
In-Reply-To: <355654.patch.a85486a681e0@nixpkgs.nixlore.dev>
References: <355654@nixpkgs.nixlore.dev> <355654.patch.a85486a681e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355654#discussion_r1840163584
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

Might be better to keep `lib.warn` for a release, and change to assert/throw in the next.

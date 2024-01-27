From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] writeShellApplication: Document and extend arguments
Date: Sat, 27 Jan 2024 03:14:00 +0000
Message-ID: <280592.rc1468288728@nixpkgs.nixlore.dev>
In-Reply-To: <280592.rc1452753743@nixpkgs.nixlore.dev>
References: <280592@nixpkgs.nixlore.dev> <280592.rc1452753743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280592#discussion_r1468288728
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -152,19 +152,30 @@ rec {
>      , meta ? { }
>      , allowSubstitutes ? false
>      , preferLocalBuild ? true
> -    }:
> +    , ...
> +    }@args:

The `...` pattern where you pick certain arguments and forward the rest to some `mkDerivation`-derivative is just a bit too full of holes imo:
- It makes typos not trigger an error, since `mkDerivation` happily accepts pretty much any value and uses them as environment variables.
- It makes it so that you can't use new `mkDerivation` attributes in case they happen to conflict with the picked arguments (what if `mkDerivation` gets a `destination` attribute with different semantics?).
  - And similarly, if somebody passes some derivation attribute, but later that becomes a picked-out function argument, stuff might break.
- It makes the distinction between the stable function interface and internals less clear. In particular setting derivation attributes has the potential to break stuff, whereas the function arguments don't.
- It makes the code less maintainable and harder to understand. Updating function arguments now requires changes in two parts of the code and some thinking. Solutions have [been proposed](https://github.com/NixOS/nix/pull/5590) to this, but I think we should just design better interfaces instead

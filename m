From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl540: fix cross compilation
Date: Sat, 21 Jun 2025 08:13:10 +0000
Message-ID: <418640.rc2159974680@nixpkgs.nixlore.dev>
In-Reply-To: <418640.rc2159974398@nixpkgs.nixlore.dev>
References: <418640@nixpkgs.nixlore.dev> <418640.rc2159974398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418640#discussion_r2159974680
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
> @@ -317,15 +317,23 @@ stdenv.mkDerivation (
> [...]
>        owner = "arsv";
>        repo = "perl-cross";
>        rev = crossVersion;
> -      sha256 = "sha256-TVDLxw8ctl64LSfLfB4/WLYlSTO31GssSzmdVfqkBmg=";
> +      hash = "sha256-mG9ny+eXGBL4K/rXqEUPSbar+4Mq4IaQrGRFIHIyAAw=";
>      };
> +    patches = [
> +      (fetchurl {

Ok, I've just noticed the bootstrapping comment. Shouldn't it be vendored then?

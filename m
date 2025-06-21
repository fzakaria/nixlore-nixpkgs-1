From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl540: fix cross compilation
Date: Sat, 21 Jun 2025 13:48:00 +0000
Message-ID: <418640.rc2160042689@nixpkgs.nixlore.dev>
In-Reply-To: <418640.rc2159974398@nixpkgs.nixlore.dev>
References: <418640@nixpkgs.nixlore.dev> <418640.rc2159974398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418640#discussion_r2160042689
X-GitHub-Login: alyssais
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

It should be vendored regardless of bootstrapping concerns, since the PR is unmerged.  From pkgs/README.md:

> When adding patches in this manner you should be reasonably sure that the used URL is stable. Patches referencing open pull requests will change when the PR is updated and code forges (such as GitHub) usually garbage collect commits that are no longer reachable due to rebases/amends.

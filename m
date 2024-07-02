From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: warn if clang's `--target` option is used on a wrapped compiler
Date: Tue, 02 Jul 2024 19:55:26 +0000
Message-ID: <323869.rc1663087046@nixpkgs.nixlore.dev>
In-Reply-To: <323869.r2154737486@nixpkgs.nixlore.dev>
References: <323869@nixpkgs.nixlore.dev> <323869.r2154737486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323869#discussion_r1663087046
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -54,6 +54,9 @@ while (( "$n" < "$nParams" )); do
>                  c++*) isCxx=1 ;;
>              esac
>              ;;
> +        -target | --target=*)

Would it not make more sense to do this in the Clang wrapper, where we already have handling for -target?

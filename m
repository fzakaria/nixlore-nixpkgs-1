From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Wed, 15 May 2024 04:15:35 +0000
Message-ID: <311836.rc1600918059@nixpkgs.nixlore.dev>
In-Reply-To: <311836@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1600918059
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/default.nix b/pkgs/development/compilers/llvm/17/default.nix
> @@ -405,6 +408,11 @@ in let
>            url = "https://github.com/macports/macports-ports/raw/acd8acb171f1658596ed1cf25da48d5b932e2d19/lang/llvm-17/files/0042-mbstate_t-not-defined.patch";
>            hash = "sha256-jo+DYA6zuSv9OH3A0bYwY5TlkWprup4OKQ7rfK1WHBI=";
>          })
> +      ] ++ lib.optionals stdenv.hostPlatform.isOpenBSD [
> +        # See https://lists.boost.org/boost-bugs/2015/07/41690.php and
> +        # https://github.com/boostorg/log/commit/c98b1f459add14d5ce3e9e63e2469064601d7f71
> +        # for a description of an analogou problem an fix for Boost.
> +        ../common/libcxx/openbsd.patch

https://github.com/llvm/llvm-project/pull/92186

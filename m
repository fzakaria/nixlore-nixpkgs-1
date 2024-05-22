From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: enable single-binary build on FreeBSD
Date: Wed, 22 May 2024 09:25:49 +0000
Message-ID: <313517.rc1609615649@nixpkgs.nixlore.dev>
In-Reply-To: <313517.patch.52fd0f93dfff@nixpkgs.nixlore.dev>
References: <313517@nixpkgs.nixlore.dev> <313517.patch.52fd0f93dfff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313517#discussion_r1609615649
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -42,6 +42,12 @@ stdenv.mkDerivation rec {
> [...]
>      # https://lists.gnu.org/archive/html/bug-coreutils/2024-03/msg00089.html
>      ./fix-test-failure-musl.patch
> +  ] ++ [
> +    # https://lists.gnu.org/archive/html/bug-coreutils/2024-05/msg00037.html
> +    # This is not precisely the patch provided - this is a diff of the Makefile.in
> +    # after the patch was applied and autoreconf was run, since adding autoreconf
> +    # here causes infinite recursion.
> +    ./fix-mix-flags-deps-libintl.patch

Unconditional patches usually go before conditional ones.

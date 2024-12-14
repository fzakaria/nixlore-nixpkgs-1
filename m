From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] racket: refactor and add features, 8.14 -> 8.15, mark Darwin as `badPlatforms`
Date: Sat, 14 Dec 2024 19:16:46 +0000
Message-ID: <365194.rc1885361885@nixpkgs.nixlore.dev>
In-Reply-To: <365194.patch.1f9350c3e465@nixpkgs.nixlore.dev>
References: <365194@nixpkgs.nixlore.dev> <365194.patch.1f9350c3e465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365194#discussion_r1885361885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/racket/minimal.nix b/pkgs/development/interpreters/racket/minimal.nix
> @@ -1,25 +1,137 @@
> [...]
> +        --replace /bin/rm ${coreutils}/bin/rm \
> +        --replace /bin/true ${coreutils}/bin/true
> +    done
> +
> +    # The configure script forces using `libtool -o` as AR on Darwin. But, the
> +    # `-o` option is only available from Apple libtool. GNU ar works here.
> +    substituteInPlace src/ChezScheme/zlib/configure \
> +        --replace 'ARFLAGS="-o"' 'AR=ar; ARFLAGS="rc"'

same here

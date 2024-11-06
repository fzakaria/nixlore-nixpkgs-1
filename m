From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keydb: skip flaky "Active defrag edge case" test
Date: Wed, 06 Nov 2024 00:24:20 +0000
Message-ID: <353417.rc1830241018@nixpkgs.nixlore.dev>
In-Reply-To: <353417.patch.3a95a22230ed@nixpkgs.nixlore.dev>
References: <353417@nixpkgs.nixlore.dev> <353417.patch.3a95a22230ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353417#discussion_r1830241018
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keydb/package.nix b/pkgs/by-name/ke/keydb/package.nix
> @@ -89,7 +89,8 @@ stdenv.mkDerivation (finalAttrs: {
>        --no-latency \
>        --timeout 2000 \
>        --clients $NIX_BUILD_CORES \
> -      --tags -leaks ${if tlsSupport then "--tls" else ""}
> +      --tags -leaks \
> +      --skiptest "Active defrag edge case" ${if tlsSupport then "--tls" else ""}

Nit:

As a reader, it's a bit weird to have the last arg on the same line as the skiptest. I feel like this could be organised better with one arg per line.

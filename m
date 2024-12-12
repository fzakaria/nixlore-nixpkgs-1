From: "Conni2461" <Conni2461@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keydb: skip flaky "Active defrag edge case" test
Date: Thu, 12 Dec 2024 11:03:21 +0000
Message-ID: <353417.rc1881856524@nixpkgs.nixlore.dev>
In-Reply-To: <353417.rc1830241018@nixpkgs.nixlore.dev>
References: <353417@nixpkgs.nixlore.dev> <353417.rc1830241018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353417#discussion_r1881856524
X-GitHub-Login: Conni2461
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

should be better readable

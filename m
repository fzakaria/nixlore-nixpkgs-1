From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: fix build for FreeBSD
Date: Tue, 18 Mar 2025 14:53:24 +0000
Message-ID: <387520.rc2001250908@nixpkgs.nixlore.dev>
In-Reply-To: <387520.patch.f4299e69b382@nixpkgs.nixlore.dev>
References: <387520@nixpkgs.nixlore.dev> <387520.patch.f4299e69b382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387520#discussion_r2001250908
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nss/generic.nix b/pkgs/development/libraries/nss/generic.nix
> @@ -114,6 +121,11 @@ stdenv.mkDerivation rec {
> [...]
> +    ''
> +    + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
> +      -DOS=${host_system} \
> +    ''
> +    + ''
>          -Duse_system_zlib=1 \
>          --enable-libpkix \
>          -j $NIX_BUILD_CORES \

This actually isn't a mass rebuild, but if we're going to `staging` I would like to make the list of argument in Nix and then splice in bash, rather than directly making in bash.

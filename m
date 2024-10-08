From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpsl: fix Darwin cross-compilation
Date: Tue, 08 Oct 2024 00:48:12 +0000
Message-ID: <347007.rc1791041848@nixpkgs.nixlore.dev>
In-Reply-To: <347007.patch.ebd240410fbd@nixpkgs.nixlore.dev>
References: <347007@nixpkgs.nixlore.dev> <347007.patch.ebd240410fbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347007#discussion_r1791041848
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpsl/default.nix b/pkgs/development/libraries/libpsl/default.nix
> @@ -41,7 +41,10 @@ stdenv.mkDerivation rec {
>      libidn2
>      libunistring
>      libxslt
> -  ] ++ lib.optional (!stdenv.hostPlatform.isStatic) python3;
> +  ] ++ lib.optional (
> +    !stdenv.hostPlatform.isStatic
> +    || (!stdenv.hostPlatform.isDarwin || stdenv.buildPlatform == stdenv.hostPlatform)

This should be `&&`, right? Otherwise static non‐Darwin starts including Python 3.

It might be nice to set `broken` on Darwin cross Python and base this on `python3.meta.broken` instead, since I think the other conditional here is because static Python also broke recently…

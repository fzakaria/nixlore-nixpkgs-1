From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Sun, 11 Aug 2024 11:53:55 +0000
Message-ID: <329721.rc1712970565@nixpkgs.nixlore.dev>
In-Reply-To: <329721.rc1694321150@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.rc1694321150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1712970565
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xar/package.nix b/pkgs/by-name/xa/xar/package.nix
> @@ -0,0 +1,178 @@
> [...]
> +  # picked up by stdenv’s C compiler wrapper (see ccWrapper_addCVars). This
> +  # doesn’t really belong here and either should be part of libxml2 package or
> +  # libxml2 in Nixpkgs can just fix their header paths.
> +  env.NIX_CFLAGS_COMPILE = "-isystem ${libxml2.dev}/include/libxml2";
> +
> +  buildInputs =
> +    let
> +      crypto = if stdenv.hostPlatform.isDarwin then darwin.CommonCrypto else openssl;

If OpenSSL works on Darwin, I see no reason not to use it on Darwin. The Darwin stdenv bootstrap already requires OpenSSL due to ld64 (if not other packages, but I know ld64 does for sure because I wrote it that way).

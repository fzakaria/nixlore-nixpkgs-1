From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Sun, 28 Jul 2024 21:18:18 +0000
Message-ID: <329721.rc1694335165@nixpkgs.nixlore.dev>
In-Reply-To: <329721.rc1694321150@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.rc1694321150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1694335165
X-GitHub-Login: tie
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

Hm, are you suggesting to use `lib.optional` in this case? 🤔

I’m not really sure about this, `musl-fts` is an additional platform-specific dependency, while OpenSSL and CommonCrypto is a platform-specific choice between different cryptography libraries that I feel like is better expressed with `if … then … else` compare to two distinct `lib.optional`s. That said, I don’t have a strong preference for either.

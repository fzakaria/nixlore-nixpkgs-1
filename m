From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Mon, 29 Jul 2024 07:34:19 +0000
Message-ID: <329721.rc1694738403@nixpkgs.nixlore.dev>
In-Reply-To: <329721.rc1694321150@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.rc1694321150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1694738403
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

Would be nice to use `CommonCrypto` for non-Darwin platforms as well since it looks like OpenSSL support was abandoned by Apple. Gentoo does the opposite and always uses OpenSSL even on Darwin.
https://gitweb.gentoo.org/repo/gentoo.git/tree/app-arch/xar/xar-1.8.0.0.498.ebuild?id=f09efc0fdb5cfa3271f628d0d8508e786fecab50#n57

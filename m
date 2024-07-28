From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Sun, 28 Jul 2024 20:42:12 +0000
Message-ID: <329721.rc1694321150@nixpkgs.nixlore.dev>
In-Reply-To: <329721.patch.5eee6cf40ad4@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.patch.5eee6cf40ad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1694321150
X-GitHub-Login: SuperSandro2000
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

If there would be more linux/darwin specific packages it would probably be better to add them like the musl one

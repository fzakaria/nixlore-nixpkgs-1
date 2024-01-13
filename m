From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aemu: restrict to supported platforms
Date: Sat, 13 Jan 2024 23:22:32 +0000
Message-ID: <280627.rc1451620239@nixpkgs.nixlore.dev>
In-Reply-To: <280627.patch.a80424a7021b@nixpkgs.nixlore.dev>
References: <280627@nixpkgs.nixlore.dev> <280627.patch.a80424a7021b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280627#discussion_r1451620239
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rutabaga_gfx/default.nix b/pkgs/development/libraries/rutabaga_gfx/default.nix
> @@ -36,6 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "cross-platform abstraction for GPU and display virtualization";
>      license = licenses.bsd3;
>      maintainers = with maintainers; [ qyliss ];
> -    platforms = platforms.darwin ++ platforms.linux;
> +    platforms = gfxstream.meta.platforms;

Technically rutabaga doesn't require gfxstream (and therefore aemu), so I wonder whether we could omit that support on those platforms.  (Wayland forwarding should still work.)

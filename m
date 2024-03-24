From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rutabaga_gfx: fix build on Darwin
Date: Sun, 24 Mar 2024 19:56:16 +0000
Message-ID: <298441.rc1536900639@nixpkgs.nixlore.dev>
In-Reply-To: <298441.rc1536890600@nixpkgs.nixlore.dev>
References: <298441@nixpkgs.nixlore.dev> <298441.rc1536890600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298441#discussion_r1536900639
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rutabaga_gfx/default.nix b/pkgs/development/libraries/rutabaga_gfx/default.nix
> @@ -29,15 +30,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  ]);
> +  buildInputs =
> +    lib.optionals stdenv.isDarwin [ libiconv ]
> +    ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform gfxstream) ([
> +      aemu
> +      gfxstream
> +    ]
> +    ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform libdrm) [

I guess that was kind of an odd question. I’ve been reformatting packages I maintain (or substantially change) with the RFC-166 formatter (nixpkgs-rfc-style) but holding off on other things. I went ahead and reformatted both. The force-push should have the changes.

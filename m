From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rutabaga_gfx: fix build on Darwin
Date: Sun, 24 Mar 2024 19:58:48 +0000
Message-ID: <298441.rc1536901054@nixpkgs.nixlore.dev>
In-Reply-To: <298441.rc1536890592@nixpkgs.nixlore.dev>
References: <298441@nixpkgs.nixlore.dev> <298441.rc1536890592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298441#discussion_r1536901054
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rutabaga_gfx/default.nix b/pkgs/development/libraries/rutabaga_gfx/default.nix
> @@ -29,15 +30,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform gfxstream) ([
> -    aemu
> -    gfxstream
> -  ] ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform libdrm) [
> -    libdrm
> -  ]);
> +  buildInputs =
> +    lib.optionals stdenv.isDarwin [ libiconv ]

Done. I made it unconditional.

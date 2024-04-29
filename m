From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: link with --undefined-version on lld
Date: Mon, 29 Apr 2024 12:02:39 +0000
Message-ID: <307540.rc1582979639@nixpkgs.nixlore.dev>
In-Reply-To: <307540.patch.06cbdb977d4a@nixpkgs.nixlore.dev>
References: <307540@nixpkgs.nixlore.dev> <307540.patch.06cbdb977d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307540#discussion_r1582979639
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -101,9 +101,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  env = lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
> +    # As zlib takes part in the stdenv building, we don't want references
> +    # to the bootstrap-tools libgcc (as uses to happen on arm/mips)
> +    NIX_CFLAGS_COMPILE = "-static-libgcc";
> +  } // lib.optionalAttrs (stdenv.hostPlatform.linker == "lld") {
> +    # lld 16 enables --no-undefined-version by defualt
> +    # This makes configure think it can't build dynamic libraries
> +    NIX_LDFLAGS = "--undefined-version";

I filed an upstream issue about this! Maybe we should link to it. https://github.com/madler/zlib/issues/960

From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.postgresql: fix build
Date: Mon, 30 Sep 2024 08:03:47 +0000
Message-ID: <345289.rc1780618564@nixpkgs.nixlore.dev>
In-Reply-To: <345289.rc1780541907@nixpkgs.nixlore.dev>
References: <345289@nixpkgs.nixlore.dev> <345289.rc1780541907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345289#discussion_r1780618564
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -136,7 +136,11 @@ let
> [...]
>        "--with-openssl"
>        "--with-libxml"
> -      "--with-icu"
> +      # Building with icu in pkgsStatic gives tons of "undefined reference" errors like this:
> +      #   /nix/store/452lkaak37d3mzzn3p9ak7aa3wzhdqaj-icu4c-74.2-x86_64-unknown-linux-musl/lib/libicuuc.a(chariter.ao):
> +      #    (.data.rel.ro._ZTIN6icu_7417CharacterIteratorE[_ZTIN6icu_7417CharacterIteratorE]+0x0):
> +      #    undefined reference to `vtable for __cxxabiv1::__si_class_type_info'
> +      (lib.withFeature (!stdenv'.hostPlatform.isStatic) "icu")

Might be worth backporting now so we remember. (But doesn't have to block this PR even if we do.)

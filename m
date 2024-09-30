From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.postgresql: fix build
Date: Mon, 30 Sep 2024 10:27:44 +0000
Message-ID: <345289.rc1780828747@nixpkgs.nixlore.dev>
In-Reply-To: <345289.rc1780541907@nixpkgs.nixlore.dev>
References: <345289@nixpkgs.nixlore.dev> <345289.rc1780541907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345289#discussion_r1780828747
X-GitHub-Login: wolfgangwalther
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

I just tried this... but there is something odd going on. Those `.private` modifiers are only added for **shared linking**, not when linking statically. This is kind of the opposite of what we need. I'll try to dig deeper later and possibly raise this upstream.

From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: improve prepending and appending derivation arguments in bash code
Date: Fri, 22 Nov 2024 21:18:53 +0000
Message-ID: <357052.rc1854686828@nixpkgs.nixlore.dev>
In-Reply-To: <357052.rc1854661892@nixpkgs.nixlore.dev>
References: <357052@nixpkgs.nixlore.dev> <357052.rc1854661892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357052#discussion_r1854686828
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unbound/package.nix b/pkgs/by-name/un/unbound/package.nix
> @@ -140,7 +140,7 @@ stdenv.mkDerivation (finalAttrs: {
>      # Build libunbound again, but only against nettle instead of openssl.
>      # This avoids gnutls.out -> unbound.lib -> lib.getLib openssl.
>      ''
> -      configureFlags="$configureFlags --with-nettle=${nettle.dev} --with-libunbound-only"
> +      appendToVar configureFlags "--with-nettle=${nettle.dev} --with-libunbound-only"

Uh, weird, okay! (Do we want to rely on the space‐splitting behaviour here, though? It doesn’t feel very structured. Maybe one day we’ll have store paths with spaces in them…)

From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rubyPackages.{curses,gtk3,hpricot,iconv,libxml-ruby}: fix package build failures
Date: Fri, 26 Jul 2024 04:38:18 +0000
Message-ID: <330053.rc1692502556@nixpkgs.nixlore.dev>
In-Reply-To: <330053.rc1692493573@nixpkgs.nixlore.dev>
References: <330053@nixpkgs.nixlore.dev> <330053.rc1692493573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330053#discussion_r1692502556
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -447,9 +457,20 @@ in
>      buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ];
>    };
>  
> +  hpricot = attrs: {
> +    dontBuild = false;
> +    patches = [
> +      # Fix incompatible function pointer conversion errors with clang 16
> +      ./hpricot-fix-incompatible-function-pointer-conversion.patch

It’s a dependency of ejson, so that would probably need to be updated.

(Does ejson even use Ruby anymore? It appears to be written in Go now.)

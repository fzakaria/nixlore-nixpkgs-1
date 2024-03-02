From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor texinfo and update 7.0.3 -> 7.1
Date: Sat, 02 Mar 2024 18:03:01 +0000
Message-ID: <289690.rc1510013928@nixpkgs.nixlore.dev>
In-Reply-To: <289690.r1912699586@nixpkgs.nixlore.dev>
References: <289690@nixpkgs.nixlore.dev> <289690.r1912699586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289690#discussion_r1510013928
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/make-texinfo.nix b/pkgs/development/tools/misc/texinfo/make-texinfo.nix
> @@ -51,14 +57,14 @@ stdenv.mkDerivation {
> [...]
>  
>    configureFlags = [ "PERL=${buildPackages.perl}/bin/perl" ]
>      # Perl XS modules are difficult to cross-compile and texinfo has pure Perl
>      # fallbacks.
>      # Also prevent the buildPlatform's awk being used in the texindex script
> -    ++ optionals crossBuildTools [ "--enable-perl-xs=no" "TI_AWK=${gawk}/bin/awk" ]
> +    ++ lib.optionals crossBuildTools [ "--enable-perl-xs=no" "TI_AWK=${gawk}/bin/awk" ]
>      ++ lib.optional stdenv.isSunOS "AWK=${gawk}/bin/awk";

Doesn't gawk support `getExe`?

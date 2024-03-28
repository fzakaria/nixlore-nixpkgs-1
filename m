From: "bltavares" <bltavares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (pkgsStatic.perl): Patch Perl to avoid duplicate symbols with musl
Date: Thu, 28 Mar 2024 01:55:39 +0000
Message-ID: <299623.rc1542219863@nixpkgs.nixlore.dev>
In-Reply-To: <299623@nixpkgs.nixlore.dev>
References: <299623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299623#discussion_r1542219863
X-GitHub-Login: bltavares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/intepreter.nix b/pkgs/development/interpreters/perl/intepreter.nix
> @@ -110,7 +113,7 @@ stdenv.mkDerivation (rec {
>      ++ lib.optional stdenv.isSunOS "-Dcc=gcc"
>      ++ lib.optional enableThreading "-Dusethreads"
>      ++ lib.optional (!enableCrypt) "-A clear:d_crypt_r"
> -    ++ lib.optional stdenv.hostPlatform.isStatic "--all-static"
> +    ++ lib.optionals stdenv.hostPlatform.isStatic [ "--all-static" "-Uusedl" ]

I'm not very familiar with this flag, but it seems to be used upstream and produces a binary in the end.

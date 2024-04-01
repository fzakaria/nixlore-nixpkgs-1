From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (pkgsStatic.perl): Patch Perl to avoid duplicate symbols with musl
Date: Mon, 01 Apr 2024 13:29:18 +0000
Message-ID: <299623.rc1546333963@nixpkgs.nixlore.dev>
In-Reply-To: <299623.rc1542219863@nixpkgs.nixlore.dev>
References: <299623@nixpkgs.nixlore.dev> <299623.rc1542219863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299623#discussion_r1546333963
X-GitHub-Login: wolfgangwalther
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

It seems to disable loading extensions at run-time and requires a rebuild. Should be fine for nixpkgs.

Documented here:

https://github.com/Perl/perl5/blob/a2ad59817f19c5189b436c656571b506a386d267/INSTALL#L613-L620

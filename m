From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.rJava: set JAVA_HOME, fixes darwin
Date: Thu, 14 Nov 2024 18:32:34 +0000
Message-ID: <355931.rc1842719358@nixpkgs.nixlore.dev>
In-Reply-To: <355931.patch.9543eeea3a58@nixpkgs.nixlore.dev>
References: <355931@nixpkgs.nixlore.dev> <355931.patch.9543eeea3a58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355931#discussion_r1842719358
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1286,6 +1286,10 @@ let
>        preConfigure = ''
>          export JAVA_CPPFLAGS=-I${pkgs.jdk}/include/
>          export JAVA_HOME=${pkgs.jdk}
> +        substituteInPlace R/zzz.R.in \
> +          --replace ".onLoad <- function(libname, pkgname) {" \


probably better to use `--replace-fail` here

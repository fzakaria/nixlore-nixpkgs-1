From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gdb + deps: fix build on FreeBSD
Date: Sun, 21 Jul 2024 10:13:24 +0000
Message-ID: <328782.rc1685702638@nixpkgs.nixlore.dev>
In-Reply-To: <328782.patch.df7a52b48a0c@nixpkgs.nixlore.dev>
References: <328782@nixpkgs.nixlore.dev> <328782.patch.df7a52b48a0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328782#discussion_r1685702638
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libipt/default.nix b/pkgs/development/libraries/libipt/default.nix
> @@ -11,6 +11,7 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-tyOheitSlccf/n3mklGL2oAKLBKYT60LSLre9/G/b9Q=";
>    };
>  
> +  buildInputs = lib.optional stdenv.isFreeBSD freebsd.libstdthreads;

nit: we usually write native first

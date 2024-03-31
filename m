From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ut1999: add x86_64-darwin, aarch64-linux, i686-linux support, innoextract: enable on darwin
Date: Sun, 31 Mar 2024 15:52:14 +0000
Message-ID: <300203.rc1545723726@nixpkgs.nixlore.dev>
In-Reply-To: <300203.rc1545717108@nixpkgs.nixlore.dev>
References: <300203@nixpkgs.nixlore.dev> <300203.rc1545717108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300203#discussion_r1545723726
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
> @@ -41,41 +63,50 @@ in stdenv.mkDerivation rec {
>      stdenv.cc.cc
>    ];
>  
> -  nativeBuildInputs = [
> +  nativeBuildInputs = lib.optionals (!stdenv.isDarwin) [

BTW also the parenthesis aren't required.

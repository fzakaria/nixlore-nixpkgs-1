From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aseprite: 1.3.6 -> 1.3.7
Date: Thu, 13 Jun 2024 08:28:52 +0000
Message-ID: <317258.rc1637806954@nixpkgs.nixlore.dev>
In-Reply-To: <317258.patch.63b0d8645b73@nixpkgs.nixlore.dev>
References: <317258@nixpkgs.nixlore.dev> <317258.patch.63b0d8645b73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317258#discussion_r1637806954
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
> @@ -12,42 +12,60 @@
>  let
>    skia = callPackage ./skia.nix {};
>  in
> -stdenv.mkDerivation rec {
> +clangStdenv.mkDerivation (finalAttrs: {

Why to change `stdenv` to `clangStdenv`?
It's possible to alternatively build with clang already. `stdenv` is the default.
https://nixos.wiki/wiki/Using_Clang_instead_of_GCC

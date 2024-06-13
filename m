From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aseprite: 1.3.6 -> 1.3.7
Date: Thu, 13 Jun 2024 09:23:45 +0000
Message-ID: <317258.rc1637887256@nixpkgs.nixlore.dev>
In-Reply-To: <317258.rc1637806954@nixpkgs.nixlore.dev>
References: <317258@nixpkgs.nixlore.dev> <317258.rc1637806954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317258#discussion_r1637887256
X-GitHub-Login: ghost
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

Upstream recommends against compiling with gcc: https://github.com/aseprite/aseprite/blob/main/INSTALL.md#gcc-compiler
So I thought it's better to use clang by default

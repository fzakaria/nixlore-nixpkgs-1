From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x264: Add mingw32 hostPlatform support
Date: Tue, 05 Dec 2023 22:50:02 +0000
Message-ID: <272101.rc1416371272@nixpkgs.nixlore.dev>
In-Reply-To: <272101.rc1414474860@nixpkgs.nixlore.dev>
References: <272101@nixpkgs.nixlore.dev> <272101.rc1414474860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272101#discussion_r1416371272
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/x264/default.nix b/pkgs/development/libraries/x264/default.nix
> @@ -49,9 +53,9 @@ stdenv.mkDerivation rec {
> [...]
>    meta = with lib; {
>      description = "Library for encoding H264/AVC video streams";
> -    homepage    = "http://www.videolan.org/developers/x264.html";
> -    license     = licenses.gpl2Plus;
> -    platforms   = platforms.unix;
> +    homepage = "http://www.videolan.org/developers/x264.html";
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.unix ++ platforms.windows;

LGeTM? I have qt6-qtbase cross compiling locally on my machine. Doing PR's for 1 package at a time to keep the PR's manageable. Perhaps the ability to get qt6-qtbase cross compiling for mingw32 should exist and then CI can be added to check these derivations?

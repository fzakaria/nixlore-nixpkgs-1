From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x264: Add mingw32 hostPlatform support
Date: Mon, 04 Dec 2023 22:42:37 +0000
Message-ID: <272101.rc1414594073@nixpkgs.nixlore.dev>
In-Reply-To: <272101.rc1414474860@nixpkgs.nixlore.dev>
References: <272101@nixpkgs.nixlore.dev> <272101.rc1414474860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272101#discussion_r1414594073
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

I have tested that it builds. My over arching goal is to get qt6 cross compiling to mingw32. Not 100% sure the best way to go about testing things at runtime until I build a qt6 application.

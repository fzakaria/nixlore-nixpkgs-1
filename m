From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x264: Add mingw32 hostPlatform support
Date: Tue, 05 Dec 2023 00:21:57 +0000
Message-ID: <272101.rc1414690513@nixpkgs.nixlore.dev>
In-Reply-To: <272101.rc1414474860@nixpkgs.nixlore.dev>
References: <272101@nixpkgs.nixlore.dev> <272101.rc1414474860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272101#discussion_r1414690513
X-GitHub-Login: AndersonTorres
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

Since you are merely adding Windows to the platforms, without adding extra code to deal with specific platform issues, _and_ our CI does not have support for building Windows artifacts, it is almost a test of faith.

But LGeTM.

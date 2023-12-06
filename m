From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x264: Add mingw32 hostPlatform support
Date: Wed, 06 Dec 2023 00:35:10 +0000
Message-ID: <272101.rc1416470985@nixpkgs.nixlore.dev>
In-Reply-To: <272101.rc1414474860@nixpkgs.nixlore.dev>
References: <272101@nixpkgs.nixlore.dev> <272101.rc1414474860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272101#discussion_r1416470985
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

> LGeTM?

It is hard to ensure a software compiles across Unices, let alone Unices and Windows.
And I do not have a Windows environment to see it for myself. 

That being said, the PR _looks good enough to me_.

> Doing PR's for 1 package at a time to keep the PR's manageable. 

Nice. Your approach is reasonable.

> Perhaps the ability to get qt6-qtbase cross compiling for mingw32 should exist and then CI can be added to check these derivations?

I am not fully aware of the bureaucracies of upgrading and maintenance of the CI.

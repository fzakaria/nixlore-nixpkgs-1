From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add `mingw` support
Date: Wed, 13 Mar 2024 16:03:57 +0000
Message-ID: <295344.rc1523542381@nixpkgs.nixlore.dev>
In-Reply-To: <295344.rc1523261983@nixpkgs.nixlore.dev>
References: <295344@nixpkgs.nixlore.dev> <295344.rc1523261983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295344#discussion_r1523542381
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -71,7 +71,7 @@
>  , withOpenmpt ? withFullDeps # Tracked music files decoder
>  , withOpus ? withHeadlessDeps # Opus de/encoder
>  , withPlacebo ? withFullDeps && !stdenv.isDarwin # libplacebo video processing library
> -, withPulse ? withSmallDeps && !stdenv.isDarwin # Pulseaudio input support
> +, withPulse ? withSmallDeps && !stdenv.isDarwin && !stdenv.hostPlatform.isMinGW # Pulseaudio input support

Yeah, `pulseaudio` even has Darwin support in Nixpkgs (but on Darwin it's nothing but `CoreAudio`, so not to be enabled here anyway)

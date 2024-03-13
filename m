From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add `mingw` support
Date: Wed, 13 Mar 2024 16:59:55 +0000
Message-ID: <295344.rc1523624545@nixpkgs.nixlore.dev>
In-Reply-To: <295344.rc1523261983@nixpkgs.nixlore.dev>
References: <295344@nixpkgs.nixlore.dev> <295344.rc1523261983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295344#discussion_r1523624545
X-GitHub-Login: jopejoe1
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

I thought networking was the reason it is avaible on windows and darwin.

eg. https://www.freedesktop.org/wiki/Software/PulseAudio/Documentation/User/Network/

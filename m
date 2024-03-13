From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webrtc-audio-processing_1: fix build on i686-linux & fix eval on armv7l-linux
Date: Wed, 13 Mar 2024 22:15:46 +0000
Message-ID: <295678.rc1523976913@nixpkgs.nixlore.dev>
In-Reply-To: <295678.rc1523784981@nixpkgs.nixlore.dev>
References: <295678@nixpkgs.nixlore.dev> <295678.rc1523784981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295678#discussion_r1523976913
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webrtc-audio-processing/default.nix b/pkgs/development/libraries/webrtc-audio-processing/default.nix
> @@ -50,6 +50,6 @@ stdenv.mkDerivation rec {
>      license = licenses.bsd3;
>      # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/blob/master/webrtc/rtc_base/system/arch.h
>      # x86-32 disabled due to https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/issues/5
> -    platforms = intersectLists platforms.unix (platforms.aarch64 ++ platforms.mips ++ platforms.riscv ++ platforms.x86_64);
> +    platforms = intersectLists platforms.unix (platforms.armv7 ++ platforms.aarch64 ++ platforms.mips ++ platforms.riscv ++ platforms.x86_64);

~Sounds like a bug here? (edit: oh, that's in the comment) Arch Linux 32 Gentoo does have the package [with a patch](https://gitweb.gentoo.org/repo/gentoo.git/tree/media-libs/webrtc-audio-processing/files/webrtc-audio-processing-1.3-x86-no-sse.patch?id=29cd0e622b574df6adff5704ab4e220709619767).~

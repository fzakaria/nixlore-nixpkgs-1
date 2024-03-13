From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webrtc-audio-processing_1: fix build on i686-linux & fix eval on armv7l-linux
Date: Wed, 13 Mar 2024 19:05:39 +0000
Message-ID: <295678.rc1523784981@nixpkgs.nixlore.dev>
In-Reply-To: <295678.patch.ced2229f9ff0@nixpkgs.nixlore.dev>
References: <295678@nixpkgs.nixlore.dev> <295678.patch.ced2229f9ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295678#discussion_r1523784981
X-GitHub-Login: misuzu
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

Maybe `subtractLists platforms.i686 platforms.unix` should be used instead?

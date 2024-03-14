From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webrtc-audio-processing_1: fix build on i686-linux & fix eval on armv7l-linux
Date: Thu, 14 Mar 2024 12:52:13 +0000
Message-ID: <295678.rc1524802258@nixpkgs.nixlore.dev>
In-Reply-To: <295678.patch.ced2229f9ff0@nixpkgs.nixlore.dev>
References: <295678@nixpkgs.nixlore.dev> <295678.patch.ced2229f9ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295678#discussion_r1524802258
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webrtc-audio-processing/default.nix b/pkgs/development/libraries/webrtc-audio-processing/default.nix
> @@ -44,12 +44,15 @@ stdenv.mkDerivation rec {
> [...]
>    meta = with lib; {
>      homepage = "https://www.freedesktop.org/software/pulseaudio/webrtc-audio-processing";
>      description = "A more Linux packaging friendly copy of the AudioProcessing module from the WebRTC project";
>      license = licenses.bsd3;
> -    # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/blob/master/webrtc/rtc_base/system/arch.h
> -    # x86-32 disabled due to https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/issues/5
> -    platforms = intersectLists platforms.unix (platforms.aarch64 ++ platforms.mips ++ platforms.riscv ++ platforms.x86_64);
> +    platforms = platforms.unix;

Do we know of any exotic platform where `webrtc-audio-processing_1` is known to fail?

https://github.com/NixOS/nixpkgs/blob/5c43596de143e0403a1821e2ee9d041c5cf017e5/pkgs/development/libraries/pipewire/default.nix#L131

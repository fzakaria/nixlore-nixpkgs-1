From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webrtc-audio-processing_1: fix build on i686-linux & fix eval on armv7l-linux
Date: Thu, 14 Mar 2024 12:45:23 +0000
Message-ID: <295678.rc1524784172@nixpkgs.nixlore.dev>
In-Reply-To: <295678.patch.ced2229f9ff0@nixpkgs.nixlore.dev>
References: <295678@nixpkgs.nixlore.dev> <295678.patch.ced2229f9ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295678#discussion_r1524784172
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webrtc-audio-processing/default.nix b/pkgs/development/libraries/webrtc-audio-processing/default.nix
> @@ -44,12 +44,15 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ ApplicationServices Foundation ]);
>  
> +  env = lib.optionalAttrs stdenv.isx86_32 {
> +    # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/issues/5
> +    NIX_CFLAGS_COMPILE = "-msse2";

How about this instead?

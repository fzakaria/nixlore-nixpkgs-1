From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [staging-next] Pile of assorted fixes found while rebuilding my flake
Date: Sun, 06 Jul 2025 10:52:15 +0000
Message-ID: <422890.rc2188161577@nixpkgs.nixlore.dev>
In-Reply-To: <422890.patch.26f8e78c342c@nixpkgs.nixlore.dev>
References: <422890@nixpkgs.nixlore.dev> <422890.patch.26f8e78c342c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422890#discussion_r2188161577
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webrtc-audio-processing/package.nix b/pkgs/by-name/we/webrtc-audio-processing/package.nix
> @@ -65,5 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
>          (arm ++ aarch64 ++ mips ++ power ++ riscv ++ x86 ++ loongarch64)
>          # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/blob/master/meson.build
>          (linux ++ windows ++ freebsd ++ netbsd ++ openbsd ++ darwin);
> +    # currently broken due to SIMD usage in random places, should be fixed in next release
> +    badPlatforms = lib.platforms.i686;

Link would be ideal.

From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_7: qr code support
Date: Thu, 11 Apr 2024 16:12:28 +0000
Message-ID: <303380.rc1561283895@nixpkgs.nixlore.dev>
In-Reply-To: <303380.patch.0dd8c95dcd70@nixpkgs.nixlore.dev>
References: <303380@nixpkgs.nixlore.dev> <303380.patch.0dd8c95dcd70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303380#discussion_r1561283895
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -80,6 +80,8 @@
>  , withOpus ? withHeadlessDeps # Opus de/encoder
>  , withPlacebo ? withFullDeps && !stdenv.isDarwin # libplacebo video processing library
>  , withPulse ? withSmallDeps && stdenv.isLinux # Pulseaudio input support
> +, withQrencode ? withFullDeps && lib.versionAtLeast version "7" # QR encode generation
> +, withQuirc ? withFullDeps && lib.versionAtLeast version "7" # QR decoding

These add ~20M to the closure of small which is quite a bit for such a fringe feature. Let's keep this in full for now.

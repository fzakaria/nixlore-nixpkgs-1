From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: general option improvements
Date: Thu, 18 Jan 2024 16:22:47 +0000
Message-ID: <281605.rc1457691269@nixpkgs.nixlore.dev>
In-Reply-To: <281605.patch.cfb8f44c8c36@nixpkgs.nixlore.dev>
References: <281605@nixpkgs.nixlore.dev> <281605.patch.cfb8f44c8c36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281605#discussion_r1457691269
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -71,7 +71,7 @@
>  , withPulse ? withSmallDeps && !stdenv.isDarwin # Pulseaudio input support
>  , withRav1e ? withFullDeps # AV1 encoder (focused on speed and safety)
>  , withRtmp ? false # RTMP[E] support
> -, withSamba ? withFullDeps && !stdenv.isDarwin # Samba protocol
> +, withSamba ? withFullDeps && !stdenv.isDarwin && withGPL && withVersion3 # Samba protocol

I think I might prefer a `withGPLv3` alias for this.

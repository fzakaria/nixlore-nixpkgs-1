From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Wed, 13 Mar 2024 17:31:20 +0000
Message-ID: <264621.rc1523664630@nixpkgs.nixlore.dev>
In-Reply-To: <264621.patch.88add7e28ef9@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev> <264621.patch.88add7e28ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#discussion_r1523664630
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -92,6 +92,7 @@
>  , withVmaf ? withFullDeps && !stdenv.isAarch64 && lib.versionAtLeast version "5" # Netflix's VMAF (Video Multi-Method Assessment Fusion)
>  , withVoAmrwbenc ? withFullDeps && withVersion3 # AMR-WB encoder
>  , withVorbis ? withHeadlessDeps # Vorbis de/encoding, native encoder exists
> +, withVpl ? false # Hardware acceleration via intel libvpl

How much extra closure size would this be if you enabled it now that the driver bit is impure?

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] frigate: coral tpu support, audio model, nvidia ffmpeg hwaccel, other fixes
Date: Fri, 22 Nov 2024 12:28:41 +0000
Message-ID: <357717.rc1853840512@nixpkgs.nixlore.dev>
In-Reply-To: <357717.rc1853080133@nixpkgs.nixlore.dev>
References: <357717@nixpkgs.nixlore.dev> <357717.rc1853080133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357717#discussion_r1853840512
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -94,6 +103,15 @@ let
> [...]
> +  detectors = attrValues cfg.settings.detectors or {};
> +  withCoralUSB = any (d: d.type == "edgetpu" && hasPrefix "usb" d.device or "") detectors;
> +  withCoralPCI =  any (d: d.type == "edgetpu" && hasPrefix "pci" d.device or "") detectors;
> +  withCoral = withCoralPCI || withCoralUSB;
> +
> +  # Provide ffmpeg-full for NVIDIA hardware acceleration
> +  ffmpegArgs = cfg.settings.ffmpeg.hwaccel_args or "";
> +  ffmpeg' = if match "/nvidia/" ffmpegArgs != null then pkgs.ffmpeg-full else pkgs.ffmpeg-headless;

This gets backported, so unless the uplift also gets backported I can only make use of this later.

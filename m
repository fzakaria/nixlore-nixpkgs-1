From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] frigate: coral tpu support, audio model, nvidia ffmpeg hwaccel, other fixes
Date: Fri, 22 Nov 2024 15:06:46 +0000
Message-ID: <357717.rc1854057097@nixpkgs.nixlore.dev>
In-Reply-To: <357717.patch.1c07d9209955@nixpkgs.nixlore.dev>
References: <357717@nixpkgs.nixlore.dev> <357717.patch.1c07d9209955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357717#discussion_r1854057097
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -114,6 +132,20 @@ in
> [...]
> +      example = "radeonsi";
> +      description = ''
> +        VA-API driver to use for video acceleration. Use together with `settings.ffmpeg.hwaccel_args`.
> +
> +        - https://docs.frigate.video/configuration/hardware_acceleration
> +        - https://docs.frigate.video/configuration/ffmpeg_presets#hwaccel-presets
> +
> +        Requires a VA-API driver to be installed through `hardware.graphics.extraPackages`.

```suggestion
        Force usage of a particular VA-API driver for video acceleration. Use together with `settings.ffmpeg.hwaccel_args`.

        Setting this *is not required* for VA-API to work but it can help steer VA-API towards the correct card if you have multiple.

        :::{.note}
        You must configure a VA-API driver package for VA-API to work, regardless of this setting.
        AMDGPUs require {option}`hardware.graphics.enable` and most Intel GPUs need `pkgs.intel-media-driver` in {option}`hardware.graphics.extraPackages`.
        :::

        See also:

        - https://docs.frigate.video/configuration/hardware_acceleration
        - https://docs.frigate.video/configuration/ffmpeg_presets#hwaccel-presets
```

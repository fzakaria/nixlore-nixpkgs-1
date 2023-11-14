From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: conform backend to rfc 125
Date: Tue, 14 Nov 2023 19:31:46 +0000
Message-ID: <263442.rc1393163715@nixpkgs.nixlore.dev>
In-Reply-To: <263442.patch.372d07dc292f@nixpkgs.nixlore.dev>
References: <263442@nixpkgs.nixlore.dev> <263442.patch.372d07dc292f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263442#discussion_r1393163715
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -132,17 +135,19 @@ def write_entry(profile: str | None, generation: int, specialisation: str | None
>      entry_file = "@efiSysMountPoint@/loader/entries/%s" % (
>          generation_conf_filename(profile, generation, specialisation))
>      tmp_path = "%s.tmp" % (entry_file)
> -    kernel_params = "init=%s " % profile_path(profile, generation, specialisation, "init")
> +    kernel_params = "init=%s " % bootspec.init
> +
> +    kernel_params = kernel_params + " ".join(bootspec.kernelParams)

```suggestion
    kernel_params = " ".join([f"init={bootspec.init}"] + bootspec.kernelParams)
```

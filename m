From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Sun, 11 Feb 2024 05:10:00 +0000
Message-ID: <271342.rc1485466279@nixpkgs.nixlore.dev>
In-Reply-To: <271342.patch.ba0566726ec5@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.patch.ba0566726ec5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1485466279
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/cpu/amd-ryzen-smu.nix b/nixos/modules/hardware/cpu/amd-ryzen-smu.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +let
> +  cfg = config.hardware.cpu.amd.ryzen_smu;
> +  ryzen_smu = config.boot.kernelPackages.ryzen_smu;
> +in
> +{
> +  options.hardware.cpu.amd.ryzen_smu = {
> +    enable = mkEnableOption (lib.mdDoc ''

```suggestion
    enable = mkEnableOption ''
```
`lib.mdDoc` is now just an alias and can be safely removed everywhere.
see https://github.com/NixOS/nixpkgs/commit/d36f950d405369abca5144b14a201bc25c4a080a and https://github.com/NixOS/nixpkgs/pull/237557

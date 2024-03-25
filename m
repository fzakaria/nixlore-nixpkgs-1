From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Mon, 25 Mar 2024 09:42:05 +0000
Message-ID: <271342.rc1537309334@nixpkgs.nixlore.dev>
In-Reply-To: <271342.patch.ba0566726ec5@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.patch.ba0566726ec5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1537309334
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/cpu/amd-ryzen-smu.nix b/nixos/modules/hardware/cpu/amd-ryzen-smu.nix
> @@ -0,0 +1,28 @@
> [...]
> +  inherit (lib) mkEnableOption mkIf;
> +  cfg = config.hardware.cpu.amd.ryzen_smu;
> +  ryzen_smu = config.boot.kernelPackages.ryzen_smu;
> +in
> +{
> +  options.hardware.cpu.amd.ryzen_smu = {
> +    enable = mkEnableOption ''
> +        A linux kernel driver that exposes access to the SMU (System Management Unit) for certain AMD Ryzen Processors.

mkEnableOption will prefix ``Wether to`` and suffix ``.``.

From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Wed, 27 Dec 2023 13:35:06 +0000
Message-ID: <271342.rc1437046364@nixpkgs.nixlore.dev>
In-Reply-To: <271342.patch.ba0566726ec5@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.patch.ba0566726ec5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1437046364
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/cpu/amd-ryzen-smu.nix b/nixos/modules/hardware/cpu/amd-ryzen-smu.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +with lib;
> +
> +let
> +  cfg = config.hardware.cpu.amd.ryzen_smu;
> +  ryzen_smu = config.boot.kernelPackages.ryzen_smu;
> +  ryzenadjCheck = lib.warnIf (builtins.elem pkgs.ryzenadj config.environment.systemPackages)
> +    "ryzenadj is in environment.systemPackages, try hardware.cpu.amd.ryzen-smu and programs.ryzen_monitor_ng for more features.";

This doesn't seem to work at all, it seems either I don't understand Nix thoroughly, or this just doesn't make sense. 
Maybe it should be just removed, This is my fault please forgive me.

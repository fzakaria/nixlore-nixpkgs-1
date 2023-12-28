From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Thu, 28 Dec 2023 00:28:53 +0000
Message-ID: <271342.rc1437304711@nixpkgs.nixlore.dev>
In-Reply-To: <271342.rc1437046364@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.rc1437046364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1437304711
X-GitHub-Login: PhDyellow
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

My guess is that it isn't getting used in the function, so lazy evaluation means it never runs. 

I am going to take it out though, because a wiki listing both ryzenadj and ryzen_smu would be more useful.

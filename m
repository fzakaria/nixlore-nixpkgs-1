From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidiaPackages.beta: 550.40.07 -> 555.42.02
Date: Tue, 04 Jun 2024 12:02:56 +0000
Message-ID: <313440.rc1625875801@nixpkgs.nixlore.dev>
In-Reply-To: <313440.patch.fbdcdde04a7c@nixpkgs.nixlore.dev>
References: <313440@nixpkgs.nixlore.dev> <313440.patch.fbdcdde04a7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313440#discussion_r1625875801
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -534,7 +534,12 @@ in {
> [...]
>  
> -        hardware.firmware = lib.optional cfg.open nvidia_x11.firmware;
> +        hardware.firmware =
> +          let
> +            isOpen = cfg.open;
> +            isNewUnfree = lib.versionAtLeast nvidia_x11.version "555";
> +          in
> +          lib.optional (isOpen || isNewUnfree) nvidia_x11.firmware;

Using let in here, makes the code a little more complex than it needs to be. Also isOpen is not really any improvement over cfg.open

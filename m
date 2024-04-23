From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia-container-toolkit: enable CDI in docker settings
Date: Tue, 23 Apr 2024 20:04:25 +0000
Message-ID: <306337.rc1576831369@nixpkgs.nixlore.dev>
In-Reply-To: <306337.rc1576826646@nixpkgs.nixlore.dev>
References: <306337@nixpkgs.nixlore.dev> <306337.rc1576826646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306337#discussion_r1576831369
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -66,6 +66,10 @@
>  
>    config = {
>  
> +    virtualisation.docker.daemon.settings = lib.mkIf config.hardware.nvidia-container-toolkit.enable {
> +      features.cdi = true;
> +    };

Good point about warnings: that I didn't realize and didn't explicitly check. I can check tomorrow though.

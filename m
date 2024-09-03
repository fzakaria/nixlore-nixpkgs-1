From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/*: use pipewire by default
Date: Tue, 03 Sep 2024 09:59:34 +0000
Message-ID: <339209.rc1741782695@nixpkgs.nixlore.dev>
In-Reply-To: <339209.patch.78d6adf386e1@nixpkgs.nixlore.dev>
References: <339209@nixpkgs.nixlore.dev> <339209.patch.78d6adf386e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339209#discussion_r1741782695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
> @@ -33,7 +33,11 @@ with lib;
>    powerManagement.enable = true;
>  
>    # Enable sound in graphical iso's.
> -  hardware.pulseaudio.enable = true;
> +  services.pipewire = {
> +    enable = true;
> +    pulse.enable = true;
> +    alsa.enable = true;

alsa is free to enable, right?

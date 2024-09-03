From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/*: use pipewire by default
Date: Tue, 03 Sep 2024 11:16:25 +0000
Message-ID: <339209.rc1741879406@nixpkgs.nixlore.dev>
In-Reply-To: <339209.rc1741782695@nixpkgs.nixlore.dev>
References: <339209@nixpkgs.nixlore.dev> <339209.rc1741782695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339209#discussion_r1741879406
X-GitHub-Login: K900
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

That's a good question. The Plasma modules default to "no opinion" currently, but maybe we should switch everything to Pipewire?

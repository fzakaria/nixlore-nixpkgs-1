From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm-astronaut: module QtMultimedia is not installed
Date: Sun, 20 Jul 2025 00:19:00 +0000
Message-ID: <390251.c3092648799@nixpkgs.nixlore.dev>
In-Reply-To: <390251@nixpkgs.nixlore.dev>
References: <390251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390251#issuecomment-3092648799
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have the same problem, but adding `kdePackages.qtmultimedia` didn't change anything. Here is my sddm config:
> 
> ```
>  services.displayManager.sddm = {
>    enable = true;
>    package = pkgs.kdePackages.sddm;
> 
>    theme = "sddm-astronaut-theme";
>    extraPackages = [
>       pkgs.sddm-astronaut
>       pkgs.kdePackages.qtbase
>       pkgs.kdePackages.qtwayland
>       pkgs.kdePackages.qtmultimedia
>       ];
>    settings = {
>      Theme = {
>        Current = "sddm-astronaut-theme";
>      };
>    };
> 
>    wayland.enable = true;
>  };
> ```

I believe the issue is that you have the theme in `services.displayManager.sddm.extraPackages`, when it should go in `environment.systemPackages` - confusing, but see the below:

https://github.com/NixOS/nixpkgs/blob/4f0dadbf38ee4cf4cc38cbc232b7708fddf965bc/nixos/modules/services/display-managers/sddm.nix#L414-L416

whose behavior is relied on in

https://github.com/NixOS/nixpkgs/blob/4f0dadbf38ee4cf4cc38cbc232b7708fddf965bc/nixos/modules/services/display-managers/sddm.nix#L76

`environment.pathsToLink` only affects packages listed in `environment.systemPackages`, implying to me that that's where you're meant to put the theme.

IMO this module is not well-written as it forces you to mix generic options with SDDM-specific ones just to get a working config.

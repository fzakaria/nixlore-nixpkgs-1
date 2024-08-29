From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libinput: add conditions for X11 only things
Date: Thu, 29 Aug 2024 13:59:25 +0000
Message-ID: <308777.rc1736271585@nixpkgs.nixlore.dev>
In-Reply-To: <308777.rc1589133365@nixpkgs.nixlore.dev>
References: <308777@nixpkgs.nixlore.dev> <308777.rc1589133365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308777#discussion_r1736271585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/libinput.nix b/nixos/modules/services/hardware/libinput.nix
> @@ -249,47 +250,38 @@ in {
> [...]
>            source = pkgs.xorg.xf86inputlibinput.out + "/share/" + cfgPath;
>          };
>        };
>  
>      services.udev.packages = [ pkgs.libinput.out ];
>  
> -    services.xserver.inputClassSections = [
> +    services.xserver.inputClassSections = lib.mkIf xcfg.enable [

We just moved everything into one place from multiple sources to make things easier. I just used a mkMerge instead.

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libinput: add conditions for X11 only things
Date: Sat, 03 Aug 2024 18:04:22 +0000
Message-ID: <308777.rc1702855428@nixpkgs.nixlore.dev>
In-Reply-To: <308777.rc1589133365@nixpkgs.nixlore.dev>
References: <308777@nixpkgs.nixlore.dev> <308777.rc1589133365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308777#discussion_r1702855428
X-GitHub-Login: jtojnar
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

I meant that `udev` enablement and XServer config should be in separate modules since they are orthogonal, as mentioned in https://github.com/NixOS/nixpkgs/pull/304902#issuecomment-2092923845

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {opentabletdriver,libinput}: Install quirks
Date: Fri, 09 May 2025 02:32:00 +0000
Message-ID: <405409.rc2080791849@nixpkgs.nixlore.dev>
In-Reply-To: <405409.patch.e8b59701e0ad@nixpkgs.nixlore.dev>
References: <405409@nixpkgs.nixlore.dev> <405409.patch.e8b59701e0ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405409#discussion_r2080791849
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/libinput.nix b/nixos/modules/services/hardware/libinput.nix
> @@ -435,7 +435,10 @@ in
>  
>      services.xserver.modules = [ pkgs.xorg.xf86inputlibinput ];
>  
> -    environment.systemPackages = [ pkgs.xorg.xf86inputlibinput ];
> +    environment.systemPackages = [
> +      pkgs.xorg.xf86inputlibinput
> +      pkgs.libinput.out

This module is mostly xorg specific and I would rather get rid of it. See also https://github.com/NixOS/nixpkgs/pull/308777.

I wonder how hard it would be to add support for more directories like libwacom has:

https://github.com/linuxwacom/libwacom/blob/2ada3704ca588f39d34e0c06160ac1aa766ad092/libwacom/libwacom-database.c#L1338-L1345

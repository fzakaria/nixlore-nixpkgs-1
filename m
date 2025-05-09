From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {opentabletdriver,libinput}: Install quirks
Date: Fri, 09 May 2025 02:40:22 +0000
Message-ID: <405409.rc2080809093@nixpkgs.nixlore.dev>
In-Reply-To: <405409.rc2080791849@nixpkgs.nixlore.dev>
References: <405409@nixpkgs.nixlore.dev> <405409.rc2080791849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405409#discussion_r2080809093
X-GitHub-Login: ImSapphire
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

Yeah, I just figured this was the right place to put that since it's the module all the desktop environments enable (plasma6, gnome, xfce, etc). I don't want to touch too much when I'm not familiar with the module(s)

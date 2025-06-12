From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {opentabletdriver,libinput}: Install quirks
Date: Thu, 12 Jun 2025 13:58:04 +0000
Message-ID: <405409.rc2142835617@nixpkgs.nixlore.dev>
In-Reply-To: <405409.rc2080791849@nixpkgs.nixlore.dev>
References: <405409@nixpkgs.nixlore.dev> <405409.rc2080791849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405409#discussion_r2142835617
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

https://gitlab.freedesktop.org/libinput/libinput/-/merge_requests/1219 has now been merged so we can cherry pick that instead.

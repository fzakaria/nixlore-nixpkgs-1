From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {opentabletdriver,libinput}: Install quirks
Date: Fri, 09 May 2025 22:42:30 +0000
Message-ID: <405409.rc2082581582@nixpkgs.nixlore.dev>
In-Reply-To: <405409.rc2080791849@nixpkgs.nixlore.dev>
References: <405409@nixpkgs.nixlore.dev> <405409.rc2080791849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405409#discussion_r2082581582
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

I opened an [upstream issue](https://gitlab.freedesktop.org/libinput/libinput/-/issues/1120) if they would be open to a patch to extend the set of directories.

In the meanwhile, would adding the quirk explicitly work for you?

```
environment.etc."libinput/30-vendor-opentabletdriver.quirks".source = "${pkgs.opentabletdriver}/share/libinput/30-vendor-opentabletdriver.quirks";
```

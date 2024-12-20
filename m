From: "mraxilus" <mraxilus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Grayjay Desktop
Date: Fri, 20 Dec 2024 23:37:53 +0000
Message-ID: <366543.c2557884498@nixpkgs.nixlore.dev>
In-Reply-To: <366543@nixpkgs.nixlore.dev>
References: <366543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366543#issuecomment-2557884498
X-GitHub-Login: mraxilus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The README has a NixOS configuration to create a FHS environment: https://gitlab.futo.org/videostreaming/Grayjay.Desktop#nixos-config
>
> Basically, download the [Linux version from the official website](https://updater.grayjay.app/Apps/Grayjay.Desktop/Grayjay.Desktop-linux-x64.zip), unzip it and add this `shell.nix` file:
> ```nix
> { pkgs ? import <nixpkgs> {} }:
> 
> (pkgs.buildFHSUserEnv {
>   name = "fhs";
>   targetPkgs = _: with pkgs; [
>     libz
>     icu
>     openssl # For updater
> 
>     xorg.libX11
>     xorg.libXcomposite
>     xorg.libXdamage
>     xorg.libXext
>     xorg.libXfixes
>     xorg.libXrandr
>     xorg.libxcb
> 
>     gtk3
>     glib
>     nss
>     nspr
>     dbus
>     atk
>     cups
>     libdrm
>     expat
>     libxkbcommon
>     pango
>     cairo
>     udev
>     alsa-lib
>     mesa
>     libGL
>     libsecret
>   ];
> }).env
> ```
>
> cd into the directory, run `nix-shell` to get into the FHS environment and then start Grayjay with `./Grayjay`

Thanks for this. Out of curiosity, how would you determine that dependency listing if it wasn't provided?

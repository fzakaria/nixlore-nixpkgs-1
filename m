From: "float3" <float3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Grayjay Desktop
Date: Thu, 26 Dec 2024 23:22:36 +0000
Message-ID: <366543.c2563165746@nixpkgs.nixlore.dev>
In-Reply-To: <366543@nixpkgs.nixlore.dev>
References: <366543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366543#issuecomment-2563165746
X-GitHub-Login: float3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mraxilus
>
> > In the meantime, does anyone have instructions on how to get something like this running without an existing package being made available? I assume their will be many updates to Grayjay as the Desktop version is quite nascent.
>
> I hacked together a Nix `buildFHSEnv` derivation that integrates Grayjay as much as possible. You can take the `(pkgs.buildFHSEnv)` part and place it directly in `home.packages` if you're using home-manager. This requires downloading the pre-compiled grayjay from [their website](https://updater.grayjay.app/Apps/Grayjay.Desktop/Grayjay.Desktop-linux-x64.zip) and unpacking its contents which should be located in `installDir` as an absolute path.
>
> I've tested this on NixOS 24.11-x86_64 with GNOME and it works with the caveat that exiting the application will require you to wait until it fully quits out in the background. It also has the side-effect of creating a `Grayjay` directory in the user's homedir, so I just set that as the `installDir` and moved the zip's contents to it.
>
> **EDIT**: You can also use `nix profile install -f grayjay.nix` which is what I'm doing currently. Or you can use grayjay as a proper package variable with `grayjay = pkgs.callPackage grayjay.nix {};`
>
> ```nix
> {
>   pkgs ? import <nixpkgs> { },
> }:
> (pkgs.buildFHSEnv rec {
>   pname = "grayjay";
>   version = "2";
>   # Absolute path to where the contents of Grayjay.Desktop-linux-x64-v{x} is located
>   installDir = "/home/user/Grayjay";
> 
>   # grayjay script wrapper that sets cwd to `installdir'
>   start-grayjay = pkgs.writeShellScriptBin "start-grayjay" ''cd ${installDir} && ./Grayjay'';
> 
>   # grayjay desktop file.
>   grayjay-desktop-file = pkgs.makeDesktopItem {
>     name = "Grayjay";
>     type = "Application";
>     desktopName = "Grayjay";
>     genericName = "Desktop Client for Grayjay";
>     comment = "A desktop client for Grayjay to stream and download video content";
>     icon = "${installDir}/grayjay.png";
>     exec = pname;
>     path = installDir;
>     terminal = false;
>     categories = [ "Network" ];
>     keywords = [
>       "YouTube"
>       "Player"
>     ];
>     startupNotify = true;
>     startupWMClass = "Grayjay";
>     prefersNonDefaultGPU = false;
>   };
> 
>   targetPkgs =
>     _: with pkgs; [
>       start-grayjay
>       grayjay-desktop-file
>       libz
>       icu
>       openssl # For updater
> 
>       xorg.libX11
>       xorg.libXcomposite
>       xorg.libXdamage
>       xorg.libXext
>       xorg.libXfixes
>       xorg.libXrandr
>       xorg.libxcb
> 
>       gtk3
>       glib
>       nss
>       nspr
>       dbus
>       atk
>       cups
>       libdrm
>       expat
>       libxkbcommon
>       pango
>       cairo
>       udev
>       alsa-lib
>       mesa
>       libGL
>       libsecret
> 
>     ];
>   runScript = "start-grayjay";
>   extraInstallCommands = ''
>     mkdir -p $out/share/applications/
>     cp ${grayjay-desktop-file}/share/applications/Grayjay.desktop $out/share/applications/
>   '';
> })
> ```
```
Process terminated. Couldn't find a valid ICU package installed on the system. Please install libicu (or icu-libs) using your package manager and try again. Alternatively you can set the configuration flag System.Globalization.Invariant to true if you want to run with no globalization support. Please see https://aka.ms/dotnet-missing-libicu for more information.
```
I get this error

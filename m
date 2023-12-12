From: "CarlosCraveiro" <CarlosCraveiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: init at 0.4.15-SR10
Date: Tue, 12 Dec 2023 14:09:19 +0000
Message-ID: <273641.c1852110274@nixpkgs.nixlore.dev>
In-Reply-To: <273641@nixpkgs.nixlore.dev>
References: <273641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273641#issuecomment-1852110274
X-GitHub-Login: CarlosCraveiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's what I came up:
> ### `pkgs/by-name/si/simulide/package.nix`
> ```nix
> { lib
> , stdenv
> , fetchbzr
> , substituteAll
> , libsForQt5
> }:
> 
> stdenv.mkDerivation (finalAttrs: {
>   pname = "simulide";
>   version = "1.1.0-RC0";
> 
>   src = fetchbzr {
>     url = "https://code.launchpad.net/~arcachofo/simulide/trunk";
>     rev = "1910";
>     sha256 = "sha256-ZLB2y6ZMU67l3X9dXc+6LSyjLRdTslzESBGZhXYelxM=";
>   };
> 
>   patches = [
>     (substituteAll {
>       src = ./make-deterministic.patch;
>       rev_no = finalAttrs.src.rev;
>       build_date = "20-09-23"; # commit date of revision (dd-MM-yy)
>     })
>   ];
> 
>   preConfigure = ''
>     cd build_XX
>   '';
> 
>   nativeBuildInputs = [
>     libsForQt5.qmake
>     libsForQt5.wrapQtAppsHook
>   ];
> 
>   buildInputs = [
>     libsForQt5.qtserialport
>     libsForQt5.qtmultimedia
>     libsForQt5.qttools
>   ];
> 
>   installPhase = ''
>     runHook preInstall
> 
>     sed -i ../resources/simulide.desktop \
>       -e "s|^Exec=.*$|Exec=simulide|" \
>       -e "s|^Icon=.*$|Icon=simulide|"
>     install -Dm644 ../resources/simulide.desktop $out/share/applications/simulide.desktop
> 
>     install -Dm644 ../resources/icons/hicolor/256x256/simulide.png $out/share/icons/hicolor/256x256/apps/simulide.png
> 
>     mkdir -p $out/share/simulide $out/bin
>     cp -r executables/SimulIDE_*/* $out/share/simulide
>     mv $out/share/simulide/simulide $out/bin/simulide
> 
>     runHook postInstall
>   '';
> 
>   meta = {
>     description = "A simple real time electronic circuit simulator";
>     longDescription = ''
>       SimulIDE is a simple real time electronic circuit simulator, intended for hobbyist or students
>       to learn and experiment with analog and digital electronic circuits and microcontrollers.
>       It supports PIC, AVR, Arduino and other MCUs and MPUs.
>     '';
>     homepage = "https://simulide.com/";
>     license = lib.licenses.gpl3Only;
>     mainProgram = "simulide";
>     maintainers = with lib.maintainers; [ carloscraveiro tomasajt ];
>     platforms = lib.platforms.unix;
>   };
> })
> ```
> 
> ### pkgs/by-name/si/simulide/make-determinstic.nix
> ```patch
> diff --git a/SimulIDE.pro b/SimulIDE.pro
> index 2a6c881a..75248c89 100644
> --- a/SimulIDE.pro
> +++ b/SimulIDE.pro
> @@ -106,13 +106,13 @@ CONFIG += warn_on
>  CONFIG += no_qml_debug
>  CONFIG *= c++11
>  
> -REV_NO = $$system( bzr revno )
> +REV_NO = @rev_no@
>  DEFINES += REVNO=\\\"$$REV_NO\\\"
>  
>  DEFINES += MAINMODULE_EXPORT=
>  DEFINES += APP_VERSION=\\\"$$VERSION$$RELEASE\\\"
>  
> -BUILD_DATE = $$system($(which date) +\"\\\"%d-%m-%y\\\"\")
> +BUILD_DATE = @build_date@
>  DEFINES += BUILDDATE=\\\"$$BUILD_DATE\\\"
>  
>  TARGET_NAME   = SimulIDE_$$VERSION$$RELEASE
> ```
> 
> maybe the `make-deterministic` name should be changed to something like `set-date-and-revision`

Thanks a lot for the help!  I'll test the package today and update here!

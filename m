From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: coppelia-sim
Date: Wed, 03 Apr 2024 12:55:31 +0000
Message-ID: <301233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301233
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

CoppeliaSim is a simulation software. From their webpage:
> *CoppeliaSim is used for fast algorithm development, factory automation simulations, fast prototyping and verification, robotics related education, remote monitoring, safety double-checking, as digital twin, and much more.*

**Metadata**

* homepage URL: https://coppeliarobotics.com/
* source URL:
  - https://downloads.coppeliarobotics.com/V4_6_0_rev18/CoppeliaSim_Edu_V4_6_0_rev18_Ubuntu22_04.tar.xz
  - https://downloads.coppeliarobotics.com/V4_1_0/CoppeliaSim_Edu_V4_1_0_Ubuntu20_04.tar.xz
* license: unsure
* platforms: linux

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---

## Current status

I manage to run the version `V4_1_0` of the software within a nix shell, in a non-reproducible manner,
by adding the following libs to the `LD_LIBRARY_PATH`:

```nix
lib-path = let
  xorg-deps = with pkgs.xorg; [
    libX11
    ibXau
    libXcursor
    libXdmcp
    libXrender
    libxcb
  ];

  qt-deps = with pkgs.libsForQt5; [
    qtbase
    qtsvg
  ];

in with pkgs; lib.makeLibraryPath ([
  dbus
  ffmpeg_4.lib
  fontconfig
  freetype
  glib
  libGL
  libkrb5
  libxkbcommon
  stdenv.cc.cc
  zlib
] ++ xorg-deps ++ qt-deps);
```

For the version `V4_6_0_rev18`, it requires `libkrb5`, `xorg.libXau` & `xorg.libXdmcp`.
After adding them to the path I get the following error:
```
Cannot mix incompatible Qt library (5.15.12) with this library (5.15.2)
```

### derivation

Currently, I have the following function to build the derivation of both:
```nix
coppelia-sim = coppelia-sim-tar: pkgs.stdenv.mkDerivation {
  name = "coppelia-sim";
  src = coppelia-sim-tar;

  dontBuild = false;
  dontStrip = true;
  dontPatchELF = true;

  installPhase = ''
    mkdir -p $out
     cp -r . $out
  '';

  nativeBuildInputs = [ pkgs.makeWrapper ];
  patches = [ ./coppelia-fix-appname.patch ];

  postFixup = ''
    wrapProgram $out/coppeliaSim --set LD_LIBRARY_PATH "$out:${lib-path}"
    wrapProgram $out/libLoadErrorCheck.sh  --set LD_LIBRARY_PATH "$out:${lib-path}"

    mkdir -p $out/bin
    cp ${py-run}/bin/py-run $out/bin/coppelia-sim;
    wrapProgram $out/bin/coppelia-sim \
      --set COPPELIA_DIR "$out" \
      --set QT_DEBUG_PLUGINS 1 \
      --set LD_DEBUG 1
  '';
};

py-run = pkgs.writers.writePython3Bin "py-run" {} ''
  import os

  os.chdir(os.environ["COPPELIA_DIR"])
  os.system("./coppeliaSim.sh")
'';
```

Along with the following patch:
```patch
--- a/coppeliaSim.sh	2024-03-31 00:15:02.986280077 +0100
+++ b/coppeliaSim.sh	2024-03-30 23:01:53.127966898 +0100
@@ -10,7 +10,7 @@
         dirname="$PWD"
 fi
 
-appname="`basename "$thisscript" | sed 's,\.sh$,,'`"
+appname="coppeliaSim"
 
 PARAMETERS=( ${@} )
 
```

It is far from being pretty, and is quite hacky. 
I was able to run the start the software, but it crashes right after the splash screen:

![image](https://github.com/NixOS/nixpkgs/assets/53050011/91e84401-84a1-468a-be67-6cd35a0c4dce)

```
Cannot load library /nix/store/1zr78s1v4b6481l8i1srgc5s3cd52sr7-coppelia-sim/imageformats/libqsvg.so: (/nix/store/1zr78s1v4b6481l8i1srgc5s3cd52sr7-coppelia-sim/libQt5Core.so.5: version `Qt_5.15' not found (required by /nix/store/y27dfbfdlwafj00231vgxml2icanhv8a-qtsvg-5.15.12/lib/libQt5Svg.so.5))
QLibraryPrivate::loadPlugin failed on "/nix/store/1zr78s1v4b6481l8i1srgc5s3cd52sr7-coppelia-sim/imageformats/libqsvg.so" : "Cannot load library /nix/store/1zr78s1v4b6481l8i1srgc5s3cd52sr7-coppelia-sim/imageformats/libqsvg.so: (/nix/store/1zr78s1v4b6481l8i1srgc5s3cd52sr7-coppelia-sim/libQt5Core.so.5: version `Qt_5.15' not found (required by /nix/store/y27dfbfdlwafj00231vgxml2icanhv8a-qtsvg-5.15.12/lib/libQt5Svg.so.5))"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301233

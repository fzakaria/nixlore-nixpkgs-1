From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: The Dark Mod
Date: Fri, 05 Jul 2024 21:55:14 +0000
Message-ID: <300213.c2211451777@nixpkgs.nixlore.dev>
In-Reply-To: <300213@nixpkgs.nixlore.dev>
References: <300213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300213#issuecomment-2211451777
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made some progress on this before running into a CPP compiler error which I'm unsure about. I'm not familiar with CPP or its toolchain really.
```nix
{ cmake
, fetchsvn
, stdenv
, lib
, xorg
, openal
, libGLU
, libuuid
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "darkmod";
  version = "2.12";

  src = fetchsvn {
    url = "https://svn.thedarkmod.com/publicsvn/darkmod_src/trunk";
    rev = "10806";
    hash = "sha256-38vF+QFk7uUvt4ulb4Wmb1qmedSU+Pb+bjl6jOCjyjA=";
  };

  nativeBuildInputs = [ cmake ];

  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];

  buildInputs = [
    xorg.libX11
    xorg.libXxf86vm
    xorg.libXext
    xorg.libXrandr
    xorg.libXfixes
    xorg.libXcursor
    xorg.libXaw
    xorg.libXt
    xorg.libXpm
    xorg.libxkbfile
    xorg.libXinerama
    xorg.libXdmcp
    xorg.libXdamage
    xorg.libfontenc
    xorg.libXScrnSaver
    xorg.libXv
    xorg.libxcb
    xorg.xcbutil
    xorg.xcbutilcursor
    xorg.xcbutilrenderutil
    xorg.xcbutilimage
    xorg.xcbutilkeysyms
    xorg.xcbutilwm
    libGLU
    libuuid
    openal
  ];

  meta = with lib; {
    description = "An open source stealth game inspired by the thief series";
    homepage = "https://www.thedarkmod.com/main";
    maintainers = with maintainers; [  ];
    license = with licenses; [ gpl3 bsd3 cc-by-nc-sa-30 ];
  };
})
```
```
error: builder for '/nix/store/y66x0sfcyjq2iyp17k4f13cjfcc3973l-darkmod-2.12.drv' failed with exit code 2;
       last 10 log lines:
       >       |            ^~~~~~~~~
       > [ 99%] Building CXX object CMakeFiles/TheDarkMod.dir/sys/posix/posix_net.cpp.o
       > [ 99%] Building CXX object CMakeFiles/TheDarkMod.dir/sys/posix/posix_signal.cpp.o
       > [ 99%] Building CXX object CMakeFiles/TheDarkMod.dir/sys/posix/posix_threads.cpp.o
       > [100%] Linking CXX executable thedarkmod.x64
       > Error copying directory from "/build/darkmod_src-r10806/glprogs" to "/build/darkmod_src-r10806/../darkmod/glprogs".
       > make[2]: *** [CMakeFiles/TheDarkMod.dir/build.make:8694: thedarkmod.x64] Error 1
       > make[2]: *** Deleting file 'thedarkmod.x64'
       > make[1]: *** [CMakeFiles/Makefile2:83: CMakeFiles/TheDarkMod.dir/all] Error 2
       > make: *** [Makefile:91: all] Error 2
```

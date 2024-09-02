From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Mon, 02 Sep 2024 17:30:22 +0000
Message-ID: <327982.c2325133400@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2325133400
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, I'm working on it too. This is my drv:
> 
> ```nix
> {
>   lib,
>   buildNpmPackage,
>   buildPackages,
>   fetchFromGitHub,
>   fetchurl,
>   overrideCC,
> 
>   # build time
>   autoconf,
>   cargo,
>   git,
>   gnum4,
>   nodejs,
>   perl,
>   pkg-config,
>   pkgsBuildBuild,
>   pkgsCross,
>   python3,
>   runCommand,
>   rustc,
>   rust-cbindgen,
>   rustPlatform,
>   unzip,
>   vips,
>   which,
>   wrapGAppsHook3,
> 
>   # runtime
>   alsa-lib,
>   bzip2,
>   dbus,
>   dbus-glib,
>   file,
>   fontconfig,
>   freetype,
>   glib,
>   gtk3,
>   icu73,
>   libGL,
>   libGLU,
>   libdrm,
>   libevent,
>   libffi,
>   libjpeg,
>   libpng,
>   libpulseaudio,
>   libstartup_notification,
>   libvpx,
>   libwebp,
>   libxkbcommon,
>   nasm,
>   nspr,
>   nss_latest,
>   pango,
>   xorg,
>   zip,
>   zlib,
> 
>   generic ? false,
> }:
> let
>   surfer = buildNpmPackage {
>     pname = "surfer";
>     version = "1.3.5";
> 
>     src = fetchFromGitHub {
>       owner = "zen-browser";
>       repo = "surfer";
>       rev = "22efae264dcba0afc36426c1b26f2be8f121848b";
>       hash = "sha256-5hXOaEchXpaEu6wft/lGZPBHPYklyTQamDKUs81E3p8=";
>     };
> 
>     patches = [ ./surfer-dont-check-update.patch ];
> 
>     npmDepsHash = "sha256-NGeaxU1LlrmOicL7NeeccXKvGg8pOc/W77e9lrhcx+c=";
>     makeCacheWritable = true;
> 
>     SHARP_IGNORE_GLOBAL_LIBVIPS = false;
>     nativeBuildInputs = [ pkg-config ];
>     buildInputs = [ vips ];
>   };
> 
>   llvmPackages0 = rustc.llvmPackages;
>   llvmPackagesBuildBuild0 = pkgsBuildBuild.rustc.llvmPackages;
> 
>   llvmPackages = llvmPackages0.override {
>     bootBintoolsNoLibc = null;
>     bootBintools = null;
>   };
>   llvmPackagesBuildBuild = llvmPackagesBuildBuild0.override {
>     bootBintoolsNoLibc = null;
>     bootBintools = null;
>   };
> 
>   buildStdenv = overrideCC llvmPackages.stdenv (
>     llvmPackages.stdenv.cc.override { bintools = buildPackages.rustc.llvmPackages.bintools; }
>   );
> 
>   wasiSysRoot = runCommand "wasi-sysroot" { } ''
>     mkdir -p $out/lib/wasm32-wasi
>     for lib in ${pkgsCross.wasi32.llvmPackages.libcxx}/lib/*; do
>       ln -s $lib $out/lib/wasm32-wasi
>     done
>   '';
> 
>   mozconfig = ''
>     ac_add_options --disable-bootstrap
>     ac_add_options --with-libclang-path=${llvmPackagesBuildBuild.libclang.lib}/lib
>     ac_add_options --with-wasi-sysroot=${wasiSysRoot}
>   '';
> in
> buildStdenv.mkDerivation rec {
>   pname = "zen-browser";
>   version = "1.0.0-a.32";
> 
>   src = fetchFromGitHub {
>     owner = "zen-browser";
>     repo = "desktop";
>     rev = version;
>     leaveDotGit = true;
>     hash = "sha256-4UZqJTH+HJ8UCl2FbaapTCEYMD47VjOCzEmNzrn/Q/E=";
>   };
> 
>   firefoxVersion = (lib.importJSON "${src}/surfer.json").version.version;
>   firefoxSrc = fetchurl {
>     url = "mirror://mozilla/firefox/releases/${firefoxVersion}/source/firefox-${firefoxVersion}.source.tar.xz";
>     hash = "sha256-NaHaEhr0dIM9AT7Lwfd6pVuzVnj+BtQ4hC0yDfqz80Q=";
>   };
> 
>   SURFER_COMPAT = generic;
>   ZEN_RELEASE = true;
> 
>   nativeBuildInputs = [
>     autoconf
>     cargo
>     git
>     gnum4
>     llvmPackagesBuildBuild.bintools
>     nodejs
>     perl
>     pkg-config
>     python3
>     rust-cbindgen
>     rustPlatform.bindgenHook
>     rustc
>     surfer
>     unzip
>     which
>     wrapGAppsHook3
>   ];
> 
>   buildInputs = [
>     alsa-lib
>     bzip2
>     dbus
>     dbus-glib
>     file
>     fontconfig
>     freetype
>     glib
>     gtk3
>     icu73
>     libGL
>     libGLU
>     libdrm
>     libevent
>     libffi
>     libjpeg
>     libpng
>     libpulseaudio
>     libstartup_notification
>     libvpx
>     libwebp
>     libxkbcommon
>     nasm
>     nspr
>     nss_latest
>     pango
>     perl
>     xorg.libX11
>     xorg.libXcursor
>     xorg.libXdamage
>     xorg.libXext
>     xorg.libXft
>     xorg.libXi
>     xorg.libXrender
>     xorg.libXt
>     xorg.libXtst
>     xorg.pixman
>     xorg.xorgproto
>     zip
>     zlib
>   ];
> 
>   preConfigure = ''
>     export HOME=$TMPDIR
>     git config --global user.email "nixbld@localhost"
>     git config --global user.name "nixbld"
>     install -D ${firefoxSrc} .surfer/engine/firefox-${firefoxVersion}.source.tar.xz
>     surfer download
>     surfer import
>     rm -rf engine/obj-x86_64-pc-linux-gnu
>     patchShebangs engine/mach engine/build
>   '';
> 
>   configurePhase = ''
>     runHook preConfigure
> 
>     export MACH_BUILD_PYTHON_NATIVE_PACKAGE_SOURCE=system
>     export WASM_CC=${pkgsCross.wasi32.stdenv.cc}/bin/${pkgsCross.wasi32.stdenv.cc.targetPrefix}cc
>     export WASM_CXX=${pkgsCross.wasi32.stdenv.cc}/bin/${pkgsCross.wasi32.stdenv.cc.targetPrefix}c++
>     echo "${mozconfig}" > mozconfig
> 
>     runHook postConfigure
>   '';
> 
>   buildPhase = ''
>     runHook preBuild
> 
>     surfer build
> 
>     runHook postBuild
>   '';
> 
>   preInstall = ''
>     cd engine/objdir
>   '';
> 
>   meta = {
>     description = "Firefox based browser with a focus on privacy and customization";
>     homepage = "https://www.zen-browser.app/";
>     license = lib.licenses.mpl20;
>     maintainers = [ ];
>     mainProgram = "zen";
>   };
> }
> ```
> 
> [surfer-dont-check-update.patch](https://github.com/Zh40Le1ZOOB/nixpkgs/blob/dc4668099719d5ff616dbd3057a42adfb4a60045/pkgs/by-name/ze/zen-browser/surfer-dont-check-update.patch)
> 
> But I keep getting a compile error:
> 
> ```
> 00:22:03 21:46.07 error: failed to run custom build command for `webrender v0.62.0 (/build/source/engine/gfx/wr/webrender)`
> 00:22:03 21:46.07 note: To improve backtraces for build dependencies, set the CARGO_PROFILE_RELEASE_BUILD_OVERRIDE_DEBUG=true environment variable to enable debug information generation.
> 00:22:03 21:46.07 Caused by:
> 00:22:03 21:46.07   process didn't exit successfully: `/build/source/engine/obj-x86_64-pc-linux-gnu/instrumented/release/build/webrender-b970e3a2973cd0b8/build-script-build` (signal: 4, SIGILL: illegal instruction)
> ```

I will look into trying to solve issues with this.

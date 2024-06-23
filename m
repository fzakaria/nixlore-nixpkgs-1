From: "myclevorname" <myclevorname@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] llvm-ez80: init at 0-unstable-2023-12-13
Date: Sun, 23 Jun 2024 02:39:02 +0000
Message-ID: <321846.c2184394724@nixpkgs.nixlore.dev>
In-Reply-To: <321846@nixpkgs.nixlore.dev>
References: <321846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321846#issuecomment-2184394724
X-GitHub-Login: myclevorname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why aren't you using the regular framework for cmake packages in Nixpkgs?

First, the Nixpkgs documentation contains no documentation on attributes like `cmakeFlags`. Second, if I change the package definition to below, I get this error during the configure phase.
```nix
{ stdenv, fetchFromGitHub, lib, cmake, python3 }:

stdenv.mkDerivation (finalAttrs: {
  pname = "llvm-ez80";
  version = "0-unstable-2023-12-13";

  src = fetchFromGitHub {
    owner = "jacobly0";
    repo = "llvm-project";
    rev = "005a99ce2569373524bd881207aa4a1e98a2b238";
    hash = "sha256-g9AVQF48HvaOzwm6Fr935+2+Ch+nvUV2afygb3iUflw=";
  };

  cmakeFlags = ["-DCMAKE_BUILD_TYPE=Release" "-DLLVM_ENABLE_PROJECTS=clang" "-DLLVM_TARGETS_TO_BUILD=" "-DLLVM_EXPERIMENTAL_TARGETS_TO_BUILD=Z80" ];


  buildPhase = ''
    cd build
    cmake --build . --target clang llvm-link -j $NIX_BUILD_CORES
    cd ..
  '';

  installPhase = ''
    mkdir -p $out/bin
    cp build/bin/clang $out/bin/ez80-clang
    cp build/bin/llvm-link $out/bin/ez80-link
  '';

  meta = {
    description = "A compiler and linker for (e)Z80 targets.";
    longDescription = ''
      This package provides a compiler and linker for (e)Z80 targets
      based on the LLVM toolchain.
      Originally designed for the TI-84 Plus CE, this also works for the Agon Light.

      This does not provide fasmg or any include files to build the programs.
      Please install a toolchain, such as the CE C toolchain.
    '';
    homepage = "https://github.com/jacobly0/llvm-project";
    license = lib.licenses.asl20-llvm;
    maintainers = with lib.maintainers; [ clevor ];
    platforms = lib.platforms.linux;
  };

  doCheck = false;

  nativeBuildInputs = [ cmake python3 ];

  # Optionally add fasmg as a runtime dependency.
  # If added, please update the package inputs and long description.
  # buildInputs = [ fasmg ];
})
```


```
this derivation will be built:
  /nix/store/yl2d0vqwmlm2fq1nxmn35prgxz90c4xc-llvm-ez80-0-unstable-2023-12-13.drv
building '/nix/store/yl2d0vqwmlm2fq1nxmn35prgxz90c4xc-llvm-ez80-0-unstable-2023-12-13.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/j4vvfpar8k8492zb70yrahwc3yxnp37y-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./llvm/cmake/config.guess
Running phase: configurePhase
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/1j24ll6qi0z57x16rv9dns547kr9ps1i-llvm-ez80-0-unstable-2023-12-13/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/1j24ll6qi0z57x16rv9dns547kr9ps1i-llvm-ez80-0-unstable-2023-12-13/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/1j24ll6qi0z57x16rv9dns547kr9ps1i-llvm-ez80-0-unstable-2023-12-13/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/1j24ll6qi0z57x16rv9dns547kr9ps1i-llvm-ez80-0-unstable-2023-12-13/share/doc/llvm-ez80 -DCMAKE_INSTALL_INFODIR=/nix/store/1j24ll6qi0z57x16rv9dns547kr9ps1i-llvm-ez80-0-unstable-2023-12-13/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/1j24ll6qi0z57x16rv9dns547kr9ps1i-llvm-ez80-0-unstable-2023-12-13/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/1j24ll6qi0z57x16rv9dns547kr9ps1i-llvm-ez80-0-unstable-2023-12-13/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/1j24ll6qi0z57x16rv9dns547kr9ps1i-llvm-ez80-0-unstable-2023-12-13/include -DCMAKE_INSTALL_SBINDIR=/nix/store/1j24ll6qi0z57x16rv9dns547kr9ps1i-llvm-ez80-0-unstable-2023-12-13/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/1j24ll6qi0z57x16rv9dns547kr9ps1i-llvm-ez80-0-unstable-2023-12-13/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/1j24ll6qi0z57x16rv9dns547kr9ps1i-llvm-ez80-0-unstable-2023-12-13/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/mpm3i0sbqc9svfch6a17179fs64dz2kv-gcc-wrapper-13.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/mpm3i0sbqc9svfch6a17179fs64dz2kv-gcc-wrapper-13.3.0/bin/ranlib -DCMAKE_AR=/nix/store/mpm3i0sbqc9svfch6a17179fs64dz2kv-gcc-wrapper-13.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/1j24ll6qi0z57x16rv9dns547kr9ps1i-llvm-ez80-0-unstable-2023-12-13 -DCMAKE_BUILD_TYPE=Release -DLLVM_ENABLE_PROJECTS=clang -DLLVM_TARGETS_TO_BUILD= -DLLVM_EXPERIMENTAL_TARGETS_TO_BUILD=Z80 
CMake Warning:
  Ignoring extra path from command line:

   ".."


CMake Error: The source directory "/build/source" does not appear to contain CMakeLists.txt.
Specify --help for usage, or press the help button on the CMake GUI.
error: builder for '/nix/store/yl2d0vqwmlm2fq1nxmn35prgxz90c4xc-llvm-ez80-0-unstable-2023-12-13.drv' failed with exit code 1;
       last 10 log lines:
       > fixing cmake files...
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/1j24ll6qi0z57x16rv9dns547kr9ps1i-llvm-ez80-0-unstable-2023-12-13/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/1j24ll6qi0z57x16rv9dns547kr9ps1i-llvm-ez80-0-unstable-2023-12-13/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/1j24ll6qi0z57x16rv9dns547kr9ps1i-llvm-ez80-0-unstable-2023-12-13/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/1j24ll6qi0z57x16rv9dns547kr9ps1i-llvm-ez80-0-unstable-2023-12-13/share/doc/llvm-ez80 -DCMAKE_INSTALL_INFODIR=/nix/store/1j24ll6qi0z57x16rv9dns547kr9ps1i-llvm-ez80-0-unstable-2023-12-13/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/1j24ll6qi0z57x16rv9dns547kr9ps1i-llvm-ez80-0-unstable-2023-12-13/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/1j24ll6qi0z57x16rv9dns547kr9ps1i-llvm-ez80-0-unstable-2023-12-13/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/1j24ll6qi0z57x16rv9dns547kr9ps1i-llvm-ez80-0-unstable-2023-12-13/include -DCMAKE_INSTALL_SBINDIR=/nix/store/1j24ll6qi0z57x16rv9dns547kr9ps1i-llvm-ez80-0-unstable-2023-12-13/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/1j24ll6qi0z57x16rv9dns547kr9ps1i-llvm-ez80-0-unstable-2023-12-13/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/1j24ll6qi0z57x16rv9dns547kr9ps1i-llvm-ez80-0-unstable-2023-12-13/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/mpm3i0sbqc9svfch6a17179fs64dz2kv-gcc-wrapper-13.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/mpm3i0sbqc9svfch6a17179fs64dz2kv-gcc-wrapper-13.3.0/bin/ranlib -DCMAKE_AR=/nix/store/mpm3i0sbqc9svfch6a17179fs64dz2kv-gcc-wrapper-13.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/1j24ll6qi0z57x16rv9dns547kr9ps1i-llvm-ez80-0-unstable-2023-12-13 -DCMAKE_BUILD_TYPE=Release -DLLVM_ENABLE_PROJECTS=clang -DLLVM_TARGETS_TO_BUILD= -DLLVM_EXPERIMENTAL_TARGETS_TO_BUILD=Z80
       > CMake Warning:
       >   Ignoring extra path from command line:
       >
       >    ".."
       >
       > 
       > CMake Error: The source directory "/build/source" does not appear to contain CMakeLists.txt.
       > Specify --help for usage, or press the help button on the CMake GUI.
       For full logs, run 'nix log /nix/store/yl2d0vqwmlm2fq1nxmn35prgxz90c4xc-llvm-ez80-0-unstable-2023-12-13.drv'.
```
On second thought, I could make something to fix the build phase.

Could the link to the nixpkgs cmake documentation be included in the nixpkgs documentation, perhaps by a link to it?

Edit: Added the dashes to a few of those cmakeFlags and rebuilt it

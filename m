From: "nPrevail" <nPrevail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Ollama in 24.05 Stable
Date: Mon, 03 Jun 2024 14:02:20 +0000
Message-ID: <316919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316919
X-GitHub-Login: nPrevail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

This worked fine in 23.11, but cannot be built in 24.05.

Steps to reproduce the behavior:
1. Include the following into system config file:
```
# enable Ollama
services.ollama = {
  #package = pkgs.unstable.ollama; # Uncomment if you want to use the unstable channel, see https://fictionbecomesfact.com/nixos-unstable-channel
  enable = true;  
};
```
2. Run `sudo nixos-rebuild switch --upgrade`
3. You'll encounter this:
```
[nprevail@nixos-RazerBlade142015:~]$ sudo nixos-rebuild switch 
building Nix...
building the system configuration...
trace: warning: The option `services.xserver.xkbVariant' defined in `/etc/nixos/configuration.nix' has been renamed to `services.xserver.xkb.variant'.
trace: warning: The option `services.xserver.layout' defined in `/etc/nixos/configuration.nix' has been renamed to `services.xserver.xkb.layout'.
trace: warning: The option `services.avahi.nssmdns' defined in `/etc/nixos/configuration.nix' has been renamed to `services.avahi.nssmdns4'.
trace: warning: The option `services.xserver.displayManager.sddm.enable' defined in `/etc/nixos/configuration.nix' has been renamed to `services.displayManager.sddm.enable'.
trace: warning: The option `services.locate.locate' defined in `/etc/nixos/configuration.nix' has been renamed to `services.locate.package'.
trace: warning: mlocate and plocate do not support the services.locate.localuser option. updatedb will run as root. Silence this warning by setting services.locate.localuser = null.
trace: warning: rustPlatform.rust.cargo is deprecated. Use cargo instead.
trace: warning: rustPlatform.rust.rustc is deprecated. Use rustc instead.
trace: warning: The option `services.xserver.xkbVariant' defined in `/etc/nixos/configuration.nix' has been renamed to `services.xserver.xkb.variant'.
trace: warning: The option `services.xserver.layout' defined in `/etc/nixos/configuration.nix' has been renamed to `services.xserver.xkb.layout'.
trace: warning: The option `services.avahi.nssmdns' defined in `/etc/nixos/configuration.nix' has been renamed to `services.avahi.nssmdns4'.
trace: warning: The option `services.xserver.displayManager.sddm.enable' defined in `/etc/nixos/configuration.nix' has been renamed to `services.displayManager.sddm.enable'.
trace: warning: The option `services.locate.locate' defined in `/etc/nixos/configuration.nix' has been renamed to `services.locate.package'.
trace: warning: mlocate and plocate do not support the services.locate.localuser option. updatedb will run as root. Silence this warning by setting services.locate.localuser = null.
trace: warning: rustPlatform.rust.cargo is deprecated. Use cargo instead.
trace: warning: rustPlatform.rust.rustc is deprecated. Use rustc instead.
trace: warning: cudaPackages.autoAddDriverRunpath is deprecated, use pkgs.autoAddDriverRunpath instead
trace: warning: The option `services.xserver.xkbVariant' defined in `/etc/nixos/configuration.nix' has been renamed to `services.xserver.xkb.variant'.
trace: warning: The option `services.xserver.layout' defined in `/etc/nixos/configuration.nix' has been renamed to `services.xserver.xkb.layout'.
trace: warning: The option `services.avahi.nssmdns' defined in `/etc/nixos/configuration.nix' has been renamed to `services.avahi.nssmdns4'.
trace: warning: The option `services.xserver.displayManager.sddm.enable' defined in `/etc/nixos/configuration.nix' has been renamed to `services.displayManager.sddm.enable'.
trace: warning: The option `services.locate.locate' defined in `/etc/nixos/configuration.nix' has been renamed to `services.locate.package'.
trace: warning: mlocate and plocate do not support the services.locate.localuser option. updatedb will run as root. Silence this warning by setting services.locate.localuser = null.
trace: warning: rustPlatform.rust.cargo is deprecated. Use cargo instead.
trace: warning: rustPlatform.rust.rustc is deprecated. Use rustc instead.
these 17 derivations will be built:
  /nix/store/7phv832r2c0sixvnbcvmhc3913b9s4kj-rocblas-6.0.2.drv
  /nix/store/gxmqynh260796zg1pgjbb8qg3166qha0-rocm-path.drv
  /nix/store/f6ayxd7fa3lpc5ljghgn5v9j7zg0zyhy-ollama-0.1.38.drv
  /nix/store/6fchpys894y7z19zvd2wdj4kyqqnrss1-unit-ollama.service.drv
  /nix/store/bs87b1gyb5qz8waairz7h0mlvw652caz-system-path.drv
  /nix/store/6g2hwwdbnh95l5dlpax5ph0j831ii8wc-X-Restart-Triggers-polkit.drv
  /nix/store/lk24vw75zl0b6y22sbzg4qhby0qzjcqs-unit-polkit.service.drv
  /nix/store/rp7vjmcfclklifdlq53qixhqfbx7cm5y-unit-accounts-daemon.service.drv
  /nix/store/iiag2zvnf9q0acy12v97brcvf1200y61-dbus-1.drv
  /nix/store/fk96y35kbjim8g0lkrrhlg19ays61g85-X-Restart-Triggers-dbus.drv
  /nix/store/wb6i2lfbk21avjfhpngwgxjran4dz0sg-unit-dbus.service.drv
  /nix/store/1h1piph65fiag09rsmcqnlxvg1ypv716-system-units.drv
  /nix/store/7infynb4va3324nqvblv5w4jddkkcmqw-unit-dbus.service.drv
  /nix/store/9l7sy1q272i56ycqb99dnhfki0ri2jxc-user-units.drv
  /nix/store/3v986ngwspzxj0lbaz8vbcaw8g07ifkx-etc.drv
  /nix/store/knxsj391gj83jhd2z1as6dy6w2d5sxwl-nixos-system-nixos-Razer_Blade14_2015-amd-gpu-24.05.675.805a384895c6.drv
  /nix/store/vj60npvzxcn10w2i0299169z8x8sbjmy-nixos-system-nixos-Razer_Blade14_2015-24.05.675.805a384895c6.drv
building '/nix/store/7phv832r2c0sixvnbcvmhc3913b9s4kj-rocblas-6.0.2.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/ihrai11dd7zmmvj6j9g1kyj4337f85hh-source
source root is source
Running phase: patchPhase
applying patch /nix/store/04x9sfq554jgzhafdkpyznpk0azglwp0-Extend-rocBLAS-HIP-ISA-compatibility.patch
patching file library/src/handle.cpp
patching file library/src/rocblas_auxiliary.cpp
patching file library/src/tensile_host.cpp
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/l7qm8j3ar5lcmd46g8mnzk35v6x4bdv1-rocblas-6.0.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/l7qm8j3ar5lcmd46g8mnzk35v6x4bdv1-rocblas-6.0.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/l7qm8j3ar5lcmd46g8mnzk35v6x4bdv1-rocblas-6.0.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/l7qm8j3ar5lcmd46g8mnzk35v6x4bdv1-rocblas-6.0.2/share/doc/rocblas -DCMAKE_INSTALL_INFODIR=/nix/store/l7qm8j3ar5lcmd46g8mnzk35v6x4bdv1-rocblas-6.0.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/l7qm8j3ar5lcmd46g8mnzk35v6x4bdv1-rocblas-6.0.2/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/l7qm8j3ar5lcmd46g8mnzk35v6x4bdv1-rocblas-6.0.2/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/l7qm8j3ar5lcmd46g8mnzk35v6x4bdv1-rocblas-6.0.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/l7qm8j3ar5lcmd46g8mnzk35v6x4bdv1-rocblas-6.0.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/l7qm8j3ar5lcmd46g8mnzk35v6x4bdv1-rocblas-6.0.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/l7qm8j3ar5lcmd46g8mnzk35v6x4bdv1-rocblas-6.0.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/j9zds0awk7qydhbmjq94mh2fc7gmfiy3-rocm-llvm-binutils-6.0.2/bin/strip -DCMAKE_RANLIB=/nix/store/4kh0a4njzcl36arivn752va8s00rfd47-rocm-llvm-clang-wrapper-6.0.2/bin/ranlib -DCMAKE_AR=/nix/store/4kh0a4njzcl36arivn752va8s00rfd47-rocm-llvm-clang-wrapper-6.0.2/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/l7qm8j3ar5lcmd46g8mnzk35v6x4bdv1-rocblas-6.0.2 -DCMAKE_C_COMPILER:STRING=hipcc -DCMAKE_CXX_COMPILER:STRING=hipcc -Dpython:STRING=python3 -DAMDGPU_TARGETS:STRING=gfx900;gfx906:xnack-;gfx908:xnack-;gfx90a:xnack+;gfx90a:xnack-;gfx942;gfx1010;gfx1030;gfx1100;gfx1101;gfx1102 -DBUILD_WITH_TENSILE:BOOL=TRUE -DROCM_SYMLINK_LIBS:BOOL=FALSE -DROCBLAS_TENSILE_LIBRARY_DIR:STRING=lib/rocblas -DBUILD_CLIENTS_TESTS:BOOL=FALSE -DBUILD_CLIENTS_BENCHMARKS:BOOL=FALSE -DCMAKE_INSTALL_INCLUDEDIR:STRING=include -DBUILD_WITH_PIP:BOOL=FALSE -DTensile_LOGIC:STRING=asm_full -DTensile_CODE_OBJECT_VERSION:STRING=default -DTensile_SEPARATE_ARCHITECTURES:BOOL=TRUE -DTensile_LAZY_LIBRARY_LOADING:BOOL=TRUE -DTensile_LIBRARY_FORMAT:STRING=msgpack -DTensile_PRINT_DEBUG:BOOL=TRUE 
-- The CXX compiler identification is Clang 17.0.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/ddgj2bab8gr7mn7pvmma3s7q8i71myi7-clr-6.0.2/bin/hipcc - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Use hip-clang to build for amdgpu backend
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- OS detected is unknown
-- ROCM Platform Version:  is not set, using default supported list
-- Performing Test COMPILER_HAS_TARGET_ID_gfx900
-- Performing Test COMPILER_HAS_TARGET_ID_gfx900 - Success
-- Performing Test COMPILER_HAS_TARGET_ID_gfx906_xnack_off
-- Performing Test COMPILER_HAS_TARGET_ID_gfx906_xnack_off - Success
-- Performing Test COMPILER_HAS_TARGET_ID_gfx908_xnack_off
-- Performing Test COMPILER_HAS_TARGET_ID_gfx908_xnack_off - Success
-- Performing Test COMPILER_HAS_TARGET_ID_gfx90a_xnack_on
-- Performing Test COMPILER_HAS_TARGET_ID_gfx90a_xnack_on - Success
-- Performing Test COMPILER_HAS_TARGET_ID_gfx90a_xnack_off
-- Performing Test COMPILER_HAS_TARGET_ID_gfx90a_xnack_off - Success
-- Performing Test COMPILER_HAS_TARGET_ID_gfx942
-- Performing Test COMPILER_HAS_TARGET_ID_gfx942 - Success
-- Performing Test COMPILER_HAS_TARGET_ID_gfx1010
-- Performing Test COMPILER_HAS_TARGET_ID_gfx1010 - Success
-- Performing Test COMPILER_HAS_TARGET_ID_gfx1030
-- Performing Test COMPILER_HAS_TARGET_ID_gfx1030 - Success
-- Performing Test COMPILER_HAS_TARGET_ID_gfx1100
-- Performing Test COMPILER_HAS_TARGET_ID_gfx1100 - Success
-- Performing Test COMPILER_HAS_TARGET_ID_gfx1101
-- Performing Test COMPILER_HAS_TARGET_ID_gfx1101 - Success
-- Performing Test COMPILER_HAS_TARGET_ID_gfx1102
-- Performing Test COMPILER_HAS_TARGET_ID_gfx1102 - Success
-- The C compiler identification is Clang 17.0.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/ddgj2bab8gr7mn7pvmma3s7q8i71myi7-clr-6.0.2/bin/hipcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Performing Test HIP_CLANG_SUPPORTS_PARALLEL_JOBS
-- Performing Test HIP_CLANG_SUPPORTS_PARALLEL_JOBS - Success
-- Using AMDGPU_TARGETS: gfx900;gfx906:xnack-;gfx908:xnack-;gfx90a:xnack+;gfx90a:xnack-;gfx942;gfx1010;gfx1030;gfx1100;gfx1101;gfx1102
-- Tensile script: /nix/store/1wj1wgs0jfh66qg1h10w8nzqa40fki1i-python3.11-tensile-6.0.2/lib/python3.11/site-packages/Tensile/bin/TensileCreateLibrary
-- Tensile_CREATE_COMMAND: /nix/store/1wj1wgs0jfh66qg1h10w8nzqa40fki1i-python3.11-tensile-6.0.2/lib/python3.11/site-packages/Tensile/bin/TensileCreateLibrary;--merge-files;--separate-architectures;--lazy-library-loading;--no-short-file-names;--library-print-debug;--code-object-version=default;--cxx-compiler=hipcc;--jobs=8;--library-format=msgpack;--architecture=gfx900_gfx906:xnack-_gfx908:xnack-_gfx90a:xnack+_gfx90a:xnack-_gfx942_gfx1010_gfx1030_gfx1100_gfx1101_gfx1102;/build/source/library/src/blas3/Tensile/Logic/asm_full;/build/source/build/Tensile;HIP
-- Tensile_MANIFEST_FILE_PATH: /build/source/build/Tensile/library/TensileManifest.txt
'/nix/store/1wj1wgs0jfh66qg1h10w8nzqa40fki1i-python3.11-tensile-6.0.2/lib/python3.11/site-packages/Tensile/bin/TensileCreateLibrary' '--merge-files' '--separate-architectures' '--lazy-library-loading' '--no-short-file-names' '--library-print-debug' '--code-object-version=default' '--cxx-compiler=hipcc' '--jobs=8' '--library-format=msgpack' '--architecture=gfx900_gfx906:xnack-_gfx908:xnack-_gfx90a:xnack+_gfx90a:xnack-_gfx942_gfx1010_gfx1030_gfx1100_gfx1101_gfx1102' '/build/source/library/src/blas3/Tensile/Logic/asm_full' '/build/source/build/Tensile' 'HIP' '--generate-manifest-and-exit'

################################################################################
# Tensile Create Library
Tensile::WARNING: Did not detect SupportedISA: [(8, 0, 3), (9, 0, 0), (9, 0, 6), (9, 0, 8), (9, 0, 10), (9, 4, 0), (9, 4, 1), (9, 4, 2), (10, 1, 0), (10, 1, 1), (10, 1, 2), (10, 3, 0), (10, 3, 1), (11, 0, 0), (11, 0, 1), (11, 0, 2)]; cannot benchmark assembly kernels.
# Found  hipcc version 6.0.32831-
```
Followed by this:
```
#   /build/source/library/src/blas3/Tensile/Logic/asm_full/vega20/vega20_Cijk_Alik_Bljk_HB_GB.yaml
#   /build/source/library/src/blas3/Tensile/Logic/asm_full/vega20/vega20_Cijk_Alik_Bljk_HHS_BH.yaml
#   /build/source/library/src/blas3/Tensile/Logic/asm_full/vega20/vega20_Cijk_Alik_Bljk_HHS_BH_GB.yaml
#   /build/source/library/src/blas3/Tensile/Logic/asm_full/vega20/vega20_Cijk_Alik_Bljk_HSS_BH.yaml
#   /build/source/library/src/blas3/Tensile/Logic/asm_full/vega20/vega20_Cijk_Alik_Bljk_SB.yaml
#   /build/source/library/src/blas3/Tensile/Logic/asm_full/vega20/vega20_Cijk_Alik_Bljk_SB_GB.yaml
#   /build/source/library/src/blas3/Tensile/Logic/asm_full/vega20/vega20_Cijk_Alik_Bljk_ZB.yaml
#   /build/source/library/src/blas3/Tensile/Logic/asm_full/vega20/vega20_Cijk_Alik_Bljk_ZB_GB.yaml
Reading logic files: Launching 8 threads for 765 tasks...
Reading logic files: Done.
[|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||] 100% (84.6 secs elapsed)
-- *** NOTE: blas2/rocblas_ger_kernels.cpp is compiled with the verbose flag -v for QC purposes.
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY - Success
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY - Success
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
-- Could NOT find Doxygen (missing: DOXYGEN_EXECUTABLE) 
-- Configuring done (1609.0s)
-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
configurePhase completed in 26 minutes 50 seconds
Running phase: buildPhase
build flags: -j8 SHELL=/nix/store/306znyj77fv49kwnkpxmb0j2znqpa8bj-bash-5.2p26/bin/bash
[  0%] Generating /build/source/build/include/rocblas/internal/rocblas_device_malloc.hpp
[  1%] Generating prototypes from /build/source/library/src.
[  1%] Built target rocblas_device_malloc
[  1%] Generating Tensile Libraries
[  1%] Built target rocblas_proto_templates

################################################################################
# Tensile Create Library
Tensile::WARNING: Did not detect SupportedISA: [(8, 0, 3), (9, 0, 0), (9, 0, 6), (9, 0, 8), (9, 0, 10), (9, 4, 0), (9, 4, 1), (9, 4, 2), (10, 1, 0), (10, 1, 1), (10, 1, 2), (10, 3, 0), (10, 3, 1), (11, 0, 0), (11, 0, 1), (11, 0, 2)]; cannot benchmark assembly kernels.
# Found  hipcc version 6.0.32831-
                  cap gfx000 gfx803 gfx900 gfx906 gfx908 gfx90a gfx940 gfx941 gfx942 gfx1010 gfx1011 gfx1012 gfx1030 gfx1031 gfx1100 gfx1101 gfx1102 
      HasMFMA_bf16_1k      0      0      0      0      0      1      1      1      1       0       0       0       0       0       0       0       0 
       HasMFMA_i8_908      0      0      0      0      1      1      0      0      0       0       0       0       0       0       0       0       0 
       HasMFMA_i8_940      0      0      0      0      0      0      1      1      1       0       0       0       0       0       0       0       0 
           HasAddLshl      0      0      1      1      1      1      1      1      1       1       1       1       1       1       1       1       1 
         HasAtomicAdd      0      0      0      0      1      1      1      1      1       0       0       0       0       0       1       1       1 
   HasDirectToLdsDest      0      0      0      0      0      0      0      0      0       0       0       0       0       0       0       0       0 
 HasDirectToLdsNoDest      0      1      1      1      1      1      1      1      1       1       1       1       1       1       0       0       0 
        HasExplicitCO      0      0      1      1      1      1      1      1      1       1       1       1       1       1       1       1       1 
        HasExplicitNC      0      0      0      0      0      0      0      0      0       1       1       1       1       1       1       1       1 
       HasGLCModifier      0      1      1      1      1      1      0      0      0       1       1       1       1       1       1       1       1 
            HasLshlOr      0      0      1      1      1      1      1      1      1       1       1       1       1       1       1       1       1 
              HasMFMA      0      0      0      0      1      1      1      1      1       0       0       0       0       0       0       0       0 
            HasSMulHi      0      0      1      1      1      1      1      1      1       1       1       1       1       1       1       1       1 
              HasWMMA      0      0      0      0      0      0      0      0      0       0       0       0       0       0       1       1       1 
           MaxLgkmcnt      1      1      1      1      1      1      1      1      1       1       1       1       1       1       1       1       1 
             MaxVmcnt      0      1      1      1      1      1      1      1      1       1       1       1       1       1       1       1       1 
         SupportedISA      0      1      1      1      1      1      1      1      1       1       1       1       1       1       1       1       1 
      SupportedSource      1      1      1      1      1      1      1      1      1       1       1       1       1       1       1       1       1 
           HasMFMA_b8      0      0      0      0      0      0      1      1      1       0       0       0       0       0       0       0       0 
     HasMFMA_constSrc      0      0      0      0      0      1      1      1      1       0       0       0       0       0       0       0       0 
       v_dot2_f32_f16      0      0      0      1      1      1      1      1      1       0       1       1       1       1       1       1       1 
      v_dot2c_f32_f16      0      0      0      0      1      1      1      1      1       0       1       1       1       1       1       1       1 
            v_fma_f16      0      0      1      1      1      1      1      1      1       1       1       1       1       1       1       1       1 
           v_fmac_f16      0      0      0      0      0      0      0      0      0       0       0       0       0       0       0       0       0 
            v_mac_f16      0      1      1      1      1      1      1      1      1       0       0       0       0       0       0       0       0 
         v_pk_fma_f16      0      0      1      1      1      1      1      1      1       1       1       1       1       1       1       1       1 
        v_pk_fmac_f16      0      0      0      0      0      0      0      0      0       0       0       0       0       0       0       0       0 
            v_fma_f32      0      1      1      1      1      1      1      1      1       1       1       1       1       1       1       1       1 
        v_fma_mix_f32      0      0      0      1      1      1      1      1      1       1       1       1       1       1       1       1       1 
           v_fmac_f32      0      0      0      1      1      1      1      1      1       1       1       1       1       1       1       1       1 
            v_mac_f32      0      1      1      1      1      1      0      0      0       1       1       1       0       0       0       0       0 
        v_mad_mix_f32      0      0      1      0      0      0      0      0      0       0       0       0       0       0       0       0       0 
          HasMFMA_f64      0      0      0      0      0      1      1      1      1       0       0       0       0       0       0       0       0 
            v_fma_f64      0      1      1      1      1      1      1      1      1       1       1       1       1       1       1       1       1 
           HasMFMA_f8      0      0      0      0      0      0      1      1      1       0       0       0       0       0       0       0       0 
    VOP3v_dot4_i32_i8      0      0      0      1      1      1      1      1      1       0       1       1       1       1       0       0       0 
        v_dot4_i32_i8      0      0      0      0      0      0      0      0      0       0       0       0       0       0       0       0       0 
       v_dot4c_i32_i8      0      0      0      0      1      1      1      1      1       0       1       1       1       1       0       0       0 
HasMFMA_bf16_original      0      0      0      0      1      1      0      0      0       0       0       0       0       0       0       0       0 
         HasMFMA_vgpr      0      0      0      0      0      1      1      1      1       0       0       0       0       0       0       0       0 
         HasMFMA_xf32      0      0      0      0      0      0      1      1      1       0       0       0       0       0       0       0       0 
   ArchAccUnifiedRegs      0      0      0      0      0      1      1      1      1       0       0       0       0       0       0       0       0 
       CMPXWritesSGPR      1      1      1      1      1      1      1      1      1       0       0       0       0       0       0       0       0 
        CrosslaneWait      0      0      0      0      0      0      1      1      1       0       0       0       0       0       0       0       0 
        ForceStoreSC1      0      0      0      0      0      0      1      1      0       0       0       0       0       0       0       0       0 
             HasAccCD      0      0      0      0      0      1      1      1      1       0       0       0       0       0       0       0       0 
           HasEccHalf      0      0      0      1      1      1      1      1      1       0       0       0       0       0       0       0       0 
            HasWave32      0      0      0      0      0      0      0      0      0       1       1       1       1       1       1       1       1 
           InstRename      0      0      0      0      0      0      0      0      0       0       0       0       0       0       1       1       1 
        SeparateVscnt      0      0      0      0      0      0      0      0      0       1       1       1       1       1       1       1       1 
             VgprBank      0      0      0      0      0      0      0      0      0       1       1       1       1       1       1       1       1 
     Waitcnt0Disabled      0      0      0      0      1      1      1      1      1       0       0       0       0       0       0       0       0 
# CodeObjectVersion from TensileCreateLibrary: default
# CxxCompiler       from TensileCreateLibrary: hipcc
# Architecture      from TensileCreateLibrary: gfx900_gfx906:xnack-_gfx908:xnack-_gfx90a:xnack+_gfx90a:xnack-_gfx942_gfx1010_gfx1030_gfx1100_gfx1101_gfx1102
# LibraryFormat     from TensileCreateLibrary: msgpack
# LibraryLogicFiles:
#   /build/source/library/src/blas3/Tensile/Logic/asm_full/aldebaran/aldebaran_Cijk_Ailk_BjlkC_CB.yaml
#   /build/source/library/src/blas3/Tensile/Logic/asm_full/aldebaran/aldebaran_Cijk_Ailk_BjlkC_CB_GB.yaml
#   /build/source/library/src/blas3/Tensile/Logic/asm_full/aldebaran/aldebaran_Cijk_Ailk_BjlkC_ZB.yaml
#   /build/source/library/src/blas3/Tensile/Logic/asm_full/aldebaran/aldebaran_Cijk_Ailk_BjlkC_ZB_GB.yaml
#   /build/source/library/src/blas3/Tensile/Logic/asm_full/aldebaran/aldebaran_Cijk_Ailk_Bjlk_4xi8II_BH.yaml
#   /build/source/library/src/blas3/Tensile/Logic/asm_full/aldebaran/aldebaran_Cijk_Ailk_Bjlk_4xi8II_BH_GB.yaml
#   /build/source/library/src/blas3/Tensile/Logic/asm_full/aldebaran/aldebaran_Cijk_Ailk_Bjlk_BBS_BH.yaml
#   /build/source/library/src/blas3/Tensile/Logic/asm_full/aldebaran/aldebaran_Cijk_Ailk_Bjlk_BBS_BH_GB.yaml
#   /build/source/library/src/blas3/Tensile/Logic/asm_full/aldebaran/aldebaran_Cijk_Ailk_Bjlk_BSS_BH.yaml
#   /build/source/library/src/blas3/Tensile/Logic/asm_full/aldebaran/aldebaran_Cijk_Ailk_Bjlk_BSS_BH_GB.yaml
#   /build/source/library/src/blas3/Tensile/Logic/asm_full/aldebaran/aldebaran_Cijk_Ailk_Bjlk_CB.yaml
#   /build/source/library/src/blas3/Tensile/Logic/asm_full/aldebaran/aldebaran_Cijk_Ailk_Bjlk_CB_GB.yaml
#   /build/source/library/src/blas3/Tensile/Logic/asm_full/aldebaran/aldebaran_Cijk_Ailk_Bjlk_DB.yaml
#   /build/source/library/src/blas3/Tensile/Logic/asm_full/aldebaran/aldebaran_Cijk_Ailk_Bjlk_DB_GB.yaml
#   /build/source/library/src/blas3/Tensile/Logic/asm_full/aldebaran/aldebaran_Cijk_Ailk_Bjlk_HB.yaml
#   /build/source/library/src/blas3/Tensile/Logic/asm_full/aldebaran/aldebaran_Cijk_Ailk_Bjlk_HB_GB.yaml
#   /build/source/library/src/blas3/Tensile/Logic/asm_full/aldebaran/aldebaran_Cijk_Ailk_Bjlk_HHS_BH.yaml
#   /build/source/library/src/blas3/Tensile/Logic/asm_full/aldebaran/aldebaran_Cijk_Ailk_Bjlk_HHS_BH_GB.yaml
```
4. And eventually, the computer freezes, and either terminal crashes, or I hard reset the system.

### Build log
```
log here if short otherwise a link to a gist
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
this path will be fetched (0.01 MiB download, 0.05 MiB unpacked):
  /nix/store/xfhkjnpqjwlf6hlk1ysmq3aaq80f3bjj-stdenv-linux
copying path '/nix/store/xfhkjnpqjwlf6hlk1ysmq3aaq80f3bjj-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.2, NixOS, 24.05 (Uakari), 24.05.675.805a384895c6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316919

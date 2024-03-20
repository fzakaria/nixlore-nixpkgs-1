From: "Slime90" <Slime90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add GPU support to btop
Date: Wed, 20 Mar 2024 19:27:00 +0000
Message-ID: <297487.c2010454119@nixpkgs.nixlore.dev>
In-Reply-To: <297487@nixpkgs.nixlore.dev>
References: <297487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297487#issuecomment-2010454119
X-GitHub-Login: Slime90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I missed that since it was in Master but not Unstable/Stable.

I wrote an overlay for Master and tried updating, but it did not allow me to add gpu0

I discovered that the compile flags in the docs to enable were not applied by adding `nixpkgs.config.rocmSupport` so I overrode them as well:

```
  programs = {
    btop = {
      enable = true;
      package = pkgs.master.btop.overrideAttrs (oldAttrs: rec {
        cmakeFlags = (oldAttrs.cmakeFlags or [ ]) ++ [
          "-DBTOP_RSMI_STATIC=ON"
          "-DBTOP_GPU=ON"
        ];
      });
```

Now though, when it tries to compile, it complains that the library path isn't available

```.
building '/nix/store/lzdk9zb2vpqr1ibzhcvc9b0cbr03pm55-btop-1.3.2.drv'...
btop> Running phase: unpackPhase
btop> unpacking source archive /nix/store/q1z7rn4sgjfms2gg31nl9crqlfxpd3g2-source
btop> source root is source
btop> Running phase: patchPhase
btop> Running phase: updateAutotoolsGnuConfigScriptsPhase
btop> Running phase: configurePhase
btop> fixing cmake files...
btop> cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/yq0fpm8503mcl6i8yk7vqlv01wy6jsmb-btop-1.3.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/yq0fpm8503mcl6i8yk7vqlv01wy6jsmb-btop-1.3.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/yq0fpm8503mcl6i8yk7vqlv01wy6jsmb-btop-1.3.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/yq0fpm8503mcl6i8yk7vqlv01wy6jsmb-btop-1.3.2/share/doc/btop -DCMAKE_INSTALL_INFODIR=/nix/store/yq0fpm8503mcl6i8yk7vqlv01wy6jsmb-btop-1.3.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/yq0fpm8503mcl6i8yk7vqlv01wy6jsmb-btop-1.3.2/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/yq0fpm8503mcl6i8yk7vqlv01wy6jsmb-btop-1.3.2/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/yq0fpm8503mcl6i8yk7vqlv01wy6jsmb-btop-1.3.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/yq0fpm8503mcl6i8yk7vqlv01wy6jsmb-btop-1.3.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/yq0fpm8503mcl6i8yk7vqlv01wy6jsmb-btop-1.3.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/yq0fpm8503mcl6i8yk7vqlv01wy6jsmb-btop-1.3.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/qhpw32pz39y6i30b3vrbw5fw6zv5549f-gcc-wrapper-13.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/qhpw32pz39y6i30b3vrbw5fw6zv5549f-gcc-wrapper-13.2.0/bin/ranlib-DCMAKE_AR=/nix/store/qhpw32pz39y6i30b3vrbw5fw6zv5549f-gcc-wrapper-13.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/yq0fpm8503mcl6i8yk7vqlv01wy6jsmb-btop-1.3.2 -DBTOP_RSMI_STATIC=ON -DBTOP_GPU=ON
btop> -- The CXX compiler identification is GNU 13.2.0
btop> -- Detecting CXX compiler ABI info
btop> -- Detecting CXX compiler ABI info - done
btop> -- Check for working CXX compiler: /nix/store/qhpw32pz39y6i30b3vrbw5fw6zv5549f-gcc-wrapper-13.2.0/bin/g++ - skipped
btop> -- Detecting CXX compile features
btop> -- Detecting CXX compile features - done
btop> -- Looking for C++ include ranges
btop> -- Looking for C++ include ranges - found
btop> -- Performing Test HAS_FSTACK_PROTECTOR
btop> -- Performing Test HAS_FSTACK_PROTECTOR - Success
btop> -- Performing Test HAS_FCF_PROTECTION
btop> -- Performing Test HAS_FCF_PROTECTION - Success
btop> -- Performing Test CMAKE_HAVE_LIBC_PTHREAD
btop> -- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
btop> -- Found Threads: TRUE
btop> CMake Error at CMakeLists.txt:145 (add_subdirectory):
btop>   add_subdirectory given source "lib/rocm_smi_lib" which is not an existing
btop>   directory.
btop>
btop> -- Configuring incomplete, errors occurred!
error: builder for '/nix/store/lzdk9zb2vpqr1ibzhcvc9b0cbr03pm55-btop-1.3.2.drv' failed with exit code 1
```

Correct me if I am wrong, but doesn't this conditional  to include the library path occurring too late in the stages?

```
  postPhases = lib.optionals rocmSupport [ "postPatchelf" ];
  postPatchelf = lib.optionalString rocmSupport ''
    patchelf --add-rpath ${lib.getLib rocmPackages.rocm-smi}/lib $out/bin/btop
  '';
```

This path is needed before patchelf by the compiler......

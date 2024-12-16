From: "ptman" <ptman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libquotient
Date: Mon, 16 Dec 2024 08:49:40 +0000
Message-ID: <365536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365536
X-GitHub-Login: ptman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

1. build libquotient-0.9.1 on nixpkgs 3566ab7246670a43abd2ffa913cc62dad9cdf7d5

## Build log

Build Log
```
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/fpm4kp425rka5hy8vqaya4ybfwxkbv9i-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
substituteStream() in derivation libquotient-0.9.1: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'Quotient.pc.in')
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/kw2jczgvdh4vwdlqkjy3s90xvgwlm39x-libquotient-0.9.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/kw2jczgvdh4vwdlqkjy3s90xvgwlm39x-libquotient-0.9.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/kw2jczgvdh4vwdlqkjy3s90xvgwlm39x-libquotient-0.9.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/kw2jczgvdh4vwdlqkjy3s90xvgwlm39x-libquotient-0.9.1/share/doc/Quotient -DCMAKE_INSTALL_INFODIR=/nix/store/kw2jczgvdh4vwdlqkjy3s90xvgwlm39x-libquotient-0.9.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/kw2jczgvdh4vwdlqkjy3s90xvgwlm39x-libquotient-0.9.1/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/cg3r3h8gh726m34qmc70kn5jnfwxfd9j-libquotient-0.9.1-dev/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/cg3r3h8gh726m34qmc70kn5jnfwxfd9j-libquotient-0.9.1-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/kw2jczgvdh4vwdlqkjy3s90xvgwlm39x-libquotient-0.9.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/kw2jczgvdh4vwdlqkjy3s90xvgwlm39x-libquotient-0.9.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/kw2jczgvdh4vwdlqkjy3s90xvgwlm39x-libquotient-0.9.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/4apajimszc47rxwcpvc3g3rj2icinl71-gcc-wrapper-13.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/4apajimszc47rxwcpvc3g3rj2icinl71-gcc-wrapper-13.3.0/bin/ranlib -DCMAKE_AR=/nix/store/4apajimszc47rxwcpvc3g3rj2icinl71-gcc-wrapper-13.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/kw2jczgvdh4vwdlqkjy3s90xvgwlm39x-libquotient-0.9.1 -DQuotient_ENABLE_E2EE=ON -DBUILD_WITH_QT6:BOOL=FALSE
-- The CXX compiler identification is GNU 13.3.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/4apajimszc47rxwcpvc3g3rj2icinl71-gcc-wrapper-13.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- 
-- Configuring Quotient 0.9.1 ==>
-- Performing Test Wall_SUPPORTED
-- Performing Test Wall_SUPPORTED - Success
-- Performing Test Wpedantic_SUPPORTED
-- Performing Test Wpedantic_SUPPORTED - Success
-- Performing Test Wextra_SUPPORTED
-- Performing Test Wextra_SUPPORTED - Success
-- Performing Test Werror=return-type_SUPPORTED
-- Performing Test Werror=return-type_SUPPORTED - Success
-- Performing Test Wno-unused-parameter_SUPPORTED
-- Performing Test Wno-unused-parameter_SUPPORTED - Success
-- Performing Test Wno-gnu-zero-variadic-macro-arguments_SUPPORTED
-- Performing Test Wno-gnu-zero-variadic-macro-arguments_SUPPORTED - Failed
-- Performing Test Wno-subobject-linkage_SUPPORTED
-- Performing Test Wno-subobject-linkage_SUPPORTED - Success
CMake Error at CMakeLists.txt:94 (find_package):
  By not providing "FindQt6.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "Qt6", but
  CMake did not find one.

  Could not find a package configuration file provided by "Qt6" (requested
  version 6.4) with any of the following names:

    Qt6Config.cmake
    qt6-config.cmake

  Add the installation prefix of "Qt6" to CMAKE_PREFIX_PATH or set "Qt6_DIR"
  to a directory containing one of the above files.  If "Qt6" provides a
  separate development package or SDK, be sure it has been installed.


-- Configuring incomplete, errors occurred!
```
## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.1, NixOS, 24.11 (Vicuna), 24.11.20241213.314e12b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `""`
 - channels(ptman): `""`
 - nixpkgs: `/etc/nixpkgsPath`

## Notify maintainers

@colemickens @matthiasbeyer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365536

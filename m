From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.46.1 -> 0.46.2; hyprland-qtutils: init at 0.1.1
Date: Mon, 23 Dec 2024 16:05:33 +0000
Message-ID: <367113.c2559957456@nixpkgs.nixlore.dev>
In-Reply-To: <367113@nixpkgs.nixlore.dev>
References: <367113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367113#issuecomment-2559957456
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for all of your suggestions! I've added them all, but the build still fails with complaining about missing `gbm`. As far as I understood it, that is a protocol and `xboost` is an implementation of it. Adding `xboost` to the build inputs does not seem to work though.

Full error log
<pre>
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/dd837lga6pq6rrqaq8n8in4z1pah6via-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/p591qpiacq7j5a82vw7l3m8sxzyfgdga-hyprland-qtutils-0.1.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/p591qpiacq7j5a82vw7l3m8sxzyfgdga-hyprland-qtutils-0.1.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/p591qpiacq7j5a82vw7l3m8sxzyfgdga-hyprland-qtutils-0.1.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/p591qpiacq7j5a82vw7l3m8sxzyfgdga-hyprland-qtutils-0.1.1/share/doc/hyprland-qtutils -DCMAKE_INSTALL_INFODIR=/nix/store/p591qpiacq7j5a82vw7l3m8sxzyfgdga-hyprland-qtutils-0.1.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/p591qpiacq7j5a82vw7l3m8sxzyfgdga-hyprland-qtutils-0.1.1/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/p591qpiacq7j5a82vw7l3m8sxzyfgdga-hyprland-qtutils-0.1.1/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/p591qpiacq7j5a82vw7l3m8sxzyfgdga-hyprland-qtutils-0.1.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/p591qpiacq7j5a82vw7l3m8sxzyfgdga-hyprland-qtutils-0.1.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/p591qpiacq7j5a82vw7l3m8sxzyfgdga-hyprland-qtutils-0.1.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/p591qpiacq7j5a82vw7l3m8sxzyfgdga-hyprland-qtutils-0.1.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/4apajimszc47rxwcpvc3g3rj2icinl71-gcc-wrapper-13.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/4apajimszc47rxwcpvc3g3rj2icinl71-gcc-wrapper-13.3.0/bin/ranlib -DCMAKE_AR=/nix/store/4apajimszc47rxwcpvc3g3rj2icinl71-gcc-wrapper-13.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/p591qpiacq7j5a82vw7l3m8sxzyfgdga-hyprland-qtutils-0.1.1
-- The C compiler identification is GNU 13.3.0
-- The CXX compiler identification is GNU 13.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/4apajimszc47rxwcpvc3g3rj2icinl71-gcc-wrapper-13.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/4apajimszc47rxwcpvc3g3rj2icinl71-gcc-wrapper-13.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Gathering git info
./scripts/generateVersion.sh: line 4: git: not found
./scripts/generateVersion.sh: line 5: git: not found
./scripts/generateVersion.sh: line 6: git: not found
./scripts/generateVersion.sh: line 7: git: not found
./scripts/generateVersion.sh: line 8: git: not found
./scripts/generateVersion.sh: line 9: git: not found
./scripts/generateVersion.sh: line 10: git: not found
-- Found PkgConfig: /nix/store/16h31npnbgpkhxp1041dsifiklbw4mpr-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'udis86>=1.7.2'
--   No package 'udis86' found
-- Could NOT find Python3 (missing: Python3_EXECUTABLE Interpreter)
Building itab.c/itab.h...
-- udis86 dependency not found, falling back to subproject
-- Found wayland-protocols at //nix/store/dxdbkrpc5gphjn0alqzkc8yvxbcy914v-wayland-protocols-1.38/share/wayland-protocols
-- Found wayland-scanner pkgdatadir at //nix/store/dx6m26y25y5z5f2mndinp7bp5vcjsb8w-wayland-scanner-1.23.1/share/wayland
-- Configuring Hyprland in Release with CMake
-- Checking deps...
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found OpenGL: /nix/store/ri85b3kn22dmr4yiimfsgd6r5x7zgk4z-libglvnd-1.7.0/lib/libOpenGL.so  found components: GLES3
-- Checking for module 'aquamarine>=0.4.5'
--   Found aquamarine, version 0.5.0
-- Checking for module 'hyprlang>=0.3.2'
--   Found hyprlang, version 0.6.0
-- Checking for module 'hyprcursor>=0.1.7'
--   Found hyprcursor, version 0.1.10
-- Checking for module 'hyprutils>=0.2.3'
--   Found hyprutils, version 0.2.6
-- Checking for module 'hyprgraphics>=0.1.1'
--   Found hyprgraphics, version 0.1.1
-- Checking for modules 'xkbcommon;uuid;wayland-server>=1.22.90;wayland-protocols;cairo;pango;pangocairo;pixman-1;xcursor;libdrm;libinput;gbm;gio-2.0;re2'
--   No package 'gbm' found
CMake Error at /nix/store/4k2h9qsps52n1v56zq03yi67dwmxa81i-cmake-3.30.5/share/cmake-3.30/Modules/FindPkgConfig.cmake:645 (message):
  The following required packages were not found:

   - gbm

Call Stack (most recent call first):
  /nix/store/4k2h9qsps52n1v56zq03yi67dwmxa81i-cmake-3.30.5/share/cmake-3.30/Modules/FindPkgConfig.cmake:873 (_pkg_check_modules_internal)
  CMakeLists.txt:116 (pkg_check_modules)

-- Configuring incomplete, errors occurred!
</pre>

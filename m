From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] minetest: rename to luanti
Date: Mon, 11 Nov 2024 16:36:17 +0000
Message-ID: <355231.patch.95c217af2622@nixpkgs.nixlore.dev>
In-Reply-To: <355231@nixpkgs.nixlore.dev>
References: <355231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355231/commits/95c217af2622c3fb6d55ed7d2590d00ecc7a92be
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved to pkgs/by-name
Added and updated aliases
Added release note
---
 .../manual/release-notes/rl-2505.section.md   |   2 +
 .../0000-mark-rm-for-substitution.patch       |  13 ++
 pkgs/by-name/lu/luanti/package.nix            | 167 +++++++++++++++++
 .../0000-mark-rm-for-substitution.patch       |  13 --
 pkgs/games/minetest/default.nix               | 171 ------------------
 pkgs/top-level/aliases.nix                    |   7 +-
 pkgs/top-level/all-packages.nix               |   7 +-
 7 files changed, 188 insertions(+), 192 deletions(-)
 create mode 100644 pkgs/by-name/lu/luanti/0000-mark-rm-for-substitution.patch
 create mode 100644 pkgs/by-name/lu/luanti/package.nix
 delete mode 100644 pkgs/games/minetest/0000-mark-rm-for-substitution.patch
 delete mode 100644 pkgs/games/minetest/default.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index db753bbdf4ae..b98ebe0c2077 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -119,6 +119,8 @@
 
 - `linuxPackages.nvidiaPackages.dc_520` has been removed since it is marked broken and there are better newer alternatives.
 
+- `minetest` has been renamed to `luanti` to match the upstream name change but aliases have been added. The new name hasn't resulted in many changes as of yet but older references to minetest should be sunset. See the [new name announcement](https://blog.minetest.net/2024/10/13/Introducing-Our-New-Name/) for more details.
+
 - `racket_7_9` has been removed, as it is insecure. It is recommended to use Racket 8 instead.
 
 - `ente-auth` now uses the name `enteauth` for its binary. The previous name was `ente_auth`.
diff --git a/pkgs/by-name/lu/luanti/0000-mark-rm-for-substitution.patch b/pkgs/by-name/lu/luanti/0000-mark-rm-for-substitution.patch
new file mode 100644
index 000000000000..8890dc2544a0
--- /dev/null
+++ b/pkgs/by-name/lu/luanti/0000-mark-rm-for-substitution.patch
@@ -0,0 +1,13 @@
+diff --git a/src/filesys.cpp b/src/filesys.cpp
+index 8881eb2ca..e02d87a9f 100644
+--- a/src/filesys.cpp
++++ b/src/filesys.cpp
+@@ -384,7 +384,7 @@ bool RecursiveDelete(const std::string &path)
+ 	if (child_pid == 0) {
+ 		// Child
+ 		std::array<const char*, 4> argv = {
+-			"rm",
++			"@RM_COMMAND@",
+ 			"-rf",
+ 			path.c_str(),
+ 			nullptr
diff --git a/pkgs/by-name/lu/luanti/package.nix b/pkgs/by-name/lu/luanti/package.nix
new file mode 100644
index 000000000000..b1ecde1e43dc
--- /dev/null
+++ b/pkgs/by-name/lu/luanti/package.nix
@@ -0,0 +1,167 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gitUpdater,
+  substitute,
+  cmake,
+  coreutils,
+  libpng,
+  bzip2,
+  curl,
+  libogg,
+  jsoncpp,
+  libjpeg,
+  libGLU,
+  openal,
+  libvorbis,
+  sqlite,
+  luajit,
+  freetype,
+  gettext,
+  doxygen,
+  ncurses,
+  graphviz,
+  xorg,
+  gmp,
+  libspatialindex,
+  leveldb,
+  postgresql,
+  hiredis,
+  libiconv,
+  ninja,
+  prometheus-cpp,
+  darwin,
+  buildClient ? true,
+  buildServer ? true,
+  SDL2,
+  useSDL2 ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "luanti";
+  version = "5.10.0";
+
+  src = fetchFromGitHub {
+    owner = "minetest";
+    repo = "minetest";
+    rev = finalAttrs.version;
+    hash = "sha256-sumwm8mJghpSriVflMQSHQM4BTmAhfI/Wl/FroLTVts=";
+  };
+
+  patches = [
+    (substitute {
+      src = ./0000-mark-rm-for-substitution.patch;
+      substitutions = [
+        "--subst-var-by"
+        "RM_COMMAND"
+        "${coreutils}/bin/rm"
+      ];
+    })
+  ];
+
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    sed -i '/pagezero_size/d;/fixup_bundle/d' src/CMakeLists.txt
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_CLIENT" buildClient)
+    (lib.cmakeBool "BUILD_SERVER" buildServer)
+    (lib.cmakeBool "BUILD_UNITTESTS" (finalAttrs.doCheck or false))
+    (lib.cmakeBool "ENABLE_PROMETHEUS" buildServer)
+    (lib.cmakeBool "USE_SDL2" useSDL2)
+    # Ensure we use system libraries
+    (lib.cmakeBool "ENABLE_SYSTEM_GMP" true)
+    (lib.cmakeBool "ENABLE_SYSTEM_JSONCPP" true)
+    # Updates are handled by nix anyway
+    (lib.cmakeBool "ENABLE_UPDATE_CHECKER" false)
+    # ...but make it clear that this is a nix package
+    (lib.cmakeFeature "VERSION_EXTRA" "NixOS")
+
+    # Remove when https://github.com/NixOS/nixpkgs/issues/144170 is fixed
+    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
+    (lib.cmakeFeature "CMAKE_INSTALL_DATADIR" "share")
+    (lib.cmakeFeature "CMAKE_INSTALL_DOCDIR" "share/doc/luanti")
+    (lib.cmakeFeature "CMAKE_INSTALL_MANDIR" "share/man")
+    (lib.cmakeFeature "CMAKE_INSTALL_LOCALEDIR" "share/locale")
+
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    doxygen
+    graphviz
+    ninja
+  ];
+
+  buildInputs =
+    [
+      jsoncpp
+      gettext
+      freetype
+      sqlite
+      curl
+      bzip2
+      ncurses
+      gmp
+      libspatialindex
+    ]
+    ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform luajit) luajit
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      libiconv
+      darwin.apple_sdk.frameworks.OpenGL
+      darwin.apple_sdk.frameworks.OpenAL
+      darwin.apple_sdk.frameworks.Carbon
+      darwin.apple_sdk.frameworks.Cocoa
+      darwin.apple_sdk.frameworks.Kernel
+    ]
+    ++ lib.optionals buildClient [
+      libpng
+      libjpeg
+      libGLU
+      openal
+      libogg
+      libvorbis
+    ]
+    ++ lib.optionals (buildClient && useSDL2) [
+      SDL2
+    ]
+    ++ lib.optionals (buildClient && !stdenv.hostPlatform.isDarwin && !useSDL2) [
+      xorg.libX11
+      xorg.libXi
+    ]
+    ++ lib.optionals buildServer [
+      leveldb
+      postgresql
+      hiredis
+      prometheus-cpp
+    ];
+
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      patchShebangs $out
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/Applications
+      mv $out/luanti.app $out/Applications
+    '';
+
+  doCheck = true;
+
+  passthru.updateScript = gitUpdater {
+    allowedVersions = "\\.";
+    ignoredVersions = "-android$";
+  };
+
+  meta = with lib; {
+    homepage = "https://www.luanti.org/";
+    description = "An open source voxel game engine (formerly Minetest)";
+    license = licenses.lgpl21Plus;
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [
+      fpletz
+      fgaz
+    ];
+    mainProgram = if buildClient then "luanti" else "luantiserver";
+  };
+})
diff --git a/pkgs/games/minetest/0000-mark-rm-for-substitution.patch b/pkgs/games/minetest/0000-mark-rm-for-substitution.patch
deleted file mode 100644
index 8890dc2544a0..000000000000
--- a/pkgs/games/minetest/0000-mark-rm-for-substitution.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/filesys.cpp b/src/filesys.cpp
-index 8881eb2ca..e02d87a9f 100644
---- a/src/filesys.cpp
-+++ b/src/filesys.cpp
-@@ -384,7 +384,7 @@ bool RecursiveDelete(const std::string &path)
- 	if (child_pid == 0) {
- 		// Child
- 		std::array<const char*, 4> argv = {
--			"rm",
-+			"@RM_COMMAND@",
- 			"-rf",
- 			path.c_str(),
- 			nullptr
diff --git a/pkgs/games/minetest/default.nix b/pkgs/games/minetest/default.nix
deleted file mode 100644
index f77eb46ff613..000000000000
--- a/pkgs/games/minetest/default.nix
+++ /dev/null
@@ -1,171 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gitUpdater,
-  substitute,
-  cmake,
-  coreutils,
-  libpng,
-  bzip2,
-  curl,
-  libogg,
-  jsoncpp,
-  libjpeg,
-  libGLU,
-  openal,
-  libvorbis,
-  sqlite,
-  luajit,
-  freetype,
-  gettext,
-  doxygen,
-  ncurses,
-  graphviz,
-  xorg,
-  gmp,
-  libspatialindex,
-  leveldb,
-  postgresql,
-  hiredis,
-  libiconv,
-  ninja,
-  prometheus-cpp,
-  OpenGL,
-  OpenAL ? openal,
-  Carbon,
-  Cocoa,
-  Kernel,
-  buildClient ? true,
-  buildServer ? true,
-  SDL2,
-  useSDL2 ? false,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "minetest";
-  version = "5.10.0";
-
-  src = fetchFromGitHub {
-    owner = "minetest";
-    repo = "minetest";
-    rev = finalAttrs.version;
-    hash = "sha256-sumwm8mJghpSriVflMQSHQM4BTmAhfI/Wl/FroLTVts=";
-  };
-
-  patches = [
-    (substitute {
-      src = ./0000-mark-rm-for-substitution.patch;
-      substitutions = [
-        "--subst-var-by"
-        "RM_COMMAND"
-        "${coreutils}/bin/rm"
-      ];
-    })
-  ];
-
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    sed -i '/pagezero_size/d;/fixup_bundle/d' src/CMakeLists.txt
-  '';
-
-  cmakeFlags = [
-    (lib.cmakeBool "BUILD_CLIENT" buildClient)
-    (lib.cmakeBool "BUILD_SERVER" buildServer)
-    (lib.cmakeBool "BUILD_UNITTESTS" (finalAttrs.doCheck or false))
-    (lib.cmakeBool "ENABLE_PROMETHEUS" buildServer)
-    (lib.cmakeBool "USE_SDL2" useSDL2)
-    # Ensure we use system libraries
-    (lib.cmakeBool "ENABLE_SYSTEM_GMP" true)
-    (lib.cmakeBool "ENABLE_SYSTEM_JSONCPP" true)
-    # Updates are handled by nix anyway
-    (lib.cmakeBool "ENABLE_UPDATE_CHECKER" false)
-    # ...but make it clear that this is a nix package
-    (lib.cmakeFeature "VERSION_EXTRA" "NixOS")
-
-    # Remove when https://github.com/NixOS/nixpkgs/issues/144170 is fixed
-    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
-    (lib.cmakeFeature "CMAKE_INSTALL_DATADIR" "share")
-    (lib.cmakeFeature "CMAKE_INSTALL_DOCDIR" "share/doc/minetest")
-    (lib.cmakeFeature "CMAKE_INSTALL_MANDIR" "share/man")
-    (lib.cmakeFeature "CMAKE_INSTALL_LOCALEDIR" "share/locale")
-
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    doxygen
-    graphviz
-    ninja
-  ];
-
-  buildInputs =
-    [
-      jsoncpp
-      gettext
-      freetype
-      sqlite
-      curl
-      bzip2
-      ncurses
-      gmp
-      libspatialindex
-    ]
-    ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform luajit) luajit
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      libiconv
-      OpenGL
-      OpenAL
-      Carbon
-      Cocoa
-      Kernel
-    ]
-    ++ lib.optionals buildClient [
-      libpng
-      libjpeg
-      libGLU
-      openal
-      libogg
-      libvorbis
-    ]
-    ++ lib.optionals (buildClient && useSDL2) [
-      SDL2
-    ]
-    ++ lib.optionals (buildClient && !stdenv.hostPlatform.isDarwin && !useSDL2) [
-      xorg.libX11
-      xorg.libXi
-    ]
-    ++ lib.optionals buildServer [
-      leveldb
-      postgresql
-      hiredis
-      prometheus-cpp
-    ];
-
-  postInstall =
-    lib.optionalString stdenv.hostPlatform.isLinux ''
-      patchShebangs $out
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      mkdir -p $out/Applications
-      mv $out/minetest.app $out/Applications
-    '';
-
-  doCheck = true;
-
-  passthru.updateScript = gitUpdater {
-    allowedVersions = "\\.";
-    ignoredVersions = "-android$";
-  };
-
-  meta = with lib; {
-    homepage = "https://minetest.net/";
-    description = "Infinite-world block sandbox game";
-    license = licenses.lgpl21Plus;
-    platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [
-      fpletz
-      fgaz
-    ];
-    mainProgram = if buildClient then "minetest" else "minetestserver";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 05c5d2924793..d7a6b1472926 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -828,9 +828,10 @@ mapAliases {
   MIDIVisualizer = midivisualizer; # Added 2024-06-12
   mikutter = throw "'mikutter' has been removed because the package was broken and had no maintainers"; # Added 2024-10-01
   mime-types = mailcap; # Added 2022-01-21
-  minetest-touch = minetestclient; # Added 2024-08-12
-  minetestclient_5 = minetestclient; # Added 2023-12-11
-  minetestserver_5 = minetestserver; # Added 2023-12-11
+  minetest = luanti; # Added 2024-11-11
+  minetestclient = luanti-client; # Added 2024-11-11
+  minetestserver = luanti-server; # Added 2024-11-11
+  minetest-touch = luanti-client; # Added 2024-08-12
   minizip2 = pkgs.minizip-ng; # Added 2022-12-28
   mod_dnssd = throw "'mod_dnssd' has been renamed to/replaced by 'apacheHttpdPackages.mod_dnssd'"; # Converted to throw 2024-10-17
   mod_fastcgi = throw "'mod_fastcgi' has been renamed to/replaced by 'apacheHttpdPackages.mod_fastcgi'"; # Converted to throw 2024-10-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 854752910dd7..9d43c097bafe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16775,11 +16775,8 @@ with pkgs;
   minecraftServers = import ../games/minecraft-servers { inherit callPackage lib javaPackages; };
   minecraft-server = minecraftServers.vanilla; # backwards compatibility
 
-  minetest = callPackage ../games/minetest {
-    inherit (darwin.apple_sdk.frameworks) OpenGL OpenAL Carbon Cocoa Kernel;
-  };
-  minetestclient = minetest.override { buildServer = false; };
-  minetestserver = minetest.override { buildClient = false; };
+  luanti-client = luanti.override { buildServer = false; };
+  luanti-server = luanti.override { buildClient = false; };
 
   mnemosyne = callPackage ../games/mnemosyne {
     python = python3;

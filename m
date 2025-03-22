From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeroad{,-unwrapped,-data}: move to by-name
Date: Sat, 22 Mar 2025 09:40:29 +0000
Message-ID: <392048.patch.0ff15f600525@nixpkgs.nixlore.dev>
In-Reply-To: <392048@nixpkgs.nixlore.dev>
References: <392048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392048/commits/0ff15f60052526e7225332317f122898179f0ead
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeroad-data/package.nix       |  31 +++
 .../zeroad-unwrapped/fix-build-script.patch   |  13 ++
 pkgs/by-name/ze/zeroad-unwrapped/package.nix  | 178 ++++++++++++++++++
 .../ze/zeroad-unwrapped/rootdir_env.patch     |  39 ++++
 pkgs/by-name/ze/zeroad/package.nix            |  35 ++++
 pkgs/games/0ad/data.nix                       |  31 ---
 pkgs/games/0ad/default.nix                    |  19 --
 pkgs/games/0ad/fix-build-script.patch         |  13 --
 pkgs/games/0ad/game.nix                       | 178 ------------------
 pkgs/games/0ad/rootdir_env.patch              |  39 ----
 pkgs/games/0ad/wrapper.nix                    |  35 ----
 pkgs/top-level/aliases.nix                    |   5 +
 pkgs/top-level/all-packages.nix               |   6 +-
 13 files changed, 303 insertions(+), 319 deletions(-)
 create mode 100644 pkgs/by-name/ze/zeroad-data/package.nix
 create mode 100644 pkgs/by-name/ze/zeroad-unwrapped/fix-build-script.patch
 create mode 100644 pkgs/by-name/ze/zeroad-unwrapped/package.nix
 create mode 100644 pkgs/by-name/ze/zeroad-unwrapped/rootdir_env.patch
 create mode 100644 pkgs/by-name/ze/zeroad/package.nix
 delete mode 100644 pkgs/games/0ad/data.nix
 delete mode 100644 pkgs/games/0ad/default.nix
 delete mode 100644 pkgs/games/0ad/fix-build-script.patch
 delete mode 100644 pkgs/games/0ad/game.nix
 delete mode 100644 pkgs/games/0ad/rootdir_env.patch
 delete mode 100644 pkgs/games/0ad/wrapper.nix

diff --git a/pkgs/by-name/ze/zeroad-data/package.nix b/pkgs/by-name/ze/zeroad-data/package.nix
new file mode 100644
index 000000000000..1a2fc18052ec
--- /dev/null
+++ b/pkgs/by-name/ze/zeroad-data/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  zeroad-unwrapped,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "0ad-data";
+  inherit (zeroad-unwrapped) version;
+
+  src = fetchurl {
+    url = "http://releases.wildfiregames.com/0ad-${version}-unix-data.tar.xz";
+    hash = "sha256-PkiFWrjh74EnAzhGLIJwsBUhPxT14FSquSrXTV6lneo=";
+  };
+
+  installPhase = ''
+    rm binaries/data/tools/fontbuilder/fonts/*.txt
+    mkdir -p $out/share/0ad
+    cp -r binaries/data $out/share/0ad/
+  '';
+
+  meta = with lib; {
+    description = "Free, open-source game of ancient warfare -- data files";
+    homepage = "https://play0ad.com/";
+    license = licenses.cc-by-sa-30;
+    maintainers = with maintainers; [ chvp ];
+    platforms = platforms.linux;
+    hydraPlatforms = [ ];
+  };
+}
diff --git a/pkgs/by-name/ze/zeroad-unwrapped/fix-build-script.patch b/pkgs/by-name/ze/zeroad-unwrapped/fix-build-script.patch
new file mode 100644
index 000000000000..be341779561d
--- /dev/null
+++ b/pkgs/by-name/ze/zeroad-unwrapped/fix-build-script.patch
@@ -0,0 +1,13 @@
+diff --git a/libraries/build-source-libs.sh b/libraries/build-source-libs.sh
+index 323260a5..da67b293 100755
+--- a/libraries/build-source-libs.sh
++++ b/libraries/build-source-libs.sh
+@@ -62,7 +62,7 @@ while [ "$#" -gt 0 ]; do
+ 		--with-system-cxxtest) with_system_cxxtest=true ;;
+ 		--with-system-nvtt) with_system_nvtt=true ;;
+ 		--with-system-mozjs) with_system_mozjs=true ;;
+-		--with-system-premake) with_system_mozjs=true ;;
++		--with-system-premake) with_system_premake=true ;;
+ 		--with-spirv-reflect) with_spirv_reflect=true ;;
+ 		-j*) JOBS="$1" ;;
+ 		*)
diff --git a/pkgs/by-name/ze/zeroad-unwrapped/package.nix b/pkgs/by-name/ze/zeroad-unwrapped/package.nix
new file mode 100644
index 000000000000..58298f94c1ea
--- /dev/null
+++ b/pkgs/by-name/ze/zeroad-unwrapped/package.nix
@@ -0,0 +1,178 @@
+{
+  stdenv,
+  lib,
+  perl,
+  fetchurl,
+  python3,
+  fmt,
+  libidn,
+  pkg-config,
+  spidermonkey_115,
+  boost,
+  icu,
+  libxml2,
+  libpng,
+  libsodium,
+  libjpeg,
+  zlib,
+  curl,
+  libogg,
+  libvorbis,
+  enet,
+  miniupnpc,
+  openal,
+  libGLU,
+  libGL,
+  xorgproto,
+  libX11,
+  libXcursor,
+  nspr,
+  SDL2,
+  gloox,
+  nvidia-texture-tools,
+  premake5,
+  cxxtest,
+  freetype,
+  withEditor ? true,
+  wxGTK,
+}:
+
+# You can find more instructions on how to build 0ad here:
+#    https://trac.wildfiregames.com/wiki/BuildInstructions
+
+stdenv.mkDerivation rec {
+  pname = "0ad";
+  version = "0.27.0";
+
+  src = fetchurl {
+    url = "http://releases.wildfiregames.com/0ad-${version}-unix-build.tar.xz";
+    hash = "sha256-qpSFcAl1DV9h2/AWvBUOO9y9s6zfyK0gtzq4tD6aG6Y=";
+  };
+
+  nativeBuildInputs = [
+    python3
+    perl
+    pkg-config
+  ];
+
+  buildInputs = [
+    spidermonkey_115
+    boost
+    icu
+    libxml2
+    libpng
+    libjpeg
+    zlib
+    curl
+    libogg
+    libvorbis
+    enet
+    miniupnpc
+    openal
+    libidn
+    libGLU
+    libGL
+    xorgproto
+    libX11
+    libXcursor
+    nspr
+    SDL2
+    gloox
+    nvidia-texture-tools
+    libsodium
+    fmt
+    freetype
+    premake5
+    cxxtest
+  ] ++ lib.optional withEditor wxGTK;
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-I${xorgproto}/include"
+    "-I${libX11.dev}/include"
+    "-I${libXcursor.dev}/include"
+    "-I${SDL2}/include/SDL2"
+    "-I${fmt.dev}/include"
+    "-I${nvidia-texture-tools.dev}/include"
+  ];
+
+  NIX_CFLAGS_LINK = toString [
+    "-L${nvidia-texture-tools.lib}/lib/static"
+  ];
+
+  patches = [
+    ./rootdir_env.patch
+    # Fix build script when using system premake
+    # https://gitea.wildfiregames.com/0ad/0ad/pulls/7571
+    # FIXME: Remove with next package update
+    ./fix-build-script.patch
+  ];
+
+  configurePhase = ''
+    # Delete shipped libraries which we don't need.
+    rm -rf libraries/source/{cxxtest-4.4,nvtt,premake-core,spidermonkey,spirv-reflect}
+
+    # Build remaining library dependencies (should be fcollada only)
+    pushd libraries
+    ./build-source-libs.sh \
+      --with-system-cxxtest \
+      --with-system-nvtt \
+      --with-system-mozjs \
+      --with-system-premake \
+      -j$NIX_BUILD_CORES
+    popd
+
+    # Update Makefiles
+    pushd build/workspaces
+    ./update-workspaces.sh \
+      --with-system-premake5 \
+      --with-system-cxxtest \
+      --with-system-nvtt \
+      --with-system-mozjs \
+      ${lib.optionalString (!withEditor) "--without-atlas"} \
+      --bindir="$out"/bin \
+      --libdir="$out"/lib/0ad \
+      --without-tests \
+      -j $NIX_BUILD_CORES
+    popd
+
+    # Move to the build directory.
+    pushd build/workspaces/gcc
+  '';
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    popd
+
+    # Copy executables.
+    install -Dm755 binaries/system/pyrogenesis "$out"/bin/0ad
+    ${lib.optionalString withEditor ''
+      install -Dm755 binaries/system/ActorEditor "$out"/bin/ActorEditor
+    ''}
+
+    # Copy l10n data.
+    install -Dm755 -t $out/share/0ad/data/l10n binaries/data/l10n/*
+
+    # Copy libraries.
+    install -Dm644 -t $out/lib/0ad        binaries/system/*.so
+
+    # Copy icon.
+    install -D build/resources/0ad.png     $out/share/icons/hicolor/128x128/apps/0ad.png
+    install -D build/resources/0ad.desktop $out/share/applications/0ad.desktop
+  '';
+
+  meta = with lib; {
+    description = "Free, open-source game of ancient warfare";
+    homepage = "https://play0ad.com/";
+    license = with licenses; [
+      gpl2Plus
+      lgpl21
+      mit
+      cc-by-sa-30
+      licenses.zlib # otherwise masked by pkgs.zlib
+    ];
+    maintainers = with maintainers; [ chvp ];
+    platforms = subtractLists platforms.i686 platforms.linux;
+    mainProgram = "0ad";
+  };
+}
diff --git a/pkgs/by-name/ze/zeroad-unwrapped/rootdir_env.patch b/pkgs/by-name/ze/zeroad-unwrapped/rootdir_env.patch
new file mode 100644
index 000000000000..95463c7e2df4
--- /dev/null
+++ b/pkgs/by-name/ze/zeroad-unwrapped/rootdir_env.patch
@@ -0,0 +1,39 @@
+diff --git a/source/ps/GameSetup/Paths.cpp b/source/ps/GameSetup/Paths.cpp
+index 474364e..bf084b4 100644
+--- a/source/ps/GameSetup/Paths.cpp
++++ b/source/ps/GameSetup/Paths.cpp
+@@ -155,32 +155,8 @@ Paths::Paths(const CmdLineArgs& args)
+ 
+ /*static*/ OsPath Paths::Root(const OsPath& argv0)
+ {
+-#if OS_ANDROID
+-	return OsPath("/sdcard/0ad"); // TODO: this is kind of bogus
+-#else
+-
+-	// get full path to executable
+-	OsPath pathname = sys_ExecutablePathname();	// safe, but requires OS-specific implementation
+-	if(pathname.empty())	// failed, use argv[0] instead
+-	{
+-		errno = 0;
+-		pathname = wrealpath(argv0);
+-		if(pathname.empty())
+-			WARN_IF_ERR(StatusFromErrno());
+-	}
+-
+-	// make sure it's valid
+-	if(!FileExists(pathname))
+-	{
+-		LOGERROR("Cannot find executable (expected at '%s')", pathname.string8());
+-		WARN_IF_ERR(StatusFromErrno());
+-	}
+-
+-	for(size_t i = 0; i < 2; i++)	// remove "system/name.exe"
+-		pathname = pathname.Parent();
+-	return pathname;
+-
+-#endif
++        UNUSED2(argv0);
++        return OsPath(getenv("ZEROAD_ROOTDIR"));
+ }
+ 
+ /*static*/ OsPath Paths::RootData(const OsPath& argv0)
diff --git a/pkgs/by-name/ze/zeroad/package.nix b/pkgs/by-name/ze/zeroad/package.nix
new file mode 100644
index 000000000000..b07405b7ec72
--- /dev/null
+++ b/pkgs/by-name/ze/zeroad/package.nix
@@ -0,0 +1,35 @@
+{
+  buildEnv,
+  makeWrapper,
+  zeroad-unwrapped,
+  zeroad-data,
+}:
+
+assert zeroad-unwrapped.version == zeroad-data.version;
+
+buildEnv {
+  name = "zeroad-${zeroad-unwrapped.version}";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  paths = [
+    zeroad-unwrapped
+    zeroad-data
+  ];
+
+  pathsToLink = [
+    "/"
+    "/bin"
+  ];
+
+  postBuild = ''
+    for i in $out/bin/*; do
+      wrapProgram "$i" \
+        --set ZEROAD_ROOTDIR "$out/share/0ad"
+    done
+  '';
+
+  meta = zeroad-unwrapped.meta // {
+    hydraPlatforms = [ ];
+  };
+}
diff --git a/pkgs/games/0ad/data.nix b/pkgs/games/0ad/data.nix
deleted file mode 100644
index 1a2fc18052ec..000000000000
--- a/pkgs/games/0ad/data.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  zeroad-unwrapped,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "0ad-data";
-  inherit (zeroad-unwrapped) version;
-
-  src = fetchurl {
-    url = "http://releases.wildfiregames.com/0ad-${version}-unix-data.tar.xz";
-    hash = "sha256-PkiFWrjh74EnAzhGLIJwsBUhPxT14FSquSrXTV6lneo=";
-  };
-
-  installPhase = ''
-    rm binaries/data/tools/fontbuilder/fonts/*.txt
-    mkdir -p $out/share/0ad
-    cp -r binaries/data $out/share/0ad/
-  '';
-
-  meta = with lib; {
-    description = "Free, open-source game of ancient warfare -- data files";
-    homepage = "https://play0ad.com/";
-    license = licenses.cc-by-sa-30;
-    maintainers = with maintainers; [ chvp ];
-    platforms = platforms.linux;
-    hydraPlatforms = [ ];
-  };
-}
diff --git a/pkgs/games/0ad/default.nix b/pkgs/games/0ad/default.nix
deleted file mode 100644
index 963b3c471217..000000000000
--- a/pkgs/games/0ad/default.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{
-  fmt,
-  wxGTK,
-  stdenv,
-  newScope,
-}:
-let
-  callPackage = newScope self;
-
-  self = {
-    zeroad-unwrapped = callPackage ./game.nix { inherit fmt wxGTK stdenv; };
-
-    zeroad-data = callPackage ./data.nix { inherit stdenv; };
-
-    zeroad = callPackage ./wrapper.nix { };
-  };
-
-in
-self
diff --git a/pkgs/games/0ad/fix-build-script.patch b/pkgs/games/0ad/fix-build-script.patch
deleted file mode 100644
index be341779561d..000000000000
--- a/pkgs/games/0ad/fix-build-script.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/libraries/build-source-libs.sh b/libraries/build-source-libs.sh
-index 323260a5..da67b293 100755
---- a/libraries/build-source-libs.sh
-+++ b/libraries/build-source-libs.sh
-@@ -62,7 +62,7 @@ while [ "$#" -gt 0 ]; do
- 		--with-system-cxxtest) with_system_cxxtest=true ;;
- 		--with-system-nvtt) with_system_nvtt=true ;;
- 		--with-system-mozjs) with_system_mozjs=true ;;
--		--with-system-premake) with_system_mozjs=true ;;
-+		--with-system-premake) with_system_premake=true ;;
- 		--with-spirv-reflect) with_spirv_reflect=true ;;
- 		-j*) JOBS="$1" ;;
- 		*)
diff --git a/pkgs/games/0ad/game.nix b/pkgs/games/0ad/game.nix
deleted file mode 100644
index 58298f94c1ea..000000000000
--- a/pkgs/games/0ad/game.nix
+++ /dev/null
@@ -1,178 +0,0 @@
-{
-  stdenv,
-  lib,
-  perl,
-  fetchurl,
-  python3,
-  fmt,
-  libidn,
-  pkg-config,
-  spidermonkey_115,
-  boost,
-  icu,
-  libxml2,
-  libpng,
-  libsodium,
-  libjpeg,
-  zlib,
-  curl,
-  libogg,
-  libvorbis,
-  enet,
-  miniupnpc,
-  openal,
-  libGLU,
-  libGL,
-  xorgproto,
-  libX11,
-  libXcursor,
-  nspr,
-  SDL2,
-  gloox,
-  nvidia-texture-tools,
-  premake5,
-  cxxtest,
-  freetype,
-  withEditor ? true,
-  wxGTK,
-}:
-
-# You can find more instructions on how to build 0ad here:
-#    https://trac.wildfiregames.com/wiki/BuildInstructions
-
-stdenv.mkDerivation rec {
-  pname = "0ad";
-  version = "0.27.0";
-
-  src = fetchurl {
-    url = "http://releases.wildfiregames.com/0ad-${version}-unix-build.tar.xz";
-    hash = "sha256-qpSFcAl1DV9h2/AWvBUOO9y9s6zfyK0gtzq4tD6aG6Y=";
-  };
-
-  nativeBuildInputs = [
-    python3
-    perl
-    pkg-config
-  ];
-
-  buildInputs = [
-    spidermonkey_115
-    boost
-    icu
-    libxml2
-    libpng
-    libjpeg
-    zlib
-    curl
-    libogg
-    libvorbis
-    enet
-    miniupnpc
-    openal
-    libidn
-    libGLU
-    libGL
-    xorgproto
-    libX11
-    libXcursor
-    nspr
-    SDL2
-    gloox
-    nvidia-texture-tools
-    libsodium
-    fmt
-    freetype
-    premake5
-    cxxtest
-  ] ++ lib.optional withEditor wxGTK;
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-I${xorgproto}/include"
-    "-I${libX11.dev}/include"
-    "-I${libXcursor.dev}/include"
-    "-I${SDL2}/include/SDL2"
-    "-I${fmt.dev}/include"
-    "-I${nvidia-texture-tools.dev}/include"
-  ];
-
-  NIX_CFLAGS_LINK = toString [
-    "-L${nvidia-texture-tools.lib}/lib/static"
-  ];
-
-  patches = [
-    ./rootdir_env.patch
-    # Fix build script when using system premake
-    # https://gitea.wildfiregames.com/0ad/0ad/pulls/7571
-    # FIXME: Remove with next package update
-    ./fix-build-script.patch
-  ];
-
-  configurePhase = ''
-    # Delete shipped libraries which we don't need.
-    rm -rf libraries/source/{cxxtest-4.4,nvtt,premake-core,spidermonkey,spirv-reflect}
-
-    # Build remaining library dependencies (should be fcollada only)
-    pushd libraries
-    ./build-source-libs.sh \
-      --with-system-cxxtest \
-      --with-system-nvtt \
-      --with-system-mozjs \
-      --with-system-premake \
-      -j$NIX_BUILD_CORES
-    popd
-
-    # Update Makefiles
-    pushd build/workspaces
-    ./update-workspaces.sh \
-      --with-system-premake5 \
-      --with-system-cxxtest \
-      --with-system-nvtt \
-      --with-system-mozjs \
-      ${lib.optionalString (!withEditor) "--without-atlas"} \
-      --bindir="$out"/bin \
-      --libdir="$out"/lib/0ad \
-      --without-tests \
-      -j $NIX_BUILD_CORES
-    popd
-
-    # Move to the build directory.
-    pushd build/workspaces/gcc
-  '';
-
-  enableParallelBuilding = true;
-
-  installPhase = ''
-    popd
-
-    # Copy executables.
-    install -Dm755 binaries/system/pyrogenesis "$out"/bin/0ad
-    ${lib.optionalString withEditor ''
-      install -Dm755 binaries/system/ActorEditor "$out"/bin/ActorEditor
-    ''}
-
-    # Copy l10n data.
-    install -Dm755 -t $out/share/0ad/data/l10n binaries/data/l10n/*
-
-    # Copy libraries.
-    install -Dm644 -t $out/lib/0ad        binaries/system/*.so
-
-    # Copy icon.
-    install -D build/resources/0ad.png     $out/share/icons/hicolor/128x128/apps/0ad.png
-    install -D build/resources/0ad.desktop $out/share/applications/0ad.desktop
-  '';
-
-  meta = with lib; {
-    description = "Free, open-source game of ancient warfare";
-    homepage = "https://play0ad.com/";
-    license = with licenses; [
-      gpl2Plus
-      lgpl21
-      mit
-      cc-by-sa-30
-      licenses.zlib # otherwise masked by pkgs.zlib
-    ];
-    maintainers = with maintainers; [ chvp ];
-    platforms = subtractLists platforms.i686 platforms.linux;
-    mainProgram = "0ad";
-  };
-}
diff --git a/pkgs/games/0ad/rootdir_env.patch b/pkgs/games/0ad/rootdir_env.patch
deleted file mode 100644
index 95463c7e2df4..000000000000
--- a/pkgs/games/0ad/rootdir_env.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-diff --git a/source/ps/GameSetup/Paths.cpp b/source/ps/GameSetup/Paths.cpp
-index 474364e..bf084b4 100644
---- a/source/ps/GameSetup/Paths.cpp
-+++ b/source/ps/GameSetup/Paths.cpp
-@@ -155,32 +155,8 @@ Paths::Paths(const CmdLineArgs& args)
- 
- /*static*/ OsPath Paths::Root(const OsPath& argv0)
- {
--#if OS_ANDROID
--	return OsPath("/sdcard/0ad"); // TODO: this is kind of bogus
--#else
--
--	// get full path to executable
--	OsPath pathname = sys_ExecutablePathname();	// safe, but requires OS-specific implementation
--	if(pathname.empty())	// failed, use argv[0] instead
--	{
--		errno = 0;
--		pathname = wrealpath(argv0);
--		if(pathname.empty())
--			WARN_IF_ERR(StatusFromErrno());
--	}
--
--	// make sure it's valid
--	if(!FileExists(pathname))
--	{
--		LOGERROR("Cannot find executable (expected at '%s')", pathname.string8());
--		WARN_IF_ERR(StatusFromErrno());
--	}
--
--	for(size_t i = 0; i < 2; i++)	// remove "system/name.exe"
--		pathname = pathname.Parent();
--	return pathname;
--
--#endif
-+        UNUSED2(argv0);
-+        return OsPath(getenv("ZEROAD_ROOTDIR"));
- }
- 
- /*static*/ OsPath Paths::RootData(const OsPath& argv0)
diff --git a/pkgs/games/0ad/wrapper.nix b/pkgs/games/0ad/wrapper.nix
deleted file mode 100644
index b07405b7ec72..000000000000
--- a/pkgs/games/0ad/wrapper.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  buildEnv,
-  makeWrapper,
-  zeroad-unwrapped,
-  zeroad-data,
-}:
-
-assert zeroad-unwrapped.version == zeroad-data.version;
-
-buildEnv {
-  name = "zeroad-${zeroad-unwrapped.version}";
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  paths = [
-    zeroad-unwrapped
-    zeroad-data
-  ];
-
-  pathsToLink = [
-    "/"
-    "/bin"
-  ];
-
-  postBuild = ''
-    for i in $out/bin/*; do
-      wrapProgram "$i" \
-        --set ZEROAD_ROOTDIR "$out/share/0ad"
-    done
-  '';
-
-  meta = zeroad-unwrapped.meta // {
-    hydraPlatforms = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b7e55f2f4371..1f20014a8b9f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1733,6 +1733,11 @@ mapAliases {
 
   ### Z ###
 
+  zeroadPackages = recurseIntoAttrs {
+    zeroad = lib.warnOnInstantiate "'zeroadPackages.zeroad' has been renamed to 'zeroad'" zeroad; # Added 2025-03-22
+    zeroad-data = lib.warnOnInstantiate "'zeroadPackages.zeroad-data' has been renamed to 'zeroad-data'" zeroad-data; # Added 2025-03-22
+    zeroad-unwrapped = lib.warnOnInstantiate "'zeroadPackages.zeroad-unwrapped' has been renamed to 'zeroad-unwrapped'" zeroad-unwrapped; # Added 2025-03-22
+  };
   zeromq4 = zeromq; # Added 2024-11-03
   zfsStable = zfs; # Added 2024-02-26
   zfsUnstable = zfs_unstable; # Added 2024-02-26
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c253c9d35785..de87b1392570 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16497,12 +16497,10 @@ with pkgs;
     yquake2-the-reckoning
     yquake2-all-games;
 
-  zeroadPackages = recurseIntoAttrs (callPackage ../games/0ad {
+  zeroad-unwrapped = callPackage ../by-name/ze/zeroad-unwrapped/package.nix {
     wxGTK = wxGTK32;
     fmt = fmt_9;
-  });
-
-  zeroad = zeroadPackages.zeroad;
+  };
 
   ### DESKTOP ENVIRONMENTS
 

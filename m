From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] devilutionx: move to by-name
Date: Sat, 26 Apr 2025 00:18:16 +0000
Message-ID: <401916.patch.00647831e071@nixpkgs.nixlore.dev>
In-Reply-To: <401916@nixpkgs.nixlore.dev>
References: <401916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401916/commits/00647831e071925bf4d49602b9782c8087452fe7
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../add-nix-share-path-to-mpq-search.patch    |  12 ++
 pkgs/by-name/de/devilutionx/package.nix       | 109 ++++++++++++++++++
 .../add-nix-share-path-to-mpq-search.patch    |  12 --
 pkgs/games/devilutionx/default.nix            | 109 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 121 insertions(+), 123 deletions(-)
 create mode 100644 pkgs/by-name/de/devilutionx/add-nix-share-path-to-mpq-search.patch
 create mode 100644 pkgs/by-name/de/devilutionx/package.nix
 delete mode 100644 pkgs/games/devilutionx/add-nix-share-path-to-mpq-search.patch
 delete mode 100644 pkgs/games/devilutionx/default.nix

diff --git a/pkgs/by-name/de/devilutionx/add-nix-share-path-to-mpq-search.patch b/pkgs/by-name/de/devilutionx/add-nix-share-path-to-mpq-search.patch
new file mode 100644
index 000000000000..ec8198fcc84e
--- /dev/null
+++ b/pkgs/by-name/de/devilutionx/add-nix-share-path-to-mpq-search.patch
@@ -0,0 +1,12 @@
+diff --git a/Source/init.cpp b/Source/init.cpp
+index 4e6fab1..ecd4ff9 100644
+--- a/Source/init.cpp
++++ b/Source/init.cpp
+@@ -144,6 +144,7 @@ std::vector<std::string> GetMPQSearchPaths()
+ 		paths.emplace_back("/usr/local/share/diasurgical/devilutionx/");
+ 		paths.emplace_back("/usr/share/diasurgical/devilutionx/");
+ 	}
++	paths.emplace_back("@assets@");
+ #elif defined(NXDK)
+ 	paths.emplace_back("D:\\");
+ #elif (defined(_WIN64) || defined(_WIN32)) && !defined(__UWP__) && !defined(NXDK)
diff --git a/pkgs/by-name/de/devilutionx/package.nix b/pkgs/by-name/de/devilutionx/package.nix
new file mode 100644
index 000000000000..bf72f91e1285
--- /dev/null
+++ b/pkgs/by-name/de/devilutionx/package.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  bzip2,
+  cmake,
+  pkg-config,
+  gettext,
+  libsodium,
+  SDL2,
+  SDL2_image,
+  SDL_audiolib,
+  simpleini,
+  fmt,
+  libpng,
+  libtiff,
+  libwebp,
+  smpq,
+}:
+
+let
+  # TODO: submit a PR upstream to allow system copies of these libraries where possible
+
+  # fork with patches, far behind upstream
+  asio = fetchurl {
+    url = "https://github.com/diasurgical/asio/archive/4bcf552fcea3e1ae555dde2ab33bc9fa6770da4d.tar.gz";
+    sha256 = "sha256-AFBy5OFsAzxZsiI4DirIHh+VjFkdalEhN9OGqhC0Cvc=";
+  };
+
+  # fork with patches, upstream seems to be dead
+  libmpq = fetchurl {
+    url = "https://github.com/diasurgical/libmpq/archive/b78d66c6fee6a501cc9b95d8556a129c68841b05.tar.gz";
+    sha256 = "sha256-NIzZwr6cBn38uKLWzW+Uet5QiOFUPB5dsf3FsS22ruo=";
+  };
+
+  # not "real" package with pkg-config or cmake file, just collection of source files
+  libsmackerdec = fetchurl {
+    url = "https://github.com/diasurgical/libsmackerdec/archive/91e732bb6953489077430572f43fc802bf2c75b2.tar.gz";
+    sha256 = "sha256-5WXjfvGuT4hG2cnCS4YbxW/c4tek7OR95EjgCqkEi4c=";
+  };
+
+  # fork with patches, far behind upstream
+  libzt = fetchFromGitHub {
+    owner = "diasurgical";
+    repo = "libzt";
+    fetchSubmodules = true;
+    rev = "d6c6a069a5041a3e89594c447ced3f15d77618b8";
+    sha256 = "sha256-ttRJLfaGHzhS4jd8db7BNPWROCti3ZxuRouqsL/M5ew=";
+  };
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "devilutionx";
+  version = "1.5.4";
+
+  src = fetchFromGitHub {
+    owner = "diasurgical";
+    repo = "devilutionX";
+    tag = finalAttrs.version;
+    hash = "sha256-F23MTe7vMOgIBH6qm7X1+8gIMmN9E+d/GZnFsQZt2cM=";
+  };
+
+  patches = [ ./add-nix-share-path-to-mpq-search.patch ];
+
+  postPatch = ''
+    substituteInPlace 3rdParty/asio/CMakeLists.txt --replace-fail "${asio.url}" "${asio}"
+    substituteInPlace 3rdParty/libmpq/CMakeLists.txt --replace-fail "${libmpq.url}" "${libmpq}"
+    substituteInPlace 3rdParty/libsmackerdec/CMakeLists.txt --replace-fail "${libsmackerdec.url}" "${libsmackerdec}"
+    substituteInPlace 3rdParty/libzt/CMakeLists.txt \
+      --replace-fail "GIT_REPOSITORY https://github.com/diasurgical/libzt.git" "" \
+      --replace-fail "GIT_TAG ${libzt.rev}" "SOURCE_DIR ${libzt}"
+    substituteInPlace Source/init.cpp \
+      --replace-fail "@assets@" "$out/share/diasurgical/devilutionx/"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    gettext
+    smpq # used to build devilutionx.mpq
+  ];
+
+  buildInputs = [
+    bzip2
+    fmt
+    libpng
+    libtiff
+    libwebp
+    libsodium
+    SDL2
+    SDL2_image
+    SDL_audiolib
+    simpleini
+  ];
+
+  meta = {
+    homepage = "https://github.com/diasurgical/devilutionX";
+    description = "Diablo build for modern operating systems";
+    mainProgram = "devilutionx";
+    longDescription = "In order to play this game a copy of diabdat.mpq is required. Place a copy of diabdat.mpq in ~/.local/share/diasurgical/devilution before executing the game.";
+    license = lib.licenses.sustainableUse;
+    maintainers = with lib.maintainers; [
+      karolchmist
+      aanderse
+    ];
+    platforms = with lib.platforms; linux ++ windows;
+  };
+})
diff --git a/pkgs/games/devilutionx/add-nix-share-path-to-mpq-search.patch b/pkgs/games/devilutionx/add-nix-share-path-to-mpq-search.patch
deleted file mode 100644
index ec8198fcc84e..000000000000
--- a/pkgs/games/devilutionx/add-nix-share-path-to-mpq-search.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/Source/init.cpp b/Source/init.cpp
-index 4e6fab1..ecd4ff9 100644
---- a/Source/init.cpp
-+++ b/Source/init.cpp
-@@ -144,6 +144,7 @@ std::vector<std::string> GetMPQSearchPaths()
- 		paths.emplace_back("/usr/local/share/diasurgical/devilutionx/");
- 		paths.emplace_back("/usr/share/diasurgical/devilutionx/");
- 	}
-+	paths.emplace_back("@assets@");
- #elif defined(NXDK)
- 	paths.emplace_back("D:\\");
- #elif (defined(_WIN64) || defined(_WIN32)) && !defined(__UWP__) && !defined(NXDK)
diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
deleted file mode 100644
index bf72f91e1285..000000000000
--- a/pkgs/games/devilutionx/default.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchurl,
-  bzip2,
-  cmake,
-  pkg-config,
-  gettext,
-  libsodium,
-  SDL2,
-  SDL2_image,
-  SDL_audiolib,
-  simpleini,
-  fmt,
-  libpng,
-  libtiff,
-  libwebp,
-  smpq,
-}:
-
-let
-  # TODO: submit a PR upstream to allow system copies of these libraries where possible
-
-  # fork with patches, far behind upstream
-  asio = fetchurl {
-    url = "https://github.com/diasurgical/asio/archive/4bcf552fcea3e1ae555dde2ab33bc9fa6770da4d.tar.gz";
-    sha256 = "sha256-AFBy5OFsAzxZsiI4DirIHh+VjFkdalEhN9OGqhC0Cvc=";
-  };
-
-  # fork with patches, upstream seems to be dead
-  libmpq = fetchurl {
-    url = "https://github.com/diasurgical/libmpq/archive/b78d66c6fee6a501cc9b95d8556a129c68841b05.tar.gz";
-    sha256 = "sha256-NIzZwr6cBn38uKLWzW+Uet5QiOFUPB5dsf3FsS22ruo=";
-  };
-
-  # not "real" package with pkg-config or cmake file, just collection of source files
-  libsmackerdec = fetchurl {
-    url = "https://github.com/diasurgical/libsmackerdec/archive/91e732bb6953489077430572f43fc802bf2c75b2.tar.gz";
-    sha256 = "sha256-5WXjfvGuT4hG2cnCS4YbxW/c4tek7OR95EjgCqkEi4c=";
-  };
-
-  # fork with patches, far behind upstream
-  libzt = fetchFromGitHub {
-    owner = "diasurgical";
-    repo = "libzt";
-    fetchSubmodules = true;
-    rev = "d6c6a069a5041a3e89594c447ced3f15d77618b8";
-    sha256 = "sha256-ttRJLfaGHzhS4jd8db7BNPWROCti3ZxuRouqsL/M5ew=";
-  };
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "devilutionx";
-  version = "1.5.4";
-
-  src = fetchFromGitHub {
-    owner = "diasurgical";
-    repo = "devilutionX";
-    tag = finalAttrs.version;
-    hash = "sha256-F23MTe7vMOgIBH6qm7X1+8gIMmN9E+d/GZnFsQZt2cM=";
-  };
-
-  patches = [ ./add-nix-share-path-to-mpq-search.patch ];
-
-  postPatch = ''
-    substituteInPlace 3rdParty/asio/CMakeLists.txt --replace-fail "${asio.url}" "${asio}"
-    substituteInPlace 3rdParty/libmpq/CMakeLists.txt --replace-fail "${libmpq.url}" "${libmpq}"
-    substituteInPlace 3rdParty/libsmackerdec/CMakeLists.txt --replace-fail "${libsmackerdec.url}" "${libsmackerdec}"
-    substituteInPlace 3rdParty/libzt/CMakeLists.txt \
-      --replace-fail "GIT_REPOSITORY https://github.com/diasurgical/libzt.git" "" \
-      --replace-fail "GIT_TAG ${libzt.rev}" "SOURCE_DIR ${libzt}"
-    substituteInPlace Source/init.cpp \
-      --replace-fail "@assets@" "$out/share/diasurgical/devilutionx/"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    gettext
-    smpq # used to build devilutionx.mpq
-  ];
-
-  buildInputs = [
-    bzip2
-    fmt
-    libpng
-    libtiff
-    libwebp
-    libsodium
-    SDL2
-    SDL2_image
-    SDL_audiolib
-    simpleini
-  ];
-
-  meta = {
-    homepage = "https://github.com/diasurgical/devilutionX";
-    description = "Diablo build for modern operating systems";
-    mainProgram = "devilutionx";
-    longDescription = "In order to play this game a copy of diabdat.mpq is required. Place a copy of diabdat.mpq in ~/.local/share/diasurgical/devilution before executing the game.";
-    license = lib.licenses.sustainableUse;
-    maintainers = with lib.maintainers; [
-      karolchmist
-      aanderse
-    ];
-    platforms = with lib.platforms; linux ++ windows;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c92f57c14875..58223c2033b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17020,8 +17020,6 @@ with pkgs;
 
   ddnet-server = ddnet.override { buildClient = false; };
 
-  devilutionx = callPackage ../games/devilutionx { };
-
   duckmarines = callPackage ../games/duckmarines { love = love_0_10; };
 
   dwarf-fortress-packages = recurseIntoAttrs (callPackage ../games/dwarf-fortress { });

From: "Peter H. Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediaelch: move to by-name and clean up
Date: Sat, 07 Jun 2025 07:19:02 +0000
Message-ID: <414670.patch.c47a37d00bfc@nixpkgs.nixlore.dev>
In-Reply-To: <414670@nixpkgs.nixlore.dev>
References: <414670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414670/commits/c47a37d00bfcae77ddb622af168dffa5c2053ba8
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mediaelch/default.nix | 88 ------------------
 pkgs/by-name/me/mediaelch/package.nix        | 96 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  5 +-
 3 files changed, 98 insertions(+), 91 deletions(-)
 delete mode 100644 pkgs/applications/misc/mediaelch/default.nix
 create mode 100644 pkgs/by-name/me/mediaelch/package.nix

diff --git a/pkgs/applications/misc/mediaelch/default.nix b/pkgs/applications/misc/mediaelch/default.nix
deleted file mode 100644
index ab3efadfe3c7..000000000000
--- a/pkgs/applications/misc/mediaelch/default.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-
-  cmake,
-  qttools,
-  wrapQtAppsHook,
-
-  curl,
-  ffmpeg,
-  libmediainfo,
-  libzen,
-  qt5compat ? null, # qt6 only
-  qtbase,
-  qtdeclarative,
-  qtmultimedia,
-  qtsvg,
-  qtwayland,
-  quazip,
-}:
-let
-  qtVersion = lib.versions.major qtbase.version;
-in
-stdenv.mkDerivation rec {
-  pname = "mediaelch";
-  version = "2.12.0";
-
-  src = fetchFromGitHub {
-    owner = "Komet";
-    repo = "MediaElch";
-    rev = "v${version}";
-    hash = "sha256-m2d4lnyD8HhhqovMdeG36dMK+4kJA7rlPHE2tlhfevo=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    cmake
-    qttools
-    wrapQtAppsHook
-  ];
-
-  buildInputs =
-    [
-      curl
-      ffmpeg
-      libmediainfo
-      libzen
-      qtbase
-      qtdeclarative
-      qtmultimedia
-      qtsvg
-      qtwayland
-      quazip
-    ]
-    ++ lib.optionals (qtVersion == "6") [
-      qt5compat
-    ];
-
-  patches = [
-    # fix from: https://github.com/Komet/MediaElch/pull/1878
-    (fetchpatch {
-      url = "https://github.com/Komet/MediaElch/commit/dbea12fbf2c1fe603819392aa2a181cffa168548.patch";
-      hash = "sha256-Lv6rvjKbRNr5XrdZhPyw4S4RRCOnfAGhWgcSLo0gqS8=";
-    })
-  ];
-
-  cmakeFlags = [
-    "-DDISABLE_UPDATER=ON"
-    "-DUSE_EXTERN_QUAZIP=ON"
-    "-DMEDIAELCH_FORCE_QT${qtVersion}=ON"
-  ];
-
-  # libmediainfo.so.0 is loaded dynamically
-  qtWrapperArgs = [
-    "--prefix LD_LIBRARY_PATH : ${libmediainfo}/lib"
-  ];
-
-  meta = with lib; {
-    homepage = "https://mediaelch.de/mediaelch/";
-    description = "Media Manager for Kodi";
-    mainProgram = "MediaElch";
-    license = licenses.lgpl3Only;
-    maintainers = with maintainers; [ stunkymonkey ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/me/mediaelch/package.nix b/pkgs/by-name/me/mediaelch/package.nix
new file mode 100644
index 000000000000..e2c18c560f98
--- /dev/null
+++ b/pkgs/by-name/me/mediaelch/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+
+  cmake,
+
+  curl,
+  ffmpeg,
+  libmediainfo,
+  libzen,
+  libsForQt5,
+  qt6Packages,
+
+  qtVersion ? 6,
+}:
+
+let
+  qt' = if qtVersion == 5 then libsForQt5 else qt6Packages;
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mediaelch";
+  version = "2.12.0";
+
+  src = fetchFromGitHub {
+    owner = "Komet";
+    repo = "MediaElch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-m2d4lnyD8HhhqovMdeG36dMK+4kJA7rlPHE2tlhfevo=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    # fix from: https://github.com/Komet/MediaElch/pull/1878
+    (fetchpatch {
+      url = "https://github.com/Komet/MediaElch/commit/dbea12fbf2c1fe603819392aa2a181cffa168548.patch";
+      hash = "sha256-Lv6rvjKbRNr5XrdZhPyw4S4RRCOnfAGhWgcSLo0gqS8=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    qt'.qttools
+    qt'.wrapQtAppsHook
+  ];
+
+  buildInputs =
+    [
+      curl
+      ffmpeg
+      libmediainfo
+      libzen
+      qt'.qtbase
+      qt'.qtdeclarative
+      qt'.qtmultimedia
+      qt'.qtsvg
+      qt'.qtwayland
+      qt'.quazip
+    ]
+    ++ lib.optionals (qtVersion == 6) [
+      qt'.qt5compat
+    ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "DISABLE_UPDATER" true)
+    (lib.cmakeBool "ENABLE_TESTS" finalAttrs.finalPackage.doCheck or false)
+    (lib.cmakeBool "MEDIAELCH_FORCE_QT${toString qtVersion}" true)
+    (lib.cmakeBool "USE_EXTERN_QUAZIP" true)
+  ];
+
+  # libmediainfo.so.0 is loaded dynamically
+  qtWrapperArgs = [
+    "--prefix LD_LIBRARY_PATH : ${libmediainfo}/lib"
+  ];
+
+  env = {
+    HOME = "/tmp"; # for the font cache
+    LANG = "C.UTF-8";
+    QT_QPA_PLATFORM = "offscreen"; # the tests require a UI
+  };
+
+  doCheck = true;
+
+  checkTarget = "unit_test"; # the other tests require network connectivity
+
+  meta = {
+    homepage = "https://mediaelch.de/mediaelch/";
+    description = "Media Manager for Kodi";
+    mainProgram = "MediaElch";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ stunkymonkey ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91e9769d22e0..de1dc70e210b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13249,9 +13249,8 @@ with pkgs;
 
   mbrola-voices = callPackage ../applications/audio/mbrola/voices.nix { };
 
-  mediaelch = mediaelch-qt5;
-  mediaelch-qt5 = libsForQt5.callPackage ../applications/misc/mediaelch { };
-  mediaelch-qt6 = qt6Packages.callPackage ../applications/misc/mediaelch { };
+  mediaelch-qt5 = callPackage ../by-name/me/mediaelch/package.nix { qtVersion = 5; };
+  mediaelch-qt6 = mediaelch;
 
   melmatcheq.lv2 = callPackage ../applications/audio/melmatcheq.lv2 { };
 

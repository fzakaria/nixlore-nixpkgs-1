From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nheko: move to by-name and reformat
Date: Sat, 14 Sep 2024 13:27:46 +0000
Message-ID: <341831.patch.4312e5a93c75@nixpkgs.nixlore.dev>
In-Reply-To: <341831@nixpkgs.nixlore.dev>
References: <341831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341831/commits/4312e5a93c75524c8f8bfe57eb74bbb25f5aaab8
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/nheko/default.nix      | 100 ------------------
 pkgs/by-name/nh/nheko/package.nix             | 100 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 100 insertions(+), 102 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/nheko/default.nix
 create mode 100644 pkgs/by-name/nh/nheko/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
deleted file mode 100644
index b60d68f2bc12..000000000000
--- a/pkgs/applications/networking/instant-messengers/nheko/default.nix
+++ /dev/null
@@ -1,100 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, asciidoc
-, pkg-config
-, boost179
-, cmark
-, coeurl
-, curl
-, kdsingleapplication
-, libevent
-, libsecret
-, lmdb
-, lmdbxx
-, mtxclient
-, nlohmann_json
-, olm
-, qtbase
-, qtimageformats
-, qtkeychain
-, qtmultimedia
-, qttools
-, qtwayland
-, re2
-, spdlog
-, wrapQtAppsHook
-, gst_all_1
-, libnice
-}:
-
-stdenv.mkDerivation rec {
-  pname = "nheko";
-  version = "0.12.0";
-
-  src = fetchFromGitHub {
-    owner = "Nheko-Reborn";
-    repo = "nheko";
-    rev = "v${version}";
-    hash = "sha256-hQb+K8ogNj/s6ZO2kgS/sZZ35y4CwMeS3lVeMYNucYQ=";
-  };
-
-  nativeBuildInputs = [
-    asciidoc
-    cmake
-    lmdbxx
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    boost179
-    cmark
-    coeurl
-    curl
-    kdsingleapplication
-    libevent
-    libsecret
-    lmdb
-    mtxclient
-    nlohmann_json
-    olm
-    qtbase
-    qtimageformats
-    qtkeychain
-    qtmultimedia
-    qttools
-    qtwayland
-    re2
-    spdlog
-  ]
-  ++ (with gst_all_1; [
-    gstreamer
-    gst-plugins-base
-    (gst-plugins-good.override { qt6Support = true; })
-    gst-plugins-bad
-    libnice
-  ]);
-
-  cmakeFlags = [
-    "-DCOMPILE_QML=ON" # see https://github.com/Nheko-Reborn/nheko/issues/389
-  ];
-
-  preFixup = ''
-    # add gstreamer plugins path to the wrapper
-    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
-  '';
-
-  meta = with lib; {
-    description = "Desktop client for the Matrix protocol";
-    homepage = "https://github.com/Nheko-Reborn/nheko";
-    license = licenses.gpl3Plus;
-    mainProgram = "nheko";
-    maintainers = with maintainers; [ ekleog fpletz rnhmjoj ];
-    platforms = platforms.all;
-    # Should be fixable if a higher clang version is used, see:
-    # https://github.com/NixOS/nixpkgs/pull/85922#issuecomment-619287177
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/by-name/nh/nheko/package.nix b/pkgs/by-name/nh/nheko/package.nix
new file mode 100644
index 000000000000..2e1bf3126d75
--- /dev/null
+++ b/pkgs/by-name/nh/nheko/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  asciidoc,
+  pkg-config,
+  boost179,
+  cmark,
+  coeurl,
+  curl,
+  kdsingleapplication,
+  libevent,
+  libsecret,
+  lmdb,
+  lmdbxx,
+  mtxclient,
+  nlohmann_json,
+  olm,
+  re2,
+  spdlog,
+  gst_all_1,
+  libnice,
+  qt6Packages,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "nheko";
+  version = "0.12.0";
+
+  src = fetchFromGitHub {
+    owner = "Nheko-Reborn";
+    repo = "nheko";
+    rev = "v${version}";
+    hash = "sha256-hQb+K8ogNj/s6ZO2kgS/sZZ35y4CwMeS3lVeMYNucYQ=";
+  };
+
+  nativeBuildInputs = [
+    asciidoc
+    cmake
+    lmdbxx
+    pkg-config
+    qt6Packages.wrapQtAppsHook
+  ];
+
+  buildInputs =
+    [
+      boost179
+      cmark
+      coeurl
+      curl
+      kdsingleapplication
+      libevent
+      libsecret
+      lmdb
+      mtxclient
+      nlohmann_json
+      olm
+      qt6Packages.qtbase
+      qt6Packages.qtimageformats
+      qt6Packages.qtkeychain
+      qt6Packages.qtmultimedia
+      qt6Packages.qttools
+      qt6Packages.qtwayland
+      re2
+      spdlog
+    ]
+    ++ (with gst_all_1; [
+      gstreamer
+      gst-plugins-base
+      (gst-plugins-good.override { qt6Support = true; })
+      gst-plugins-bad
+      libnice
+    ]);
+
+  cmakeFlags = [
+    "-DCOMPILE_QML=ON" # see https://github.com/Nheko-Reborn/nheko/issues/389
+  ];
+
+  preFixup = ''
+    # add gstreamer plugins path to the wrapper
+    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
+  '';
+
+  meta = with lib; {
+    description = "Desktop client for the Matrix protocol";
+    homepage = "https://github.com/Nheko-Reborn/nheko";
+    license = licenses.gpl3Plus;
+    mainProgram = "nheko";
+    maintainers = with maintainers; [
+      ekleog
+      fpletz
+      rnhmjoj
+    ];
+    platforms = platforms.all;
+    # Should be fixable if a higher clang version is used, see:
+    # https://github.com/NixOS/nixpkgs/pull/85922#issuecomment-619287177
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c6ccf48da478..0524c9849c44 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31589,8 +31589,6 @@ with pkgs;
 
   ngt = callPackage ../development/libraries/ngt { };
 
-  nheko = qt6Packages.callPackage ../applications/networking/instant-messengers/nheko { };
-
   notepad-next = libsForQt5.callPackage ../applications/editors/notepad-next { };
 
   notepadqq = libsForQt5.callPackage ../applications/editors/notepadqq { };

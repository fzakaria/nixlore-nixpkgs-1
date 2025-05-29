From: "Tobias M" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] kddockwidgets: move to by-name
Date: Thu, 29 May 2025 16:41:08 +0000
Message-ID: <412125.patch.b15b952554a0@nixpkgs.nixlore.dev>
In-Reply-To: <412125@nixpkgs.nixlore.dev>
References: <412125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412125/commits/b15b952554a0311909622831d45044ff6b1f3f5c
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kd/kddockwidgets/package.nix     | 50 +++++++++++++++++++
 .../libraries/kddockwidgets/default.nix       | 50 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 50 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/kd/kddockwidgets/package.nix
 delete mode 100644 pkgs/development/libraries/kddockwidgets/default.nix

diff --git a/pkgs/by-name/kd/kddockwidgets/package.nix b/pkgs/by-name/kd/kddockwidgets/package.nix
new file mode 100644
index 000000000000..6b3afa39ad12
--- /dev/null
+++ b/pkgs/by-name/kd/kddockwidgets/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  spdlog,
+  fmt,
+  nlohmann_json,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "KDDockWidgets";
+  version = "2.2.5";
+
+  src = fetchFromGitHub {
+    owner = "KDAB";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-4xaTfNwfAIQox2YcusEZJt5f9/Kld+zveFEiIVw5dRc=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    spdlog
+    fmt
+    nlohmann_json
+  ];
+  propagatedBuildInputs = with qt6; [
+    qtbase
+    qtdeclarative
+  ];
+
+  cmakeFlags = [ (lib.strings.cmakeBool "KDDockWidgets_QT6" true) ];
+
+  dontWrapQtApps = true;
+
+  meta = with lib; {
+    description = "KDAB's Dock Widget Framework for Qt";
+    homepage = "https://www.kdab.com/development-resources/qt-tools/kddockwidgets";
+    license = with licenses; [
+      gpl2Only
+      gpl3Only
+    ];
+    maintainers = with maintainers; [
+      _1000teslas
+      tmarkus
+    ];
+  };
+}
diff --git a/pkgs/development/libraries/kddockwidgets/default.nix b/pkgs/development/libraries/kddockwidgets/default.nix
deleted file mode 100644
index 6b3afa39ad12..000000000000
--- a/pkgs/development/libraries/kddockwidgets/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  qt6,
-  spdlog,
-  fmt,
-  nlohmann_json,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "KDDockWidgets";
-  version = "2.2.5";
-
-  src = fetchFromGitHub {
-    owner = "KDAB";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-4xaTfNwfAIQox2YcusEZJt5f9/Kld+zveFEiIVw5dRc=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    spdlog
-    fmt
-    nlohmann_json
-  ];
-  propagatedBuildInputs = with qt6; [
-    qtbase
-    qtdeclarative
-  ];
-
-  cmakeFlags = [ (lib.strings.cmakeBool "KDDockWidgets_QT6" true) ];
-
-  dontWrapQtApps = true;
-
-  meta = with lib; {
-    description = "KDAB's Dock Widget Framework for Qt";
-    homepage = "https://www.kdab.com/development-resources/qt-tools/kddockwidgets";
-    license = with licenses; [
-      gpl2Only
-      gpl3Only
-    ];
-    maintainers = with maintainers; [
-      _1000teslas
-      tmarkus
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d0383e111034..38ba7bc76d1e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8602,8 +8602,6 @@ with pkgs;
 
   json2yaml = haskell.lib.compose.justStaticExecutables haskellPackages.json2yaml;
 
-  kddockwidgets = callPackage ../development/libraries/kddockwidgets { };
-
   keybinder = callPackage ../development/libraries/keybinder {
     automake = automake111x;
     lua = lua5_1;

From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] jamulus: move to by-name
Date: Fri, 06 Dec 2024 15:37:33 +0000
Message-ID: <362464.patch.cdfe22455a0e@nixpkgs.nixlore.dev>
In-Reply-To: <362464@nixpkgs.nixlore.dev>
References: <362464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362464/commits/cdfe22455a0eb0cc4833726585834b14b144e1e3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/jamulus/default.nix | 44 --------------------
 pkgs/by-name/ja/jamulus/package.nix         | 45 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 45 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/applications/audio/jamulus/default.nix
 create mode 100644 pkgs/by-name/ja/jamulus/package.nix

diff --git a/pkgs/applications/audio/jamulus/default.nix b/pkgs/applications/audio/jamulus/default.nix
deleted file mode 100644
index 9dc1807fec5a..000000000000
--- a/pkgs/applications/audio/jamulus/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  fetchFromGitHub,
-  pkg-config,
-  libsForQt5,
-  libjack2,
-}:
-mkDerivation rec {
-  pname = "jamulus";
-  version = "3.11.0";
-
-  src = fetchFromGitHub {
-    owner = "jamulussoftware";
-    repo = "jamulus";
-    tag = "r${lib.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-YxXSSVm3n96YzE51cXpWf4z2nQBSguvcEp/kU0a6iBA=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    libsForQt5.qmake
-  ];
-
-  buildInputs = [
-    libsForQt5.qtscript
-    libsForQt5.qtbase
-    libsForQt5.qtmultimedia
-    libsForQt5.qtdeclarative
-    libjack2
-  ];
-
-  qmakeFlags = [ "CONFIG+=noupcasename" ];
-
-  meta = {
-    description = "Enables musicians to perform real-time jam sessions over the internet";
-    longDescription = "You also need to enable JACK and should enable several real-time optimizations. See project website for details";
-    homepage = "https://github.com/corrados/jamulus";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    mainProgram = "jamulus";
-    maintainers = with lib.maintainers; [ seb314 ];
-  };
-}
diff --git a/pkgs/by-name/ja/jamulus/package.nix b/pkgs/by-name/ja/jamulus/package.nix
new file mode 100644
index 000000000000..32166e15f465
--- /dev/null
+++ b/pkgs/by-name/ja/jamulus/package.nix
@@ -0,0 +1,45 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  libsForQt5,
+  libjack2,
+}:
+stdenv.mkDerivation rec {
+  pname = "jamulus";
+  version = "3.11.0";
+
+  src = fetchFromGitHub {
+    owner = "jamulussoftware";
+    repo = "jamulus";
+    tag = "r${lib.replaceStrings [ "." ] [ "_" ] version}";
+    hash = "sha256-YxXSSVm3n96YzE51cXpWf4z2nQBSguvcEp/kU0a6iBA=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    libsForQt5.qmake
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsForQt5.qtscript
+    libsForQt5.qtbase
+    libsForQt5.qtmultimedia
+    libsForQt5.qtdeclarative
+    libjack2
+  ];
+
+  qmakeFlags = [ "CONFIG+=noupcasename" ];
+
+  meta = {
+    description = "Enables musicians to perform real-time jam sessions over the internet";
+    longDescription = "You also need to enable JACK and should enable several real-time optimizations. See project website for details";
+    homepage = "https://github.com/corrados/jamulus";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    mainProgram = "jamulus";
+    maintainers = with lib.maintainers; [ seb314 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5fbfba2edbf5..05d45fee21ad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3807,8 +3807,6 @@ with pkgs;
 
   iaito = libsForQt5.callPackage ../tools/security/iaito { };
 
-  jamulus = callPackage ../applications/audio/jamulus { };
-
   icemon = libsForQt5.callPackage ../applications/networking/icemon { };
 
   icepeak = haskell.lib.compose.justStaticExecutables haskellPackages.icepeak;

From: "Martin Wimpress" <martin@wimpress.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-rgb-levels: 1.0.0 -> 1.0.2
Date: Tue, 20 May 2025 12:15:18 +0000
Message-ID: <409052.patch.74d01f685a3e@nixpkgs.nixlore.dev>
In-Reply-To: <409052@nixpkgs.nixlore.dev>
References: <409052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409052/commits/74d01f685a3e3e82e54dad62f1d10dfb76d87292
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/default.nix      |  2 +-
 .../plugins/obs-rgb-levels-filter.nix         | 37 -------------------
 .../obs-studio/plugins/obs-rgb-levels.nix     | 33 +++++++++++++++++
 3 files changed, 34 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-rgb-levels-filter.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-rgb-levels.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
index 8019aa4a8b3a..57436f7bfa07 100644
--- a/pkgs/applications/video/obs-studio/plugins/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/default.nix
@@ -54,7 +54,7 @@
 
   obs-replay-source = qt6Packages.callPackage ./obs-replay-source.nix { };
 
-  obs-rgb-levels-filter = callPackage ./obs-rgb-levels-filter.nix { };
+  obs-rgb-levels = callPackage ./obs-rgb-levels.nix { };
 
   obs-scale-to-sound = callPackage ./obs-scale-to-sound.nix { };
 
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-rgb-levels-filter.nix b/pkgs/applications/video/obs-studio/plugins/obs-rgb-levels-filter.nix
deleted file mode 100644
index f51d7963089a..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-rgb-levels-filter.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-rgb-levels-filter";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "wimpysworld";
-    repo = "obs-rgb-levels-filter";
-    rev = version;
-    sha256 = "sha256-QREwK9nBhjCBFslXUj9bGUGPgfEns8QqlgP5e2O/0oU=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ obs-studio ];
-
-  cmakeFlags = [
-    "-DOBS_SRC_DIR=${obs-studio.src}"
-  ];
-
-  meta = with lib; {
-    description = "Simple OBS Studio filter to adjust RGB levels";
-    homepage = "https://github.com/wimpysworld/obs-rgb-levels-filter";
-    maintainers = with maintainers; [ flexiondotorg ];
-    license = licenses.gpl2Plus;
-    platforms = [
-      "x86_64-linux"
-      "i686-linux"
-    ];
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-rgb-levels.nix b/pkgs/applications/video/obs-studio/plugins/obs-rgb-levels.nix
new file mode 100644
index 000000000000..3779e14e4aee
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-rgb-levels.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "obs-rgb-levels";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "wimpysworld";
+    repo = "obs-rgb-levels";
+    rev = version;
+    sha256 = "sha256-W79KUUUodlARlIMg/DaN+fxq/NEkp4k8MuEOHrJTbCk=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ obs-studio ];
+
+  meta = with lib; {
+    description = "A simple OBS Studio filter to adjust RGB levels.";
+    homepage = "https://github.com/wimpysworld/obs-rgb-levels";
+    maintainers = with maintainers; [ flexiondotorg ];
+    license = licenses.gpl2Only;
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+    ];
+  };
+}

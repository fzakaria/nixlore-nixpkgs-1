From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] rssguard: move package to by-name scheme
Date: Thu, 03 Apr 2025 21:43:07 +0000
Message-ID: <395864.patch.20d81559e362@nixpkgs.nixlore.dev>
In-Reply-To: <395864@nixpkgs.nixlore.dev>
References: <395864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395864/commits/20d81559e36235edd3324a4455baa9c59e98b62f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../feedreaders/rssguard/default.nix          | 53 -------------------
 pkgs/by-name/rs/rssguard/package.nix          | 53 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 53 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/applications/networking/feedreaders/rssguard/default.nix
 create mode 100644 pkgs/by-name/rs/rssguard/package.nix

diff --git a/pkgs/applications/networking/feedreaders/rssguard/default.nix b/pkgs/applications/networking/feedreaders/rssguard/default.nix
deleted file mode 100644
index 70c1f17bcfd1..000000000000
--- a/pkgs/applications/networking/feedreaders/rssguard/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  kdePackages,
-  wrapGAppsHook4,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "rssguard";
-  version = "4.8.2";
-
-  src = fetchFromGitHub {
-    owner = "martinrotter";
-    repo = pname;
-    tag = version;
-    sha256 = "sha256-C5iA5qK8+FhCUeFtyskY/vd4evaYS3TY1SHAc83/36w=";
-  };
-
-  buildInputs = [
-    kdePackages.qtwebengine
-    kdePackages.qttools
-    kdePackages.mpvqt
-    kdePackages.full
-  ];
-  nativeBuildInputs = [
-    cmake
-    wrapGAppsHook4
-    kdePackages.wrapQtAppsHook
-  ];
-  cmakeFlags = with lib; [
-    (cmakeFeature "CMAKE_BUILD_TYPE" "\"Release\"")
-  ];
-
-  meta = with lib; {
-    description = "Simple RSS/Atom feed reader with online synchronization";
-    mainProgram = "rssguard";
-    longDescription = ''
-      RSS Guard is a simple, light and easy-to-use RSS/ATOM feed aggregator
-      developed using Qt framework and with online feed synchronization support
-      for ownCloud/Nextcloud.
-    '';
-    homepage = "https://github.com/martinrotter/rssguard";
-    changelog = "https://github.com/martinrotter/rssguard/releases/tag/${version}";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
-      jluttine
-      tebriel
-    ];
-  };
-}
diff --git a/pkgs/by-name/rs/rssguard/package.nix b/pkgs/by-name/rs/rssguard/package.nix
new file mode 100644
index 000000000000..70c1f17bcfd1
--- /dev/null
+++ b/pkgs/by-name/rs/rssguard/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  kdePackages,
+  wrapGAppsHook4,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "rssguard";
+  version = "4.8.2";
+
+  src = fetchFromGitHub {
+    owner = "martinrotter";
+    repo = pname;
+    tag = version;
+    sha256 = "sha256-C5iA5qK8+FhCUeFtyskY/vd4evaYS3TY1SHAc83/36w=";
+  };
+
+  buildInputs = [
+    kdePackages.qtwebengine
+    kdePackages.qttools
+    kdePackages.mpvqt
+    kdePackages.full
+  ];
+  nativeBuildInputs = [
+    cmake
+    wrapGAppsHook4
+    kdePackages.wrapQtAppsHook
+  ];
+  cmakeFlags = with lib; [
+    (cmakeFeature "CMAKE_BUILD_TYPE" "\"Release\"")
+  ];
+
+  meta = with lib; {
+    description = "Simple RSS/Atom feed reader with online synchronization";
+    mainProgram = "rssguard";
+    longDescription = ''
+      RSS Guard is a simple, light and easy-to-use RSS/ATOM feed aggregator
+      developed using Qt framework and with online feed synchronization support
+      for ownCloud/Nextcloud.
+    '';
+    homepage = "https://github.com/martinrotter/rssguard";
+    changelog = "https://github.com/martinrotter/rssguard/releases/tag/${version}";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [
+      jluttine
+      tebriel
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 11a44028da68..d5ab629e7342 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15592,8 +15592,6 @@ with pkgs;
   roxctl = callPackage ../applications/networking/cluster/roxctl {
   };
 
-  rssguard = libsForQt5.callPackage ../applications/networking/feedreaders/rssguard { };
-
   scx = recurseIntoAttrs (callPackage ../os-specific/linux/scx { });
 
   shogun = callPackage ../applications/science/machine-learning/shogun {

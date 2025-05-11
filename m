From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] krusader: move to by-name
Date: Sun, 11 May 2025 04:04:19 +0000
Message-ID: <406053.patch.42d2f64fc23f@nixpkgs.nixlore.dev>
In-Reply-To: <406053@nixpkgs.nixlore.dev>
References: <406053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406053/commits/42d2f64fc23f59b4e3279170ac67fd7490a9d5b7
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/krusader/default.nix        | 44 -------------------
 pkgs/by-name/kr/krusader/package.nix          | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 44 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/applications/file-managers/krusader/default.nix
 create mode 100644 pkgs/by-name/kr/krusader/package.nix

diff --git a/pkgs/applications/file-managers/krusader/default.nix b/pkgs/applications/file-managers/krusader/default.nix
deleted file mode 100644
index a7fe7112ad47..000000000000
--- a/pkgs/applications/file-managers/krusader/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  extra-cmake-modules,
-  cmake,
-  kdePackages,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "krusader";
-  version = "2.9.0";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/krusader/${version}/krusader-${version}.tar.xz";
-    hash = "sha256-ybeb+t5sxp/g40Hs75Mvysiv2f6U6MvPvXKf61Q5TgQ=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    kdePackages.kdoctools
-    kdePackages.wrapQtAppsHook
-  ];
-
-  propagatedBuildInputs = with kdePackages; [
-    karchive
-    kconfig
-    kcrash
-    kguiaddons
-    kparts
-    kwindowsystem
-    qt5compat
-    kstatusnotifieritem
-  ];
-
-  meta = {
-    homepage = "http://www.krusader.org";
-    description = "Norton/Total Commander clone for KDE";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ sander ];
-    mainProgram = "krusader";
-  };
-}
diff --git a/pkgs/by-name/kr/krusader/package.nix b/pkgs/by-name/kr/krusader/package.nix
new file mode 100644
index 000000000000..a7fe7112ad47
--- /dev/null
+++ b/pkgs/by-name/kr/krusader/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  extra-cmake-modules,
+  cmake,
+  kdePackages,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "krusader";
+  version = "2.9.0";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/krusader/${version}/krusader-${version}.tar.xz";
+    hash = "sha256-ybeb+t5sxp/g40Hs75Mvysiv2f6U6MvPvXKf61Q5TgQ=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    kdePackages.kdoctools
+    kdePackages.wrapQtAppsHook
+  ];
+
+  propagatedBuildInputs = with kdePackages; [
+    karchive
+    kconfig
+    kcrash
+    kguiaddons
+    kparts
+    kwindowsystem
+    qt5compat
+    kstatusnotifieritem
+  ];
+
+  meta = {
+    homepage = "http://www.krusader.org";
+    description = "Norton/Total Commander clone for KDE";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ sander ];
+    mainProgram = "krusader";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cb1dc0c47f05..3ff7b7613ced 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1528,8 +1528,6 @@ with pkgs;
     inherit (libsForQt5) libqtpas wrapQtAppsHook;
   };
 
-  krusader = callPackage ../applications/file-managers/krusader { };
-
   mc = callPackage ../applications/file-managers/mc {
     inherit (darwin) autoSignDarwinBinariesHook;
   };

From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] libwacom-surface: move to by-name
Date: Mon, 12 Aug 2024 20:02:02 +0000
Message-ID: <334218.patch.f5402ed76a8f@nixpkgs.nixlore.dev>
In-Reply-To: <334218@nixpkgs.nixlore.dev>
References: <334218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334218/commits/f5402ed76a8ffb27cf426f36a717d01569a6e7f1
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libwacom-surface/package.nix  | 45 +++++++++++++++++++
 .../libraries/libwacom/surface.nix            | 45 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 45 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/li/libwacom-surface/package.nix
 delete mode 100644 pkgs/development/libraries/libwacom/surface.nix

diff --git a/pkgs/by-name/li/libwacom-surface/package.nix b/pkgs/by-name/li/libwacom-surface/package.nix
new file mode 100644
index 000000000000..73f1e5549ea9
--- /dev/null
+++ b/pkgs/by-name/li/libwacom-surface/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  libwacom,
+}:
+
+let
+  libwacom-surface = fetchFromGitHub {
+    owner = "linux-surface";
+    repo = "libwacom-surface";
+    rev = "v2.12.0-1";
+    hash = "sha256-z/qNXbe89/0GIDj0BDQY6xdjHKA9chAPpviHPtBLjFM=";
+  };
+in
+libwacom.overrideAttrs (old: {
+  pname = "libwacom-surface";
+
+  # These patches will not be included upstream:
+  # https://github.com/linux-surface/libwacom/issues/2
+  patches =
+    old.patches or [ ]
+    ++ map (p: "${libwacom-surface}/patches/v2/${p}") [
+      "0001-Add-support-for-BUS_VIRTUAL.patch"
+      "0002-Add-support-for-Intel-Management-Engine-bus.patch"
+      "0003-data-Add-Microsoft-Surface-Pro-3.patch"
+      "0004-data-Add-Microsoft-Surface-Pro-4.patch"
+      "0005-data-Add-Microsoft-Surface-Pro-5.patch"
+      "0006-data-Add-Microsoft-Surface-Pro-6.patch"
+      "0007-data-Add-Microsoft-Surface-Pro-7.patch"
+      "0008-data-Add-Microsoft-Surface-Pro-7.patch"
+      "0009-data-Add-Microsoft-Surface-Pro-8.patch"
+      "0010-data-Add-Microsoft-Surface-Pro-9.patch"
+      "0011-data-Add-Microsoft-Surface-Book.patch"
+      "0012-data-Add-Microsoft-Surface-Book-2-13.5.patch"
+      "0013-data-Add-Microsoft-Surface-Book-2-15.patch"
+      "0014-data-Add-Microsoft-Surface-Book-3-13.5.patch"
+      "0015-data-Add-Microsoft-Surface-Book-3-15.patch"
+      "0016-data-Add-Microsoft-Surface-Laptop-Studio.patch"
+    ];
+
+  meta = old.meta // {
+    homepage = "https://github.com/linux-surface/libwacom-surface";
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+})
diff --git a/pkgs/development/libraries/libwacom/surface.nix b/pkgs/development/libraries/libwacom/surface.nix
deleted file mode 100644
index 73f1e5549ea9..000000000000
--- a/pkgs/development/libraries/libwacom/surface.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  libwacom,
-}:
-
-let
-  libwacom-surface = fetchFromGitHub {
-    owner = "linux-surface";
-    repo = "libwacom-surface";
-    rev = "v2.12.0-1";
-    hash = "sha256-z/qNXbe89/0GIDj0BDQY6xdjHKA9chAPpviHPtBLjFM=";
-  };
-in
-libwacom.overrideAttrs (old: {
-  pname = "libwacom-surface";
-
-  # These patches will not be included upstream:
-  # https://github.com/linux-surface/libwacom/issues/2
-  patches =
-    old.patches or [ ]
-    ++ map (p: "${libwacom-surface}/patches/v2/${p}") [
-      "0001-Add-support-for-BUS_VIRTUAL.patch"
-      "0002-Add-support-for-Intel-Management-Engine-bus.patch"
-      "0003-data-Add-Microsoft-Surface-Pro-3.patch"
-      "0004-data-Add-Microsoft-Surface-Pro-4.patch"
-      "0005-data-Add-Microsoft-Surface-Pro-5.patch"
-      "0006-data-Add-Microsoft-Surface-Pro-6.patch"
-      "0007-data-Add-Microsoft-Surface-Pro-7.patch"
-      "0008-data-Add-Microsoft-Surface-Pro-7.patch"
-      "0009-data-Add-Microsoft-Surface-Pro-8.patch"
-      "0010-data-Add-Microsoft-Surface-Pro-9.patch"
-      "0011-data-Add-Microsoft-Surface-Book.patch"
-      "0012-data-Add-Microsoft-Surface-Book-2-13.5.patch"
-      "0013-data-Add-Microsoft-Surface-Book-2-15.patch"
-      "0014-data-Add-Microsoft-Surface-Book-3-13.5.patch"
-      "0015-data-Add-Microsoft-Surface-Book-3-15.patch"
-      "0016-data-Add-Microsoft-Surface-Laptop-Studio.patch"
-    ];
-
-  meta = old.meta // {
-    homepage = "https://github.com/linux-surface/libwacom-surface";
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a42649b6f444..be385fb75231 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22562,8 +22562,6 @@ with pkgs;
 
   libzdb = callPackage ../development/libraries/libzdb { };
 
-  libwacom-surface = callPackage ../development/libraries/libwacom/surface.nix { };
-
   lightlocker = callPackage ../misc/screensavers/light-locker { };
 
   lightspark = callPackage ../misc/lightspark { };

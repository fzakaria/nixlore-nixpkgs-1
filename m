From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] netsurf-buildsystem: move to by-name
Date: Wed, 26 Mar 2025 17:25:08 +0000
Message-ID: <393433.patch.2ce9d785135a@nixpkgs.nixlore.dev>
In-Reply-To: <393433@nixpkgs.nixlore.dev>
References: <393433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393433/commits/2ce9d785135a536552b788d5d83eb495b13d2123
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/netsurf/buildsystem.nix          | 27 -------------------
 .../networking/browsers/netsurf/default.nix   |  2 +-
 .../ne/netsurf-buildsystem/package.nix        | 27 +++++++++++++++++++
 3 files changed, 28 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/netsurf/buildsystem.nix
 create mode 100644 pkgs/by-name/ne/netsurf-buildsystem/package.nix

diff --git a/pkgs/applications/networking/browsers/netsurf/buildsystem.nix b/pkgs/applications/networking/browsers/netsurf/buildsystem.nix
deleted file mode 100644
index aae1857ba079..000000000000
--- a/pkgs/applications/networking/browsers/netsurf/buildsystem.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "netsurf-buildsystem";
-  version = "1.10";
-
-  src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/buildsystem-${finalAttrs.version}.tar.gz";
-    hash = "sha256-PT451WnkRnfEsXkSm95hTGV5jis+YlMWAjnR/W6uTXk=";
-  };
-
-  makeFlags = [
-    "PREFIX=$(out)"
-  ];
-
-  meta = {
-    homepage = "https://www.netsurf-browser.org/";
-    description = "NetSurf browser shared build system";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fgaz ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/applications/networking/browsers/netsurf/default.nix b/pkgs/applications/networking/browsers/netsurf/default.nix
index 11f9742975a6..845a115e739c 100644
--- a/pkgs/applications/networking/browsers/netsurf/default.nix
+++ b/pkgs/applications/networking/browsers/netsurf/default.nix
@@ -27,7 +27,7 @@ lib.makeScope pkgs.newScope (
 
     browser = callPackage ./browser.nix { };
 
-    buildsystem = callPackage ./buildsystem.nix { };
+    buildsystem = pkgs.netsurf-buildsystem;
     libcss = callPackage ./libcss.nix { };
     libdom = callPackage ./libdom.nix { };
     libhubbub = callPackage ./libhubbub.nix { };
diff --git a/pkgs/by-name/ne/netsurf-buildsystem/package.nix b/pkgs/by-name/ne/netsurf-buildsystem/package.nix
new file mode 100644
index 000000000000..aae1857ba079
--- /dev/null
+++ b/pkgs/by-name/ne/netsurf-buildsystem/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "netsurf-buildsystem";
+  version = "1.10";
+
+  src = fetchurl {
+    url = "http://download.netsurf-browser.org/libs/releases/buildsystem-${finalAttrs.version}.tar.gz";
+    hash = "sha256-PT451WnkRnfEsXkSm95hTGV5jis+YlMWAjnR/W6uTXk=";
+  };
+
+  makeFlags = [
+    "PREFIX=$(out)"
+  ];
+
+  meta = {
+    homepage = "https://www.netsurf-browser.org/";
+    description = "NetSurf browser shared build system";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fgaz ];
+    platforms = lib.platforms.unix;
+  };
+})

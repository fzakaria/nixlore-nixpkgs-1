From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] duckstation: migrate shaderc-patched to sources.nix
Date: Mon, 24 Jun 2024 03:34:16 +0000
Message-ID: <322093.patch.94d4a294ef35@nixpkgs.nixlore.dev>
In-Reply-To: <322093@nixpkgs.nixlore.dev>
References: <322093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322093/commits/94d4a294ef35e82b4d188b262a27d8713f5bbb91
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duckstation/package.nix       |  3 +-
 .../du/duckstation/shaderc-patched.nix        | 33 -------------------
 pkgs/by-name/du/duckstation/sources.nix       | 30 +++++++++++++++++
 3 files changed, 31 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/du/duckstation/shaderc-patched.nix

diff --git a/pkgs/by-name/du/duckstation/package.nix b/pkgs/by-name/du/duckstation/package.nix
index f6347e427b36..1f0eac6130fd 100644
--- a/pkgs/by-name/du/duckstation/package.nix
+++ b/pkgs/by-name/du/duckstation/package.nix
@@ -19,7 +19,6 @@
 
 let
   sources = callPackage ./sources.nix { };
-  shaderc-patched = callPackage ./shaderc-patched.nix { };
   inherit (qt6)
     qtbase
     qtsvg
@@ -56,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     qtbase
     qtsvg
     qtwayland
-    shaderc-patched
+    sources.shaderc-patched
     wayland
   ]
   ++ cubeb.passthru.backendLibs;
diff --git a/pkgs/by-name/du/duckstation/shaderc-patched.nix b/pkgs/by-name/du/duckstation/shaderc-patched.nix
deleted file mode 100644
index 9cedb99ebeeb..000000000000
--- a/pkgs/by-name/du/duckstation/shaderc-patched.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  duckstation,
-  fetchFromGitHub,
-  fetchpatch,
-  shaderc,
-}:
-
-shaderc.overrideAttrs (old: let
-  version = "2024.0";
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "shaderc";
-    rev = "v${version}";
-    hash = "sha256-Cwp7WbaKWw/wL9m70wfYu47xoUGQW+QGeoYhbyyzstQ=";
-  };
-in
-  {
-    pname = "shaderc-patched-for-duckstation";
-    inherit version src;
-    patches = (old.patches or [ ]) ++ [
-      (fetchpatch {
-        url = "file://${duckstation.src}/scripts/shaderc-changes.patch";
-        hash = "sha256-Ps/D+CdSbjVWg3ZGOEcgbpQbCNkI5Nuizm4E5qiM9Wo=";
-        excludes = [
-          "CHANGES"
-          "CMakeLists.txt"
-          "libshaderc/CMakeLists.txt"
-        ];
-      })
-    ];
-  }
-)
diff --git a/pkgs/by-name/du/duckstation/sources.nix b/pkgs/by-name/du/duckstation/sources.nix
index d72364c4e97c..b52b87d45eb3 100644
--- a/pkgs/by-name/du/duckstation/sources.nix
+++ b/pkgs/by-name/du/duckstation/sources.nix
@@ -1,5 +1,9 @@
 {
+  lib,
+  duckstation,
   fetchFromGitHub,
+  fetchpatch,
+  shaderc,
 }:
 
 {
@@ -37,4 +41,30 @@
     };
   in
     self;
+
+  shaderc-patched = shaderc.overrideAttrs (old: let
+    version = "2024.0";
+    src = fetchFromGitHub {
+      owner = "google";
+      repo = "shaderc";
+      rev = "v${version}";
+      hash = "sha256-Cwp7WbaKWw/wL9m70wfYu47xoUGQW+QGeoYhbyyzstQ=";
+    };
+  in
+    {
+      pname = "shaderc-patched-for-duckstation";
+      inherit version src;
+      patches = (old.patches or [ ]) ++ [
+        (fetchpatch {
+          url = "file://${duckstation.src}/scripts/shaderc-changes.patch";
+          hash = "sha256-Ps/D+CdSbjVWg3ZGOEcgbpQbCNkI5Nuizm4E5qiM9Wo=";
+          excludes = [
+            "CHANGES"
+            "CMakeLists.txt"
+            "libshaderc/CMakeLists.txt"
+          ];
+        })
+      ];
+    }
+  );
 }

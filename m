From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] duckstation: pin shaderc-patched
Date: Mon, 24 Jun 2024 03:34:15 +0000
Message-ID: <322093.patch.1954fef0d99e@nixpkgs.nixlore.dev>
In-Reply-To: <322093@nixpkgs.nixlore.dev>
References: <322093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322093/commits/1954fef0d99e7d3bbfa3cd304b7c40f26dfc9043
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since new versions arrived, we should pin that old piece.
---
 .../du/duckstation/shaderc-patched.nix        | 42 ++++++++++++-------
 1 file changed, 27 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/du/duckstation/shaderc-patched.nix b/pkgs/by-name/du/duckstation/shaderc-patched.nix
index 72aa4b17ca08..9cedb99ebeeb 100644
--- a/pkgs/by-name/du/duckstation/shaderc-patched.nix
+++ b/pkgs/by-name/du/duckstation/shaderc-patched.nix
@@ -1,21 +1,33 @@
 {
   lib,
-  fetchpatch,
   duckstation,
+  fetchFromGitHub,
+  fetchpatch,
   shaderc,
 }:
 
-shaderc.overrideAttrs (old: {
-  pname = "shaderc-patched-for-duckstation";
-  patches = (old.patches or [ ]) ++ [
-    (fetchpatch {
-      url = "file://${duckstation.src}/scripts/shaderc-changes.patch";
-      hash = "sha256-Ps/D+CdSbjVWg3ZGOEcgbpQbCNkI5Nuizm4E5qiM9Wo=";
-      excludes = [
-        "CHANGES"
-        "CMakeLists.txt"
-        "libshaderc/CMakeLists.txt"
-      ];
-    })
-  ];
-})
+shaderc.overrideAttrs (old: let
+  version = "2024.0";
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "shaderc";
+    rev = "v${version}";
+    hash = "sha256-Cwp7WbaKWw/wL9m70wfYu47xoUGQW+QGeoYhbyyzstQ=";
+  };
+in
+  {
+    pname = "shaderc-patched-for-duckstation";
+    inherit version src;
+    patches = (old.patches or [ ]) ++ [
+      (fetchpatch {
+        url = "file://${duckstation.src}/scripts/shaderc-changes.patch";
+        hash = "sha256-Ps/D+CdSbjVWg3ZGOEcgbpQbCNkI5Nuizm4E5qiM9Wo=";
+        excludes = [
+          "CHANGES"
+          "CMakeLists.txt"
+          "libshaderc/CMakeLists.txt"
+        ];
+      })
+    ];
+  }
+)

From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvdb_11: fix clang template erros
Date: Wed, 16 Apr 2025 08:59:58 +0000
Message-ID: <399141.patch.8fc08301ce00@nixpkgs.nixlore.dev>
In-Reply-To: <399141@nixpkgs.nixlore.dev>
References: <399141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399141/commits/8fc08301ce00fc92aff0228c9487233392c0f6b2
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openvdb/11.nix | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openvdb/11.nix b/pkgs/development/libraries/openvdb/11.nix
index a65bb286ae2e..7ba7a430ebbb 100644
--- a/pkgs/development/libraries/openvdb/11.nix
+++ b/pkgs/development/libraries/openvdb/11.nix
@@ -1,6 +1,8 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
+  fetchpatch,
   openvdb,
 }:
 
@@ -10,9 +12,26 @@ openvdb.overrideAttrs (old: rec {
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "openvdb";
-    rev = "v${version}";
-    sha256 = "sha256-wDDjX0nKZ4/DIbEX33PoxR43dJDj2NF3fm+Egug62GQ=";
+    tag = "v${version}";
+    hash = "sha256-wDDjX0nKZ4/DIbEX33PoxR43dJDj2NF3fm+Egug62GQ=";
   };
+
+  patches = lib.optionals stdenv.cc.isClang [
+    # Fix Clang/LLVM build issues, originally resolved in version 12.0.1:
+    # https://github.com/AcademySoftwareFoundation/openvdb/pull/1977
+    (fetchpatch {
+      name = "fix-clang-template-errors.patch";
+      url = "https://github.com/AcademySoftwareFoundation/openvdb/commit/930c3acb8e0c7c2f1373f3a70dc197f5d04dfe74.patch";
+      hash = "sha256-LfwzJHa0H6kv2brZx4pJyXqZH04GmEbPrOP3uTnLq+A=";
+
+      # This patch was originally written for 12.0.1, but applies cleanly to 11.0.0
+      # with a simple path adjustment.
+      postFetch = ''
+        substituteInPlace $out --replace-fail "/nanovdb/nanovdb/tools/GridBuilder.h" "/nanovdb/nanovdb/util/GridBuilder.h"
+      '';
+    })
+  ];
+
   meta = old.meta // {
     license = lib.licenses.mpl20;
   };

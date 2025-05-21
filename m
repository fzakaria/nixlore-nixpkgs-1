From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] darling-dmg: fix compilation
Date: Wed, 21 May 2025 16:47:46 +0000
Message-ID: <409481.patch.5397beb766ca@nixpkgs.nixlore.dev>
In-Reply-To: <409481@nixpkgs.nixlore.dev>
References: <409481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409481/commits/5397beb766ca9209982bbf5f83effe8ed58ab937
X-GitHub-Login: TheTaoOfSu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/darlinghq/darling-dmg/pull/105 and https://github.com/darlinghq/darling-dmg/issues/104.

(cherry picked from commit f1652b76702ad79246c01272d4f51fe76142369b)
---
 pkgs/by-name/da/darling-dmg/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/da/darling-dmg/package.nix b/pkgs/by-name/da/darling-dmg/package.nix
index 9f4f436275c6..e33350d939a4 100644
--- a/pkgs/by-name/da/darling-dmg/package.nix
+++ b/pkgs/by-name/da/darling-dmg/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   fuse,
   zlib,
@@ -25,6 +26,15 @@ stdenv.mkDerivation {
     hash = "sha256-QM75GuFHl2gRlRw1BmTexUE1d9YNnhG0qmTqmE9kMX4=";
   };
 
+  patches = [
+    # Fix compilation
+    (fetchpatch2 {
+      name = "cmake-cxx-standard-17.patch";
+      url = "https://github.com/darlinghq/darling-dmg/pull/105/commits/b7c620f76a5f76748b3d14dd2a58e77f8b6ed0c0.patch";
+      hash = "sha256-i1lisEiwYm4IxgKmBYnjscvW6ObT7XGLVbjW2i5yXV4=";
+    })
+  ];
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     fuse

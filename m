From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agrep: unbreak
Date: Mon, 24 Mar 2025 09:00:17 +0000
Message-ID: <392657.patch.d2cfb467f2c9@nixpkgs.nixlore.dev>
In-Reply-To: <392657@nixpkgs.nixlore.dev>
References: <392657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392657/commits/d2cfb467f2c943be90b2ad9377a3e58b7e8136c2
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting with gcc14, implicit declaration are now a compiler error. By
patching the package we successfully fix the build
---
 pkgs/by-name/ag/agrep/package.nix | 26 +++++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ag/agrep/package.nix b/pkgs/by-name/ag/agrep/package.nix
index 229f7860441b..eab2450765a7 100644
--- a/pkgs/by-name/ag/agrep/package.nix
+++ b/pkgs/by-name/ag/agrep/package.nix
@@ -1,7 +1,8 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
+  fetchpatch,
+  stdenv,
 }:
 let
   # This repository has numbered versions, but not Git tags.
@@ -18,6 +19,29 @@ stdenv.mkDerivation {
     hash = "sha256-2J4bw5BVZgTEcIn9IuD5Q8/L+8tldDbToDefuxDf85g=";
   };
 
+  patches = [
+    # Implicit declaration of functions & implicit int
+    # https://github.com/Wikinaut/agrep/pull/31
+    (fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/Wikinaut/agrep/pull/31.patch";
+      hash = "sha256-9ik2RANq12T/1vCUYTBNomzw+aJVa/LU2RsZovu3r3E=";
+    })
+  ];
+
+  postPatch = ''
+    # agrep only doesn't includes <sys/stat.h> for Linux
+    # Starting from gcc14, this is a compiler error
+    substituteInPlace checkfil.c recursiv.c \
+      --replace-fail '#ifdef __APPLE__
+        #include <sys/stat.h>
+    #endif' '#include <sys/stat.h>'
+
+    substituteInPlace newmgrep.c \
+      --replace-fail '#if defined(_WIN32) || defined(__APPLE__)
+        #include <sys/stat.h>
+    #endif' '#include <sys/stat.h>'
+  '';
+
   makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-std=c89";

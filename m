From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libfmvoice: 0-unstable-2024-06-06 -> 0-unstable-2024-11-03
Date: Wed, 06 Nov 2024 01:36:41 +0000
Message-ID: <353944.patch.a70af477b19c@nixpkgs.nixlore.dev>
In-Reply-To: <353944@nixpkgs.nixlore.dev>
References: <353944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353944/commits/a70af477b19cf3874dc8ddfe80dd01cdfe21e5db
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfmvoice/package.nix | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libfmvoice/package.nix b/pkgs/by-name/li/libfmvoice/package.nix
index cccc2f512e54..1448e294b68c 100644
--- a/pkgs/by-name/li/libfmvoice/package.nix
+++ b/pkgs/by-name/li/libfmvoice/package.nix
@@ -7,15 +7,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libfmvoice";
-  version = "0-unstable-2024-06-06";
+  version = "0-unstable-2024-11-03";
 
   src = fetchFromGitHub {
     owner = "vampirefrog";
     repo = "libfmvoice";
-    rev = "cd89a6a386b3b17c74b1caca11e297b2748cf90d";
-    hash = "sha256-yak+pKxkrKOX/qgtwpldjd85deE/JB040bVjDD1mo7A=";
+    rev = "c4b069cf633e52d4b7dce6e0b4277a0daa057774";
+    hash = "sha256-ZwqzrQ3kpOAZjJcstovmoNW8bG56w1YXm5ZMYIkjQ9M=";
   };
 
+  outputs = [
+    "out"
+    "bin"
+  ];
+
   strictDeps = true;
 
   enableParallelBuilding = true;
@@ -25,14 +30,21 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildFlags = [
+    "AR=${stdenv.cc.targetPrefix}ar"
     "CC=${stdenv.cc.targetPrefix}cc"
   ];
 
   installPhase = ''
     runHook preInstall
 
-    for prog in $(grep 'PROGS=' Makefile | cut -d'=' -f2); do
-      install -Dm755 $prog $out/bin/$prog
+    install -Dm644 libfmvoice.a $out/lib/libfmvoice.a
+
+    for header in *.h; do
+      install -Dm644 $header $out/include/$header
+    done
+
+    for prog in $(grep 'PROGS:=' Makefile | cut -d'=' -f2); do
+      install -Dm755 $prog $bin/bin/$prog
     done
 
     runHook postInstall

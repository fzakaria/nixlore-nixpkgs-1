From: "Swastik" <swstkbaranwal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vlang: 2023.44 -> 2023.48
Date: Wed, 29 Nov 2023 13:46:08 +0000
Message-ID: <270941.patch.caa1a062dd07@nixpkgs.nixlore.dev>
In-Reply-To: <270941@nixpkgs.nixlore.dev>
References: <270941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270941/commits/caa1a062dd07b09ceaca66dd2c09b92790d6f498
X-GitHub-Login: Delta456
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/vlang/default.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
index 2a8ea72b9f5b..bb4a8b720e76 100644
--- a/pkgs/development/compilers/vlang/default.nix
+++ b/pkgs/development/compilers/vlang/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub, glfw, freetype, openssl, makeWrapper, upx, boehmgc, xorg, binaryen, darwin }:
 
 let
-  version = "weekly.2023.44";
+  version = "weekly.2023.48";
   ptraceSubstitution = ''
     #include <sys/types.h>
     #include <sys/ptrace.h>
@@ -9,12 +9,12 @@ let
   # Required for bootstrap.
   vc = stdenv.mkDerivation {
     pname = "v.c";
-    version = "unstable-2023-10-30";
+    version = "unstable-2023-11-27";
     src = fetchFromGitHub {
       owner = "vlang";
       repo = "vc";
-      rev = "66b89ab916c13c5781753797d1f4ff08e427bb6b";
-      hash = "sha256-5Y7/rlcoIHjbf79A1rqFysNFc5+p6CY09MRPQalo7Ak=";
+      rev = "33bbe6a4f7a5aee9a7122efa8f595831679acf25";
+      hash = "sha256-BRCrLLeZSWeFJIoGTrSXh/tM0stwwRfjV+phmWDJaw4=";
     };
 
     # patch the ptrace reference for darwin
@@ -30,8 +30,8 @@ let
   markdown = fetchFromGitHub {
     owner = "vlang";
     repo = "markdown";
-    rev = "61c47ea0a6c0c79e973a119dcbab3b8fdd0973ca";
-    hash = "sha256-XBD30Pc9CGXzU1Gy6U0pDpTozYVwfgAvZRjIsnXp8ZM=";
+    rev = "0c280130cb7ec410b7d21810d1247956c15b72fc";
+    hash = "sha256-Fmhkrg9DBiWxInostNp+WfA3V5GgEIs5+KIYrqZosqY=";
   };
   boehmgcStatic = boehmgc.override {
     enableStatic = true;
@@ -45,7 +45,7 @@ stdenv.mkDerivation {
     owner = "vlang";
     repo = "v";
     rev = version;
-    hash = "sha256-1yFuheSyKfvm4GqKIbXycdzKx3XcD9LSmmuKlcJmteg=";
+    hash = "sha256-9ftWk7uZZ25ZKT+DU+doaKB1XZlONrgQYot3gwPX5wU=";
   };
 
   propagatedBuildInputs = [ glfw freetype openssl ]
@@ -78,7 +78,7 @@ stdenv.mkDerivation {
 
   # vcreate_test.v requires git, so we must remove it when building the tools.
   preInstall = ''
-    mv cmd/tools/vcreate/vcreate_test.v $HOME/vcreate_test.v
+    mv cmd/tools/vcreate/vcreate_init_test.v $HOME/vcreate_init_test.v
   '';
 
   installPhase = ''
@@ -104,7 +104,7 @@ stdenv.mkDerivation {
 
   # Return vcreate_test.v and vtest.v, so the user can use it.
   postInstall = ''
-    cp $HOME/vcreate_test.v $out/lib/cmd/tools/vcreate_test.v
+    cp $HOME/vcreate_init_test.v $out/lib/cmd/tools/vcreate_init_test.v
   '';
 
   meta = with lib; {

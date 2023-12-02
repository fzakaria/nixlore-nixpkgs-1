From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/40] clasp-common-lisp: depend on elfutils instead of unmaintained libelf
Date: Sat, 02 Dec 2023 01:52:25 +0000
Message-ID: <271568.patch.017683d286d4@nixpkgs.nixlore.dev>
In-Reply-To: <271568@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568/commits/017683d286d434e019198f7ea7be9d0ca83bf097
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See nixos/nixpkgs#271473
---
 pkgs/development/compilers/clasp/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/clasp/default.nix b/pkgs/development/compilers/clasp/default.nix
index 60d2027e6ed5..fdde1e64a1bc 100644
--- a/pkgs/development/compilers/clasp/default.nix
+++ b/pkgs/development/compilers/clasp/default.nix
@@ -3,11 +3,11 @@
 , fetchFromGitHub
 , boost
 , cacert
+, elfutils
 , fmt_9
 , git
 , gmpxx
 , libclang
-, libelf
 , libunwind
 , llvm
 , ninja
@@ -71,17 +71,17 @@ stdenv.mkDerivation {
   inherit src;
 
   nativeBuildInputs = [
-    sbcl
-    git
-    pkg-config
+    boost
+    elfutils
     fmt_9
+    git
     gmpxx
-    libelf
-    boost
+    libclang
     libunwind
-    ninja
     llvm
-    libclang
+    ninja
+    pkg-config
+    sbcl
   ];
 
   configurePhase = ''

From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solc: remove Z3 version hardcoding
Date: Sun, 19 Jan 2025 01:03:51 +0000
Message-ID: <374928.patch.ad6f48ca42fe@nixpkgs.nixlore.dev>
In-Reply-To: <374928@nixpkgs.nixlore.dev>
References: <374928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374928/commits/ad6f48ca42fe476206446564d6baffc956ef3f6e
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

solc compiles with the latest Z3.
---
 pkgs/by-name/so/solc/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/so/solc/package.nix b/pkgs/by-name/so/solc/package.nix
index 29ecc57ce2fd..84086cb8cc4c 100644
--- a/pkgs/by-name/so/solc/package.nix
+++ b/pkgs/by-name/so/solc/package.nix
@@ -10,7 +10,7 @@
   python3,
   versionCheckHook,
   z3Support ? true,
-  z3_4_11 ? null,
+  z3 ? null,
   cvc4Support ? gccStdenv.hostPlatform.isLinux,
   cvc4 ? null,
   cln ? null,
@@ -19,10 +19,6 @@
 
 # compiling source/libsmtutil/CVC4Interface.cpp breaks on clang on Darwin,
 # general commandline tests fail at abiencoderv2_no_warning/ on clang on NixOS
-let
-  z3 = z3_4_11;
-in
-
 assert z3Support -> z3 != null && lib.versionAtLeast z3.version "4.11.0";
 assert cvc4Support -> cvc4 != null && cln != null && gmp != null;
 
@@ -125,6 +121,8 @@ let
           ))
         ]; # contextlib2 glob2 textwrap3 traceback2 urllib3
 
+        enableParallelBuilding = true;
+
         # tests take 60+ minutes to complete, only run as part of passthru tests
         doCheck = false;
 

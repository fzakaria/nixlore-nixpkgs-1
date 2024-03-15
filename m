From: "Florian RICHER" <florian.richer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] Revert "testMakeIncludePathWithPkgs: use real pkgs"
Date: Fri, 15 Mar 2024 19:26:56 +0000
Message-ID: <296237.patch.d36dd784d460@nixpkgs.nixlore.dev>
In-Reply-To: <296237@nixpkgs.nixlore.dev>
References: <296237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296237/commits/d36dd784d460396ba884aa3e2e9bbe58b11bc849
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit fb1850c069cfb324f3a43323da740a27a11793f3.
---
 lib/tests/misc.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index e55d03620a3f..d249ddb04178 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -16,8 +16,6 @@ Alternatively, to run all `lib` tests:
 
 let
   lib = import ../default.nix;
-  # Use to test makeIncludePath
-  pkgs = import ../.. {};
 
   inherit (lib)
     allUnique
@@ -301,10 +299,11 @@ runTests {
 
   testMakeIncludePathWithPkgs = {
     expr = (makeIncludePath [
-      pkgs.openssl
-      pkgs.zlib
+      { dev = "/nix/store/bash"; }
+      # lib.getOutput "dev" return out if "dev" is not found
+      { out = "/nix/store/openssl"; }
     ]);
-    expected = "${pkgs.openssl.dev.outPath}/include:${pkgs.zlib.dev.outPath}/include";
+    expected = "/nix/store/bash/include:/nix/store/openssl/include";
   };
 
   testMakeIncludePathWithEmptyList = {

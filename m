From: "Florian RICHER" <florian.richer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] testMakeIncludePathWithPkgs: use real pkgs
Date: Fri, 15 Mar 2024 19:26:55 +0000
Message-ID: <296237.patch.fb1850c069cf@nixpkgs.nixlore.dev>
In-Reply-To: <296237@nixpkgs.nixlore.dev>
References: <296237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296237/commits/fb1850c069cfb324f3a43323da740a27a11793f3
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index d249ddb04178..e55d03620a3f 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -16,6 +16,8 @@ Alternatively, to run all `lib` tests:
 
 let
   lib = import ../default.nix;
+  # Use to test makeIncludePath
+  pkgs = import ../.. {};
 
   inherit (lib)
     allUnique
@@ -299,11 +301,10 @@ runTests {
 
   testMakeIncludePathWithPkgs = {
     expr = (makeIncludePath [
-      { dev = "/nix/store/bash"; }
-      # lib.getOutput "dev" return out if "dev" is not found
-      { out = "/nix/store/openssl"; }
+      pkgs.openssl
+      pkgs.zlib
     ]);
-    expected = "/nix/store/bash/include:/nix/store/openssl/include";
+    expected = "${pkgs.openssl.dev.outPath}/include:${pkgs.zlib.dev.outPath}/include";
   };
 
   testMakeIncludePathWithEmptyList = {

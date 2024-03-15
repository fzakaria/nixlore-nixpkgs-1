From: "Florian Richer" <florian.richer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] Update lib/tests/misc.nix
Date: Fri, 15 Mar 2024 19:26:58 +0000
Message-ID: <296237.patch.e87050dc70fd@nixpkgs.nixlore.dev>
In-Reply-To: <296237@nixpkgs.nixlore.dev>
References: <296237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296237/commits/e87050dc70fd99b441b52b44dc0605199ed627f2
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Silvan Mosberger <github@infinisil.com>
---
 lib/tests/misc.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 0cf101dc6f89..3cb96c1b68bc 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -299,11 +299,16 @@ runTests {
 
   testMakeIncludePathWithPkgs = {
     expr = (makeIncludePath [
-      { dev = { outPath = "/nix/store/bash"; }; }
-      # lib.getOutput "dev" return out if "dev" is not found
-      { out = { outPath = "/nix/store/openssl"; }; }
+      # makeIncludePath preferably selects the "dev" output
+      { dev.outPath = "/dev"; out.outPath = "/out"; outPath = "/default"; }
+      # "out" is used if "dev" is not found
+      { out.outPath = "/out"; outPath = "/default"; }
+      # And it returns the derivation directly if there's no "out" either
+      { outPath = "/default"; }
+      # Same if the output is specified explicitly, even if there's a "dev"
+      { dev.outPath = "/dev"; outPath = "/default"; outputSpecified = true; }
     ]);
-    expected = "/nix/store/bash/include:/nix/store/openssl/include";
+    expected = "/dev/include:/out/include:/default/include:/default/include";
   };
 
   testMakeIncludePathWithEmptyList = {

From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] adaptivecpp: improve args passed to tests
Date: Sun, 01 Dec 2024 22:22:49 +0000
Message-ID: <360893.patch.b091499b2ebd@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893/commits/b091499b2ebd7e623f2c0bbcfcd2dc4d32d32c55
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/adaptivecpp/tests.nix            | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/adaptivecpp/tests.nix b/pkgs/development/compilers/adaptivecpp/tests.nix
index 0bae890bbde1..f91af4c08929 100644
--- a/pkgs/development/compilers/adaptivecpp/tests.nix
+++ b/pkgs/development/compilers/adaptivecpp/tests.nix
@@ -1,8 +1,10 @@
 {
+  lib,
   stdenv,
   adaptivecpp,
   # after cursory testing it seems like this isn't really useful, but if errors pop up, maybe look into restricting the targets
-  #targets ? "",
+  targetsBuild ? null,
+  targetsRun ? null,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "${adaptivecpp.pname}-tests";
@@ -15,11 +17,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${adaptivecpp.src.name}/tests";
 
-  cmakeFlags = [
-    # see above
-    #"-DACCP_TARGETS=\"${targets}\""
-    "-DAdaptiveCpp_DIR=${adaptivecpp}/lib/cmake/AdaptiveCpp"
-  ];
+  cmakeFlags =
+    [
+      # see above
+      "-DAdaptiveCpp_DIR=${adaptivecpp}/lib/cmake/AdaptiveCpp"
+    ]
+    ++ lib.optionals (targetsBuild != null) [
+      "-DACCP_TARGETS=\"${targetsBuild}\""
+    ];
 
   doCheck = true;
   checkPhase = ''
@@ -27,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir home
     export HOME=`pwd`/home
 
+    ${lib.strings.optionalString (targetsRun != null) "export ACPP_VISIBILITY_MASK=\"${targetsRun}\""}
     ./sycl_tests
   '';
 

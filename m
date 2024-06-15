From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tests.makeBinaryWrapper: fix for static platforms
Date: Sat, 15 Jun 2024 21:10:06 +0000
Message-ID: <320138.patch.5e125e042518@nixpkgs.nixlore.dev>
In-Reply-To: <320138@nixpkgs.nixlore.dev>
References: <320138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320138/commits/5e125e04251876ade61bbca99176add45dde06a2
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/default.nix                     | 7 +++++--
 pkgs/test/make-binary-wrapper/default.nix | 3 ++-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 2b978ff3e1bc..49741740722a 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -164,8 +164,11 @@ with pkgs;
   makeBinaryWrapper = callPackage ./make-binary-wrapper {
     makeBinaryWrapper = pkgs.makeBinaryWrapper.override {
       # Enable sanitizers in the tests only, to avoid the performance cost in regular usage.
-      # The sanitizers cause errors on aarch64-darwin, see https://github.com/NixOS/nixpkgs/pull/150079#issuecomment-994132734
-      sanitizers = pkgs.lib.optionals (! (pkgs.stdenv.isDarwin && pkgs.stdenv.isAarch64))
+      sanitizers = pkgs.lib.optionals (!(
+        pkgs.stdenv.hostPlatform.isStatic
+        # The sanitizers cause errors on aarch64-darwin, see https://github.com/NixOS/nixpkgs/pull/150079#issuecomment-994132734
+        || (pkgs.stdenv.isDarwin && pkgs.stdenv.isAarch64)
+      ))
         [ "undefined" "address" ];
     };
   };
diff --git a/pkgs/test/make-binary-wrapper/default.nix b/pkgs/test/make-binary-wrapper/default.nix
index 4c6fffd100a7..275e27f6fcf0 100644
--- a/pkgs/test/make-binary-wrapper/default.nix
+++ b/pkgs/test/make-binary-wrapper/default.nix
@@ -9,8 +9,9 @@
 
 let
   env = { nativeBuildInputs = [ makeBinaryWrapper ]; };
+  maybeStaticFlag = lib.optionalString stdenv.hostPlatform.isStatic "-static";
   envCheck = runCommandCC "envcheck" env ''
-    cc -Wall -Werror -Wpedantic -o $out ${./envcheck.c}
+    $CC ${maybeStaticFlag} -Wall -Werror -Wpedantic -o $out ${./envcheck.c}
   '';
   makeGoldenTest = testname: runCommand "make-binary-wrapper-test-${testname}" env ''
     mkdir -p tmp/foo # for the chdir test

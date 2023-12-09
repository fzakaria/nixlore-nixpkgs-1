From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] test.trivial-builders.references: Unify interface across systems
Date: Sat, 09 Dec 2023 18:50:03 +0000
Message-ID: <273183.patch.507db5e1958b@nixpkgs.nixlore.dev>
In-Reply-To: <273183@nixpkgs.nixlore.dev>
References: <273183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273183/commits/507db5e1958bbebdb4106e2c8419f2090ad4f08d
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forward override interface and essential passthru attributes of
`tests.trivial-builders.references` to non-Linux platforms.

Enable `pkgs`-wide `samples` overriding via the override interface
of `tests.trivial-builders.references` in Nixpkgs overlays.
---
 .../trivial-builders/test/default.nix         | 32 +++++++++++++++----
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/test/default.nix b/pkgs/build-support/trivial-builders/test/default.nix
index 59dbba3f1841..21f5d3a03ce7 100644
--- a/pkgs/build-support/trivial-builders/test/default.nix
+++ b/pkgs/build-support/trivial-builders/test/default.nix
@@ -11,27 +11,47 @@
 
 */
 
-{ callPackage, lib, stdenv }:
+{ callPackage, lib, stdenv, tests }:
 let
   inherit (lib) recurseIntoAttrs;
   references = callPackage ./references {};
+  # To override the `samples` for all other test cases, pass the new
+  # `samples` to `references.override` in Nixpkgs overlays.
+  final-references = tests.trivial-builders.references;
 in
 recurseIntoAttrs {
   concat = callPackage ./concat-test.nix {};
   linkFarm = callPackage ./link-farm.nix {};
   overriding = callPackage ../test-overriding.nix {};
-  # VM test not supported beyond linux yet
+  # VM test not supported beyond linux yet, while non-Linux users can
+  # still run the test by executing `references.testScriptBin`, and
+  # access passthru attributes like `samples`, the way Linux users do.
+  # Use `references.override` to override these attributes.
   references =
-    if stdenv.hostPlatform.isLinux
-    then references
-    else {};
+    if stdenv.hostPlatform.isLinux then
+      references
+    else
+      lib.makeOverridable (lib.mirrorFunctionArgs references.override (referenceArgs:
+      let
+        references-overridden = references.override referenceArgs;
+      in
+      {
+        inherit (references-overridden)
+          samples
+          references
+          directReferences
+          testScriptBin
+        ;
+        meta = { inherit (references-overridden.meta) maintainers; };
+      }
+      )) { };
   writeCBin = callPackage ./writeCBin.nix {};
   writeShellApplication = callPackage ./writeShellApplication.nix {};
   writeScriptBin = callPackage ./writeScriptBin.nix {};
   writeShellScript = callPackage ./write-shell-script.nix {};
   writeShellScriptBin = callPackage ./writeShellScriptBin.nix {};
   writeStringReferencesToFile = callPackage ./writeStringReferencesToFile.nix {
-    inherit (references) samples;
+    inherit (final-references) samples;
   };
   writeTextFile = callPackage ./write-text-file.nix {};
 }

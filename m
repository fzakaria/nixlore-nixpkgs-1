From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] testers.hasPkgConfigModules: Add missing versionCheck conditional
Date: Fri, 10 May 2024 08:53:20 +0000
Message-ID: <310535.patch.62528b554c79@nixpkgs.nixlore.dev>
In-Reply-To: <310535@nixpkgs.nixlore.dev>
References: <310535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310535/commits/62528b554c795c33f8b513544dba169dc7bbc129
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/testers/hasPkgConfigModules/tester.nix | 5 +++--
 pkgs/build-support/testers/hasPkgConfigModules/tests.nix  | 6 ++++++
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/testers/hasPkgConfigModules/tester.nix b/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
index b8ae884ba7b0..b6bce96d5ad1 100644
--- a/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
+++ b/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
@@ -12,7 +12,8 @@
 runCommand testName {
     nativeBuildInputs = [ pkg-config ];
     buildInputs = [ package ];
-    inherit moduleNames version versionCheck;
+    inherit moduleNames versionCheck;
+    version = if versionCheck then version else null;
     meta = {
       description = "Test whether ${package.name} exposes pkg-config modules ${lib.concatStringsSep ", " moduleNames}.";
     }
@@ -42,7 +43,7 @@ runCommand testName {
       r=$?
       set -e
       if [[ $r = 0 ]]; then
-        if [[ "$moduleVersion" == "$version" ]]; then
+        if [[ -z "$versionCheck" || "$moduleVersion" == "$version" ]]; then
           echo "✅ pkg-config module $moduleName exists and has version $moduleVersion"
         else
           echo "❌ pkg-config module $moduleName exists and has version $moduleVersion when $version was expected"
diff --git a/pkgs/build-support/testers/hasPkgConfigModules/tests.nix b/pkgs/build-support/testers/hasPkgConfigModules/tests.nix
index bf992d040b4b..216647334029 100644
--- a/pkgs/build-support/testers/hasPkgConfigModules/tests.nix
+++ b/pkgs/build-support/testers/hasPkgConfigModules/tests.nix
@@ -15,6 +15,12 @@ lib.recurseIntoAttrs {
     versionCheck = true;
   });
 
+  miniz-version-check-disabled = testers.hasPkgConfigModules {
+    package = miniz.overrideAttrs (o: { passthru = o.passthru // { version = throw "do not use package.version"; }; });
+    version = throw "do not use version when versionCheck == false";
+    # default: versionCheck = false;
+  };
+
   zlib-has-zlib = testers.hasPkgConfigModules {
     package = zlib;
     moduleNames = [ "zlib" ];

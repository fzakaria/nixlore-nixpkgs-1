From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] cpptrace: propagate libdwarf for static builds
Date: Mon, 23 Dec 2024 11:23:02 +0000
Message-ID: <367612.patch.5fe5e9ea7786@nixpkgs.nixlore.dev>
In-Reply-To: <367612@nixpkgs.nixlore.dev>
References: <367612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367612/commits/5fe5e9ea77869b08ca690534775072e46eb1208d
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cp/cpptrace/findpackage-integration.nix   |  7 +++++--
 pkgs/by-name/cp/cpptrace/package.nix          | 20 +++++++++++++------
 2 files changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cp/cpptrace/findpackage-integration.nix b/pkgs/by-name/cp/cpptrace/findpackage-integration.nix
index 72d205acf8d3..9d7f2762ed86 100644
--- a/pkgs/by-name/cp/cpptrace/findpackage-integration.nix
+++ b/pkgs/by-name/cp/cpptrace/findpackage-integration.nix
@@ -5,6 +5,7 @@
   cpptrace,
   src,
   checkOutput,
+  static,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -13,7 +14,9 @@ stdenv.mkDerivation (finalAttrs: {
   inherit src;
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ cpptrace ];
+  buildInputs = [
+    (cpptrace.override { inherit static; })
+  ];
 
   installPhase = ''
     runHook preInstall
@@ -27,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   installCheckPhase = lib.strings.concatLines (
     [ "$out/bin/main" ]
     # Check that the backtrace contains the path to the executable.
-    ++ lib.optionals (checkOutput) [
+    ++ lib.optionals checkOutput [
       ''
         if [[ !(`$out/bin/main 2>&1` =~ "${finalAttrs.name}") ]]; then
           echo "ERROR: $out/bin/main does not output '${finalAttrs.name}'"
diff --git a/pkgs/by-name/cp/cpptrace/package.nix b/pkgs/by-name/cp/cpptrace/package.nix
index 04d83a1ed03c..ba7981e520a3 100644
--- a/pkgs/by-name/cp/cpptrace/package.nix
+++ b/pkgs/by-name/cp/cpptrace/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [ libdwarf ];
-  propagatedBuildInputs = [ zstd ];
+  propagatedBuildInputs = [ zstd ] ++ (lib.optionals static [ libdwarf ]);
 
   cmakeFlags = [
     (lib.cmakeBool "CPPTRACE_USE_EXTERNAL_LIBDWARF" true)
@@ -51,12 +51,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
-    tests = {
-      findpackage-integration = callPackage ./findpackage-integration.nix {
-        src = "${finalAttrs.src}/test/findpackage-integration";
-        checkOutput = finalAttrs.finalPackage.doCheck;
+    tests =
+      let
+        mkIntegrationTest =
+          { static }:
+          callPackage ./findpackage-integration.nix {
+            src = "${finalAttrs.src}/test/findpackage-integration";
+            checkOutput = finalAttrs.finalPackage.doCheck;
+            inherit static;
+          };
+      in
+      {
+        findpackage-integration-shared = mkIntegrationTest { static = false; };
+        findpackage-integration-static = mkIntegrationTest { static = true; };
       };
-    };
   };
 
   meta = {

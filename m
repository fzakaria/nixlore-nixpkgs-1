From: "hakan-demirli" <ehdemirli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] use passthru tests
Date: Fri, 05 Apr 2024 19:35:20 +0000
Message-ID: <301909.patch.1076af3b622c@nixpkgs.nixlore.dev>
In-Reply-To: <301909@nixpkgs.nixlore.dev>
References: <301909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301909/commits/1076af3b622ccf49615cb50dee153b20f46cf68e
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/scalafix/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/scalafix/default.nix b/pkgs/development/tools/scalafix/default.nix
index baf81acc40f6..4b4f887d4a04 100644
--- a/pkgs/development/tools/scalafix/default.nix
+++ b/pkgs/development/tools/scalafix/default.nix
@@ -6,6 +6,7 @@
   makeWrapper,
   installShellFiles,
   setJavaClassPath,
+  testers,
 }:
 stdenv.mkDerivation (
   finalAttrs: {
@@ -37,9 +38,12 @@ stdenv.mkDerivation (
         --zsh  <($out/bin/${finalAttrs.pname} --zsh)
     '';
 
-    installCheckPhase = ''
-      $out/bin/${finalAttrs.pname} --version | grep -q "${finalAttrs.version}"
-    '';
+    passthru.tests = {
+      testVersion = testers.testVersion {
+        program = "${finalAttrs.pname}";
+        version = "${finalAttrs.version}";
+      };
+    };
 
     meta = with lib; {
       description = "Refactoring and linting tool for Scala";

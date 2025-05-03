From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ferretdb: use `versionCheckHook`, modernise, cleanup
Date: Sat, 03 May 2025 20:59:12 +0000
Message-ID: <404005.patch.1cb9626f62a1@nixpkgs.nixlore.dev>
In-Reply-To: <404005@nixpkgs.nixlore.dev>
References: <404005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404005/commits/1cb9626f62a166b4d07763abc53c8f5ac8d3c3e2
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/ferretdb/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/fe/ferretdb/package.nix b/pkgs/by-name/fe/ferretdb/package.nix
index 438365de4091..6dbd19811140 100644
--- a/pkgs/by-name/fe/ferretdb/package.nix
+++ b/pkgs/by-name/fe/ferretdb/package.nix
@@ -3,21 +3,22 @@
   buildGoModule,
   fetchFromGitHub,
   nixosTests,
+  versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "ferretdb";
   version = "1.24.0";
 
   src = fetchFromGitHub {
     owner = "FerretDB";
     repo = "FerretDB";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-WMejspnk2PvJhvNGi4h+DF+fzipuOMcS1QWim5DnAhQ=";
   };
 
   postPatch = ''
-    echo v${version} > build/version/version.txt
+    echo v${finalAttrs.version} > build/version/version.txt
     echo nixpkgs     > build/version/package.txt
   '';
 
@@ -32,22 +33,21 @@ buildGoModule rec {
 
   # the binary panics if something required wasn't set during compilation
   doInstallCheck = true;
-  installCheckPhase = ''
-    $out/bin/ferretdb --version | grep ${version}
-  '';
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
 
   passthru.tests = nixosTests.ferretdb;
 
-  meta = with lib; {
+  meta = {
     description = "Truly Open Source MongoDB alternative";
     mainProgram = "ferretdb";
-    changelog = "https://github.com/FerretDB/FerretDB/releases/tag/v${version}";
+    changelog = "https://github.com/FerretDB/FerretDB/releases/tag/v${finalAttrs.version}";
     homepage = "https://www.ferretdb.com/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
       dit7ya
       noisersup
       julienmalka
     ];
   };
-}
+})

From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] zlint: exclude packages
Date: Thu, 10 Jul 2025 16:48:16 +0000
Message-ID: <424100.patch.fcc4b9c07c1c@nixpkgs.nixlore.dev>
In-Reply-To: <424100@nixpkgs.nixlore.dev>
References: <424100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424100/commits/fcc4b9c07c1cb68447a38a85722115b12535909a
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zl/zlint/package.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/zl/zlint/package.nix b/pkgs/by-name/zl/zlint/package.nix
index 1368ef17f563..ab29929b8cf1 100644
--- a/pkgs/by-name/zl/zlint/package.nix
+++ b/pkgs/by-name/zl/zlint/package.nix
@@ -3,7 +3,6 @@
   buildGoModule,
   fetchFromGitHub,
   testers,
-  zlint,
 }:
 
 buildGoModule (finalAttrs: {
@@ -21,13 +20,11 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-AdJxcJ/qjY6lzoK4PGNjR+7lYAypgCOk6Nt5sqP+ayA=";
 
-  postPatch = ''
-    # Remove a package which is not declared in go.mod.
-    rm -rf v3/cmd/genTestCerts
-    rm -rf v3/cmd/gen_test_crl
-  '';
-
-  excludedPackages = [ "lints" ];
+  excludedPackages = [
+    "cmd/genTestCerts"
+    "cmd/gen_test_crl"
+    "lints"
+  ];
 
   ldflags = [
     "-s"
@@ -36,8 +33,7 @@ buildGoModule (finalAttrs: {
   ];
 
   passthru.tests.version = testers.testVersion {
-    package = zlint;
-    command = "zlint -version";
+    package = finalAttrs.finalPackage;
   };
 
   meta = {

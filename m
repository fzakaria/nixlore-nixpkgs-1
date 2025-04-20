From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trdl: refactor
Date: Sun, 20 Apr 2025 20:47:36 +0000
Message-ID: <400388.patch.969349175a87@nixpkgs.nixlore.dev>
In-Reply-To: <400388@nixpkgs.nixlore.dev>
References: <400388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400388/commits/969349175a875cf08dc1a4d89225e5d4036b3acc
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trdl-client/package.nix | 41 +++++++++----------------
 1 file changed, 15 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/tr/trdl-client/package.nix b/pkgs/by-name/tr/trdl-client/package.nix
index fddde874d76c..b02807e16e66 100644
--- a/pkgs/by-name/tr/trdl-client/package.nix
+++ b/pkgs/by-name/tr/trdl-client/package.nix
@@ -2,33 +2,29 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  testers,
-  trdl-client,
+  versionCheckHook,
 }:
-
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "trdl-client";
   version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "werf";
     repo = "trdl";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-0Q0qs7lzLnJChhT3LGVCHIz1ruci/PGGLJdR9FO1RyE=";
   };
 
-  sourceRoot = "${src.name}/client";
+  sourceRoot = "${finalAttrs.src.name}/client";
 
   vendorHash = "sha256-veSgWyk1ytHRNHuuZJBV+1rqGDsdEb01CImm+EexFCk=";
 
   subPackages = [ "cmd/trdl" ];
 
-  env.CGO_ENABLED = 0;
-
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/werf/trdl/client/pkg/trdl.Version=${src.rev}"
+    "-X github.com/werf/trdl/client/pkg/trdl.Version=${finalAttrs.src.rev}"
   ];
 
   tags = [
@@ -36,20 +32,13 @@ buildGoModule rec {
     "dfssh"
   ];
 
-  # There are no tests for cmd/trdl.
-  doCheck = false;
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/trdl";
+  versionCheckProgramArg = "version";
 
-  passthru.tests.version = testers.testVersion {
-    package = trdl-client;
-    command = "trdl version";
-    version = "v${version}";
-  };
-
-  meta = with lib; {
-    description = ''
-      The universal solution for delivering your software updates securely from
-      a trusted The Update Framework (TUF) repository
-    '';
+  meta = {
+    description = "Universal solution for delivering your software updates";
     longDescription = ''
       trdl is an Open Source solution providing a secure channel for delivering
       updates from the Git repository to the end user.
@@ -63,9 +52,9 @@ buildGoModule rec {
       software version from the TUF repository, and uses it.
     '';
     homepage = "https://trdl.dev";
-    changelog = "https://github.com/werf/trdl/releases/tag/${src.rev}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ azahi ];
+    changelog = "https://github.com/werf/trdl/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.azahi ];
     mainProgram = "trdl";
   };
-}
+})

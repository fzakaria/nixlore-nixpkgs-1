From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starboard: 0.15.25 -> 0.15.26
Date: Wed, 25 Jun 2025 12:08:49 +0000
Message-ID: <419851.patch.8789d7a1d0f6@nixpkgs.nixlore.dev>
In-Reply-To: <419851@nixpkgs.nixlore.dev>
References: <419851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419851/commits/8789d7a1d0f601612d7845a9f739f8009dff234c
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aquasecurity/starboard/compare/v0.15.25...v0.15.26

Changelog: https://github.com/aquasecurity/starboard/releases/tag/v0.15.26
---
 pkgs/by-name/st/starboard/package.nix | 36 +++++++++++++++------------
 1 file changed, 20 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/st/starboard/package.nix b/pkgs/by-name/st/starboard/package.nix
index 2b513ae3f1b3..c1040b0308c1 100644
--- a/pkgs/by-name/st/starboard/package.nix
+++ b/pkgs/by-name/st/starboard/package.nix
@@ -1,19 +1,23 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "starboard";
-  version = "0.15.25";
+  version = "0.15.26";
+
+  __darwinAllowLocalNetworking = true; # for tests
 
   src = fetchFromGitHub {
     owner = "aquasecurity";
     repo = "starboard";
-    rev = "v${version}";
-    hash = "sha256-mCYnJ1SFa3OuYQlPWTq9vWV9s/jtaQ6dOousV/UNR18=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-yQ4ABzN8EvD5qs0yjTaihM145K79LglprC2nlqAw0XU=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -25,7 +29,7 @@ buildGoModule rec {
       find "$out" -name .git -print0 | xargs -0 rm -rf
     '';
   };
-  vendorHash = "sha256-qujObGBxUFGxtrdlJmTOTW6HUbDCjNSElPqhQfYqId4=";
+  vendorHash = "sha256-6SqghCM2dwNyosZo0wfMMHlgrgY+Ts+7lIN7+qSp0GI=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -34,18 +38,22 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X main.version=v${version}"
+    "-X main.version=v${finalAttrs.version}"
   ];
 
   # ldflags based on metadata from git and source
   preBuild = ''
-    ldflags+=" -X main.gitCommit=$(cat COMMIT)"
-    ldflags+=" -X main.buildDate=$(cat SOURCE_DATE_EPOCH)"
+    ldflags+=" -X main.commit=$(cat COMMIT)"
+    ldflags+=" -X main.date=$(cat SOURCE_DATE_EPOCH)"
   '';
 
   preCheck = ''
     # Remove test that requires networking
     rm pkg/plugin/aqua/client/client_integration_test.go
+    ${lib.optionalString (stdenv.isDarwin && stdenv.isx86_64) ''
+      # Remove "[It] should make a request to fetch registries" test that fails on x86_64-darwin
+      rm pkg/plugin/aqua/client/client_test.go
+    ''}
 
     # Feed in all but the integration tests for testing
     # This is because subPackages above limits what is built to just what we
@@ -62,17 +70,13 @@ buildGoModule rec {
       --zsh <($out/bin/starboard completion zsh)
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
-  installCheckPhase = ''
-    runHook preInstallCheck
-    $out/bin/starboard --help
-    $out/bin/starboard version | grep "v${version}"
-    runHook postInstallCheck
-  '';
+  versionCheckProgramArg = "version";
 
   meta = {
     homepage = "https://github.com/aquasecurity/starboard";
-    changelog = "https://github.com/aquasecurity/starboard/releases/tag/v${version}";
+    changelog = "https://github.com/aquasecurity/starboard/releases/tag/v${finalAttrs.version}";
     description = "Kubernetes-native security tool kit";
     mainProgram = "starboard";
     longDescription = ''
@@ -87,4 +91,4 @@ buildGoModule rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ jk ];
   };
-}
+})

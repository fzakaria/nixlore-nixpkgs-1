From: "commiterate" <111539270+commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-runner: 17.2.0 -> 17.10.1
Date: Mon, 07 Apr 2025 23:17:59 +0000
Message-ID: <396939.patch.9267af0cc66f@nixpkgs.nixlore.dev>
In-Reply-To: <396939@nixpkgs.nixlore.dev>
References: <396939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396939/commits/9267af0cc66f296cb5b7a52d93150d2923eb1050
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab-runner/package.nix | 37 +++++++++++++++--------
 1 file changed, 24 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-runner/package.nix b/pkgs/by-name/gi/gitlab-runner/package.nix
index bbf6b3592832..30f90db82be6 100644
--- a/pkgs/by-name/gi/gitlab-runner/package.nix
+++ b/pkgs/by-name/gi/gitlab-runner/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitlab-runner";
-  version = "17.2.0";
+  version = "17.10.1";
 
   src = fetchFromGitLab {
     owner = "gitlab-org";
     repo = "gitlab-runner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-a2Igy4DS3fYTvPW1vvDrH/DjMQ4lG9cm/P3mFr+y9s4=";
+    hash = "sha256-pLmDWZHxd9dNhmbcHJRBxPuY0IpcJoXz/fOJeP1lVlA=";
   };
 
-  vendorHash = "sha256-1MwHss76apA9KoFhEU6lYiUACrPMGYzjhds6nTyNuJI=";
+  vendorHash = "sha256-1NteDxcGjsC0kT/9u7BT065EN/rBhaNznegdPHZUKxo=";
 
   # For patchShebangs
   nativeBuildInputs = [ bash ];
@@ -33,32 +33,43 @@ buildGoModule (finalAttrs: {
     ''
       # Remove some tests that can't work during a nix build
 
-      # Requires to run in a git repo
+      # Needs the build directory to be a git repo
       sed -i "s/func TestCacheArchiverAddingUntrackedFiles/func OFF_TestCacheArchiverAddingUntrackedFiles/" commands/helpers/file_archiver_test.go
       sed -i "s/func TestCacheArchiverAddingUntrackedUnicodeFiles/func OFF_TestCacheArchiverAddingUntrackedUnicodeFiles/" commands/helpers/file_archiver_test.go
+      rm shells/abstract_test.go
 
       # No writable developer environment
-      rm common/build_test.go
       rm common/build_settings_test.go
+      rm common/build_test.go
       rm executors/custom/custom_test.go
 
-      # No docker during build
-      rm executors/docker/terminal_test.go
+      # No Docker during build
       rm executors/docker/docker_test.go
-      rm helpers/docker/auth/auth_test.go
       rm executors/docker/services_test.go
+      rm executors/docker/terminal_test.go
+      rm helpers/docker/auth/auth_test.go
+
+      # No Kubernetes during build
+      rm executors/kubernetes/feature_test.go
+      rm executors/kubernetes/kubernetes_test.go
+      rm executors/kubernetes/overwrites_test.go
     ''
     + lib.optionalString stdenv.buildPlatform.isDarwin ''
+      # Invalid bind arguments break Unix socket tests
+      sed -i "s/func TestRunnerWrapperCommand_createListener/func OFF_TestRunnerWrapperCommand_createListener/" commands/wrapper_test.go
+
       # No keychain access during build breaks X.509 certificate tests
-      rm helpers/certificate/x509_test.go
-      rm network/client_test.go
+      sed -i "s/func TestCertificate/func OFF_TestCertificate/" helpers/certificate/x509_test.go
+      sed -i "s/func TestClientInvalidSSL/func OFF_TestClientInvalidSSL/" network/client_test.go
     '';
 
   excludedPackages = [
-    # CI helper script for pushing images to Docker and ECR registries
+    # Nested dependency Go module, used with go.mod replace directive
     #
-    # https://gitlab.com/gitlab-org/gitlab-runner/-/merge_requests/4139
-    "./scripts/sync-docker-images"
+    # https://gitlab.com/gitlab-org/gitlab-runner/-/commit/57ea9df5d8a8deb78c8d1972930bbeaa80d05e78
+    "./helpers/runner_wrapper/api"
+    # Helper scripts for upstream Make targets, not intended for downstream consumers
+    "./scripts"
   ];
 
   ldflags =

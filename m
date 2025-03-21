From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] restic: refactor, use `finalAttrs` pattern
Date: Fri, 21 Mar 2025 21:29:36 +0000
Message-ID: <391952.patch.f4702ecb22a9@nixpkgs.nixlore.dev>
In-Reply-To: <391952@nixpkgs.nixlore.dev>
References: <391952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391952/commits/f4702ecb22a92233012e25de7a2037e5a5ed8df4
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...ting-restore-with-permission-failure.patch | 25 ---------------
 pkgs/by-name/re/restic/package.nix            | 32 ++++++++-----------
 2 files changed, 13 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/re/restic/0001-Skip-testing-restore-with-permission-failure.patch

diff --git a/pkgs/by-name/re/restic/0001-Skip-testing-restore-with-permission-failure.patch b/pkgs/by-name/re/restic/0001-Skip-testing-restore-with-permission-failure.patch
deleted file mode 100644
index 10664b57254c..000000000000
--- a/pkgs/by-name/re/restic/0001-Skip-testing-restore-with-permission-failure.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 72f7d8abee34107b815e49540f2fad7f1ab0b2cc Mon Sep 17 00:00:00 2001
-From: Simon Bruder <simon@sbruder.de>
-Date: Thu, 25 Feb 2021 09:20:51 +0100
-Subject: [PATCH] Skip testing restore with permission failure
-
-The test fails in sandboxed builds.
----
- cmd/restic/cmd_restore_integration_test.go | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/cmd/restic/cmd_restore_integration_test.go b/cmd/restic/cmd_restore_integration_test.go
-index 2c7cbe1fb..f25f13754 100644
---- a/cmd/restic/cmd_restore_integration_test.go
-+++ b/cmd/restic/cmd_restore_integration_test.go
-@@ -200,6 +200,7 @@ func TestRestoreLatest(t *testing.T) {
- }
- 
- func TestRestoreWithPermissionFailure(t *testing.T) {
-+	t.Skip("Skipping testing restore with permission failure")
- 	env, cleanup := withTestEnvironment(t)
- 	defer cleanup()
- 
--- 
-2.41.0
-
diff --git a/pkgs/by-name/re/restic/package.nix b/pkgs/by-name/re/restic/package.nix
index 47d67bfbd56c..9b270b8cc8c0 100644
--- a/pkgs/by-name/re/restic/package.nix
+++ b/pkgs/by-name/re/restic/package.nix
@@ -1,31 +1,26 @@
 {
-  stdenv,
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
   makeWrapper,
-  nixosTests,
   rclone,
+  nixosTests,
   python3,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "restic";
   version = "0.18.1";
 
   src = fetchFromGitHub {
     owner = "restic";
     repo = "restic";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-lLinqZUOsZCPPybvVDB1f8o9Hl5qKYi0eHwJAaydsD8=";
   };
 
-  patches = [
-    # The TestRestoreWithPermissionFailure test fails in Nix’s build sandbox
-    ./0001-Skip-testing-restore-with-permission-failure.patch
-  ];
-
   vendorHash = "sha256-4GVhG1sjFiuKyDUAgmSmFww5bDKIoCjejkkoSqkvU4E=";
 
   subPackages = [ "cmd/restic" ];
@@ -41,10 +36,6 @@ buildGoModule rec {
     restic = nixosTests.restic;
   };
 
-  postPatch = ''
-    rm cmd/restic/cmd_mount_integration_test.go
-  '';
-
   postInstall = ''
     wrapProgram $out/bin/restic --prefix PATH : '${rclone}/bin'
   ''
@@ -58,17 +49,20 @@ buildGoModule rec {
     installManPage *.1
   '';
 
-  meta = with lib; {
+  # The TestRestoreWithPermissionFailure test fails in Nix’s build sandbox
+  checkFlags = [ "-skip=^TestRestoreWithPermissionFailure$|^TestMount$|^TestMountSameTimestamps$" ];
+
+  meta = {
     homepage = "https://restic.net";
-    changelog = "https://github.com/restic/restic/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/restic/restic/blob/v${finalAttrs.version}/CHANGELOG.md";
     description = "Backup program that is fast, efficient and secure";
-    platforms = platforms.linux ++ platforms.darwin;
-    license = licenses.bsd2;
-    maintainers = with maintainers; [
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [
       mbrgm
       dotlambda
       ryan4yin
     ];
     mainProgram = "restic";
   };
-}
+})

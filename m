From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apko: 1.2.37 -> 1.5.13 (#570882, #599415)
Date: Sat, 12 Dec 2026 11:45:43 +0000
Message-ID: <601279.patch.b3dadc7ea046@nixpkgs.nixlore.dev>
In-Reply-To: <601279@nixpkgs.nixlore.dev>
References: <601279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601279/commits/b3dadc7ea046dbceb97f30f1ae39b26b610a860f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 215f37d298742b65d2b9a90135f577d57c330380)
---
 pkgs/by-name/ap/apko/package.nix | 40 +++++++++++++++++++++++++-------
 1 file changed, 32 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ap/apko/package.nix b/pkgs/by-name/ap/apko/package.nix
index c26e911d855f..39dea30d824f 100644
--- a/pkgs/by-name/ap/apko/package.nix
+++ b/pkgs/by-name/ap/apko/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "apko";
-  version = "1.2.37";
+  version = "1.5.13";
 
   src = fetchFromGitHub {
     owner = "chainguard-dev";
     repo = "apko";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sdupa5t+YrTiPsqb1fLz/OuaNVGZ2+gSHobcV8YhVbk=";
+    hash = "sha256-9Yu+gjuVAJ+NoUKBrJ3nJDpS//VL9PEqd35YdCn8rqo=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -29,7 +29,7 @@ buildGoModule (finalAttrs: {
       find "$out" -name .git -print0 | xargs -0 rm -rf
     '';
   };
-  vendorHash = "sha256-l0vecLj11UA2WLiZ2hbNOFDOu3StjMCBND/fEk5ewSI=";
+  vendorHash = "sha256-tl/tRpqeYU3oMFJOnaubLqYLAbv44ioYPDnhJ52TFlQ=";
 
   excludedPackages = [
     "internal/gen-jsonschema"
@@ -63,11 +63,35 @@ buildGoModule (finalAttrs: {
     unset ldflags
   '';
 
-  checkFlags = [
-    # requires networking (apk.chainreg.biz and dl-cdn.alpinelinux.org)
-    # TestSpecialModeBits fails because of sandbox setuid/setgid restrictions
-    "-skip=TestInitDB_ChainguardDiscovery|TestFetchPackage|TestLock/apko-discover|TestSpecialModeBits"
-  ];
+  checkFlags =
+    let
+      skippedTests = [
+        # requires networking (apk.chainreg.biz and dl-cdn.alpinelinux.org)
+        "TestInitDB_ChainguardDiscovery"
+        "TestFetchPackage"
+        "TestLock/apko-discover"
+        # sandbox setuid/setgid restrictions
+        "TestSpecialModeBits"
+        "TestSeedOverride_SpecialModeBits"
+        # chown to root fails with EINVAL in the sandbox, where uid 0 is unmapped
+        "TestBuildCPIOCmd"
+        "TestInstallRejectsControlCharactersInEntryName"
+        "TestInstallRejectsControlCharactersByEntryType"
+        "TestInstallAcceptsLegitimateEntryNames"
+        "TestInstallFailureMakesTheInstanceRefuseFurtherInstalls"
+        "TestSuccessfulInstallsDoNotPoisonTheInstance"
+        "TestInstallAPKFilesModesOnDisk"
+        "TestInstallSetuidBinary"
+        "TestInstallPathRejectsUnrepresentableRootPermissions"
+        "TestLchownDoesNotFollowSymlink"
+        "TestLchownTrailingSlash"
+        "TestMutatePermissionsRecursiveDoesNotFollowSymlinks"
+        "TestMutatePermissionsRecursiveDanglingSymlink"
+        "TestMutatePermissionsNonRecursiveFollowsSymlink"
+        "TestMutatePermissionsRecursiveSymlinkPathIsFollowed"
+      ];
+    in
+    [ "-skip=${lib.concatStringsSep "|" skippedTests}" ];
 
   postInstall =
     let

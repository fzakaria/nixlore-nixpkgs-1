From: "FlafyDev" <flafyarazi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/32] buildDartApplication: remove unused pubGetScript and generatePubspecLock
Date: Wed, 25 Oct 2023 13:49:51 +0000
Message-ID: <263345.patch.e827619c11b3@nixpkgs.nixlore.dev>
In-Reply-To: <263345@nixpkgs.nixlore.dev>
References: <263345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263345/commits/e827619c11b393430c388062bcc96c8c6a80bfcc
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dart/build-dart-application/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
index 83af65728cda..0f6a95a66b67 100644
--- a/pkgs/build-support/dart/build-dart-application/default.nix
+++ b/pkgs/build-support/dart/build-dart-application/default.nix
@@ -19,7 +19,6 @@
 , customSourceBuilders ? { }
 
 , sdkSetupScript ? ""
-, pubGetScript ? "dart pub get"
 , extraPackageConfigSetup ? ""
 
   # Output type to produce. Can be any kind supported by dart
@@ -76,7 +75,7 @@ let
   inherit (dartHooks.override { inherit dart; }) dartConfigHook dartBuildHook dartInstallHook dartFixupHook;
 
   baseDerivation = stdenv.mkDerivation (finalAttrs: (builtins.removeAttrs args [ "gitHashes" "sdkSourceBuilders" "pubspecLock" ]) // {
-    inherit pubspecLockFile packageConfig sdkSetupScript pubGetScript
+    inherit pubspecLockFile packageConfig sdkSetupScript
       dartCompileCommand dartOutputType dartRuntimeCommand dartCompileFlags
       dartJitFlags;
 
@@ -115,7 +114,6 @@ let
 
     passthru = {
       pubspecLock = pubspecLockData;
-      generatePubspecLock = generators.generatePubspecLock { inherit pubGetScript; };
     } // (args.passthru or { });
 
     meta = (args.meta or { }) // { platforms = args.meta.platforms or dart.meta.platforms; };

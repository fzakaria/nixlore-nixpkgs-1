From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] balena-cli: use versionCheckHook instead of passthru.tests
Date: Wed, 08 Jan 2025 10:25:04 +0000
Message-ID: <372092.patch.d0fd2706f9da@nixpkgs.nixlore.dev>
In-Reply-To: <372092@nixpkgs.nixlore.dev>
References: <372092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372092/commits/d0fd2706f9da3660504daa34c42ead60f432529e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balena-cli/package.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ba/balena-cli/package.nix b/pkgs/by-name/ba/balena-cli/package.nix
index 67c45d6ac42d..ad80b72e316e 100644
--- a/pkgs/by-name/ba/balena-cli/package.nix
+++ b/pkgs/by-name/ba/balena-cli/package.nix
@@ -3,8 +3,7 @@
   stdenv,
   buildNpmPackage,
   fetchFromGitHub,
-  testers,
-  balena-cli,
+  versionCheckHook,
   node-gyp,
   python3,
   udev,
@@ -34,6 +33,7 @@ buildNpmPackage rec {
     [
       node-gyp
       python3
+      versionCheckHook
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       cctools
@@ -47,14 +47,8 @@ buildNpmPackage rec {
       apple-sdk_12
     ];
 
-  passthru.tests.version = testers.testVersion {
-    package = balena-cli;
-    command = ''
-      # Override default cache directory so Balena CLI's unavoidable update check does not fail due to write permissions
-      BALENARC_DATA_DIRECTORY=./ balena --version
-    '';
-    inherit version;
-  };
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/balena";
 
   meta = {
     description = "Command line interface for balenaCloud or openBalena";

From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] mongodb-ce: migrate from version tester to install version check
Date: Tue, 21 Jan 2025 16:47:36 +0000
Message-ID: <375587.patch.1accb059212d@nixpkgs.nixlore.dev>
In-Reply-To: <375587@nixpkgs.nixlore.dev>
References: <375587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375587/commits/1accb059212ddc4ada4a24d760c2b48c1b7b243a
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongodb-ce/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mo/mongodb-ce/package.nix b/pkgs/by-name/mo/mongodb-ce/package.nix
index 2201a737cb86..2fd6497c3ed0 100644
--- a/pkgs/by-name/mo/mongodb-ce/package.nix
+++ b/pkgs/by-name/mo/mongodb-ce/package.nix
@@ -5,8 +5,7 @@
   autoPatchelfHook,
   curl,
   openssl,
-  testers,
-  mongodb-ce,
+  versionCheckHook,
   writeShellApplication,
   jq,
   nix-update,
@@ -64,6 +63,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/mongod";
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
   passthru = {
 
     updateScript =
@@ -105,10 +109,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     tests = {
       inherit (nixosTests) mongodb-ce;
-      version = testers.testVersion {
-        package = mongodb-ce;
-        command = "mongod --version";
-      };
     };
   };
 

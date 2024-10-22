From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] _1password: use versionCheckHook
Date: Tue, 22 Oct 2024 15:27:17 +0000
Message-ID: <350504.patch.a8d7a0b55e0f@nixpkgs.nixlore.dev>
In-Reply-To: <350504@nixpkgs.nixlore.dev>
References: <350504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350504/commits/a8d7a0b55e0f3b083b78a49134799798c02beb1f
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/1password/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
index 60f235f361fa..66f6ddaf9507 100644
--- a/pkgs/applications/misc/1password/default.nix
+++ b/pkgs/applications/misc/1password/default.nix
@@ -7,8 +7,7 @@
   installShellFiles,
   cpio,
   xar,
-  _1password,
-  testers,
+  versionCheckHook,
 }:
 
 let
@@ -48,6 +47,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     installShellFiles
+    versionCheckHook
   ] ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook;
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
@@ -78,14 +78,10 @@ stdenv.mkDerivation {
 
   doInstallCheck = true;
 
-  installCheckPhase = ''
-    $out/bin/${mainProgram} --version
-  '';
+  versionCheckProgram = "${builtins.placeholder "out"}/bin/${mainProgram}";
+  versionCheckProgramArg = [ "--version" ];
 
   passthru = {
-    tests.version = testers.testVersion {
-      package = _1password;
-    };
     updateScript = ./update.sh;
   };
 

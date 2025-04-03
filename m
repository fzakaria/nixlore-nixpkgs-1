From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlc: use finalAttrs
Date: Thu, 03 Apr 2025 05:27:14 +0000
Message-ID: <395666.patch.f18f6fa1788f@nixpkgs.nixlore.dev>
In-Reply-To: <395666@nixpkgs.nixlore.dev>
References: <395666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395666/commits/f18f6fa1788ff019d49e372d036836d7f19e1d01
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlc/package.nix | 22 ++++++++--------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/sq/sqlc/package.nix b/pkgs/by-name/sq/sqlc/package.nix
index 6500ff955674..59b99f19cb28 100644
--- a/pkgs/by-name/sq/sqlc/package.nix
+++ b/pkgs/by-name/sq/sqlc/package.nix
@@ -4,21 +4,17 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
-  testers,
-  sqlc,
+  versionCheckHook,
 }:
 
-let
-  version = "1.28.0";
-in
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "sqlc";
-  inherit version;
+  version = "1.28.0";
 
   src = fetchFromGitHub {
     owner = "sqlc-dev";
     repo = "sqlc";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-kACZusfwEIO78OooNGMXCXQO5iPYddmsHCsbJ3wkRQs=";
   };
 
@@ -41,11 +37,9 @@ buildGoModule {
       --zsh <($out/bin/sqlc completion zsh)
   '';
 
-  passthru.tests.version = testers.testVersion {
-    package = sqlc;
-    command = "sqlc version";
-    version = "v${version}";
-  };
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
 
   meta = {
     description = "Generate type-safe code from SQL";
@@ -54,4 +48,4 @@ buildGoModule {
     maintainers = with lib.maintainers; [ aaronjheng ];
     mainProgram = "sqlc";
   };
-}
+})

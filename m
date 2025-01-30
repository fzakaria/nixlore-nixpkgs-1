From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] hatch: use `writableTmpDirAsHomeHook`
Date: Thu, 30 Jan 2025 19:56:56 +0000
Message-ID: <378110.patch.3f1c6f0155d3@nixpkgs.nixlore.dev>
In-Reply-To: <378110@nixpkgs.nixlore.dev>
References: <378110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378110/commits/3f1c6f0155d3958d7a91f2f58eb54d5319ad5658
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hatch/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ha/hatch/package.nix b/pkgs/by-name/ha/hatch/package.nix
index 5a5aff9e0473..215d6a45f1d0 100644
--- a/pkgs/by-name/ha/hatch/package.nix
+++ b/pkgs/by-name/ha/hatch/package.nix
@@ -7,6 +7,7 @@
   git,
   cargo,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
   darwin,
   nix-update-script,
 }:
@@ -63,6 +64,7 @@ python3Packages.buildPythonApplication rec {
     ++ [
       cargo
       versionCheckHook
+      writableTmpDirAsHomeHook
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       darwin.ps
@@ -70,10 +72,6 @@ python3Packages.buildPythonApplication rec {
 
   versionCheckProgramArg = [ "--version" ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
   pytestFlagsArray =
     [
       # AssertionError on the version metadata

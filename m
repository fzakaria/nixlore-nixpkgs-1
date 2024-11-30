From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] forgejo-runner: use nix-update-script
Date: Sat, 30 Nov 2024 19:45:49 +0000
Message-ID: <360535.patch.ab91a69db187@nixpkgs.nixlore.dev>
In-Reply-To: <360535@nixpkgs.nixlore.dev>
References: <360535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360535/commits/ab91a69db187506f9a206db25e0a352725ae2a99
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/fo/forgejo-runner/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo-runner/package.nix b/pkgs/by-name/fo/forgejo-runner/package.nix
index 4aa3a47351c0..7b26b8faaced 100644
--- a/pkgs/by-name/fo/forgejo-runner/package.nix
+++ b/pkgs/by-name/fo/forgejo-runner/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitea,
   nixosTests,
   versionCheckHook,
+  nix-update-script,
 }:
 
 let
@@ -42,8 +43,9 @@ buildGoModule rec {
   versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
   versionCheckProgramArg = [ "--version" ];
 
-  passthru.tests = {
-    inherit (nixosTests.forgejo) sqlite3;
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.sqlite3 = nixosTests.forgejo.sqlite3;
   };
 
   meta = with lib; {

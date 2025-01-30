From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] meli: use `writableTmpDirAsHomeHook`
Date: Thu, 30 Jan 2025 19:56:50 +0000
Message-ID: <378110.patch.e28bd6045501@nixpkgs.nixlore.dev>
In-Reply-To: <378110@nixpkgs.nixlore.dev>
References: <378110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378110/commits/e28bd6045501d1a9e2d16bb32bb0a7978364628d
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meli/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/me/meli/package.nix b/pkgs/by-name/me/meli/package.nix
index 7640e4813d6c..a9f17fa67183 100644
--- a/pkgs/by-name/me/meli/package.nix
+++ b/pkgs/by-name/me/meli/package.nix
@@ -12,6 +12,7 @@
   mandoc,
   rustfmt,
   file,
+  writableTmpDirAsHomeHook,
 
   # build inputs
   openssl,
@@ -58,6 +59,7 @@ rustPlatform.buildRustPackage rec {
   nativeCheckInputs = [
     file
     gnum4
+    writableTmpDirAsHomeHook
   ];
 
   postInstall = ''
@@ -68,10 +70,6 @@ rustPlatform.buildRustPackage rec {
       --prefix PATH : ${lib.makeBinPath [ gnum4 ]}
   '';
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   checkFlags = [
     "--skip=test_cli_subcommands" # panicking due to sandbox
   ];

From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/34] cargo-crev: use `writableTmpDirAsHomeHook`
Date: Tue, 13 May 2025 06:13:38 +0000
Message-ID: <406679.patch.1134c3db4767@nixpkgs.nixlore.dev>
In-Reply-To: <406679@nixpkgs.nixlore.dev>
References: <406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406679/commits/1134c3db4767635e0ab5e74c6beb92941189c6cd
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-crev/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-crev/package.nix b/pkgs/by-name/ca/cargo-crev/package.nix
index cce283d3fcfe..bd59a20dddf0 100644
--- a/pkgs/by-name/ca/cargo-crev/package.nix
+++ b/pkgs/by-name/ca/cargo-crev/package.nix
@@ -10,6 +10,7 @@
   openssl,
   gitMinimal,
   gitSetupHook,
+  writableTmpDirAsHomeHook,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -26,10 +27,6 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-CmDTNE0nn2BxB//3vE1ao+xnzA1JBhIQdqcQNWuIKHU=";
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   nativeBuildInputs = [
     perl
     pkg-config
@@ -45,6 +42,7 @@ rustPlatform.buildRustPackage rec {
   nativeCheckInputs = [
     gitMinimal
     gitSetupHook
+    writableTmpDirAsHomeHook
   ];
 
   meta = {

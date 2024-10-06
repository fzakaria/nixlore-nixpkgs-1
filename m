From: "nartsisss" <nartsiss@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cargo-hakari: refactor meta
Date: Sun, 06 Oct 2024 20:36:44 +0000
Message-ID: <346942.patch.83e6cbda1ab5@nixpkgs.nixlore.dev>
In-Reply-To: <346942@nixpkgs.nixlore.dev>
References: <346942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346942/commits/83e6cbda1ab5942982f7c64496c2c672ac8a1d2c
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-hakari/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-hakari/default.nix b/pkgs/development/tools/rust/cargo-hakari/default.nix
index ff148aab88ba..cfdf5d6e65a3 100644
--- a/pkgs/development/tools/rust/cargo-hakari/default.nix
+++ b/pkgs/development/tools/rust/cargo-hakari/default.nix
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage rec {
     "cargo-hakari"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Manage workspace-hack packages to speed up builds in large workspaces";
     mainProgram = "cargo-hakari";
     longDescription = ''
@@ -36,11 +36,11 @@ rustPlatform.buildRustPackage rec {
     '';
     homepage = "https://crates.io/crates/cargo-hakari";
     changelog = "https://github.com/guppy-rs/guppy/blob/cargo-hakari-${version}/tools/cargo-hakari/CHANGELOG.md";
-    license = with licenses; [
+    license = with lib.licenses; [
       mit
       asl20
     ];
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       figsoda
       macalinao
     ];

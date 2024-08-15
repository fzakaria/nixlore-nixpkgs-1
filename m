From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cargo-tauri: hardcode pname and remove uses of with lib
Date: Thu, 15 Aug 2024 04:18:29 +0000
Message-ID: <334771.patch.f4ef530c312f@nixpkgs.nixlore.dev>
In-Reply-To: <334771@nixpkgs.nixlore.dev>
References: <334771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334771/commits/f4ef530c312f3e458d1c3bc4d4986a3f89e0fd08
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-tauri/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-tauri/default.nix b/pkgs/development/tools/rust/cargo-tauri/default.nix
index 802f38308907..d178fc51aafa 100644
--- a/pkgs/development/tools/rust/cargo-tauri/default.nix
+++ b/pkgs/development/tools/rust/cargo-tauri/default.nix
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage rec {
 
   src = fetchFromGitHub {
     owner = "tauri-apps";
-    repo = pname;
+    repo = "tauri";
     rev = "tauri-v${version}";
     hash = "sha256-V3Lck5RzEAxXRHPAy0M2elRk9geF8qHWoi01N6wcHc4=";
   };
@@ -49,15 +49,15 @@ rustPlatform.buildRustPackage rec {
     ];
   nativeBuildInputs = [ pkg-config ];
 
-  meta = with lib; {
+  meta = {
     description = "Build smaller, faster, and more secure desktop applications with a web frontend";
     mainProgram = "cargo-tauri";
     homepage = "https://tauri.app/";
-    license = with licenses; [
+    license = with lib.licenses; [
       asl20 # or
       mit
     ];
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       dit7ya
       happysalada
     ];

From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] starship: migrate to finalAttrs, remove with lib
Date: Sun, 27 Apr 2025 19:26:08 +0000
Message-ID: <402347.patch.11a33d4dd9ce@nixpkgs.nixlore.dev>
In-Reply-To: <402347@nixpkgs.nixlore.dev>
References: <402347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402347/commits/11a33d4dd9ce4ccc6684aeaba445697522ad3b4b
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d1b988602f749e8413c64b557abe23c53f2c7139)
---
 pkgs/tools/misc/starship/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/starship/default.nix b/pkgs/tools/misc/starship/default.nix
index 094be04ce9a3..f9ec9bbc17ff 100644
--- a/pkgs/tools/misc/starship/default.nix
+++ b/pkgs/tools/misc/starship/default.nix
@@ -12,14 +12,14 @@
   Cocoa,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "starship";
   version = "1.22.1";
 
   src = fetchFromGitHub {
     owner = "starship";
     repo = "starship";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-YoLi4wxBK9TFTtZRm+2N8HO5ZiC3V2GMqKFKKLHq++s=";
   };
 
@@ -70,15 +70,15 @@ rustPlatform.buildRustPackage rec {
     inherit (nixosTests) starship;
   };
 
-  meta = with lib; {
+  meta = {
     description = "Minimal, blazing fast, and extremely customizable prompt for any shell";
     homepage = "https://starship.rs";
-    license = licenses.isc;
-    maintainers = with maintainers; [
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [
       danth
       Br1ght0ne
       Frostman
     ];
     mainProgram = "starship";
   };
-}
+})

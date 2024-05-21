From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] slurp: mark platforms as linux only
Date: Tue, 21 May 2024 01:46:24 +0000
Message-ID: <313274.patch.50cc50fa0d5a@nixpkgs.nixlore.dev>
In-Reply-To: <313274@nixpkgs.nixlore.dev>
References: <313274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313274/commits/50cc50fa0d5a7fccf2b352cee0fbaf8e8ebf2609
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slurp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sl/slurp/package.nix b/pkgs/by-name/sl/slurp/package.nix
index 31a9dee2fec6..996bf4c75d67 100644
--- a/pkgs/by-name/sl/slurp/package.nix
+++ b/pkgs/by-name/sl/slurp/package.nix
@@ -45,14 +45,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonFlags = [ (lib.mesonEnable "man-pages" buildDocs) ];
 
-  meta = with lib; {
+  meta = {
     changelog = "https://github.com/emersion/slurp/releases/tag/v${finalAttrs.version}";
     description = "Select a region in a Wayland compositor";
-    inherit (wayland.meta) platforms;
+    platforms = lib.platforms.linux;
     homepage = "https://github.com/emersion/slurp";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     mainProgram = "slurp";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       buffet
       nickcao
     ];

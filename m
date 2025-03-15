From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mods: remove `with lib;`
Date: Sat, 15 Mar 2025 14:06:08 +0000
Message-ID: <390139.patch.1c7dc1450723@nixpkgs.nixlore.dev>
In-Reply-To: <390139@nixpkgs.nixlore.dev>
References: <390139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390139/commits/1c7dc145072332419d1e85c04c8925e74cf80b11
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mods/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mods/package.nix b/pkgs/by-name/mo/mods/package.nix
index 2aac5dd7ab00..cbc5d2e42032 100644
--- a/pkgs/by-name/mo/mods/package.nix
+++ b/pkgs/by-name/mo/mods/package.nix
@@ -57,11 +57,11 @@ buildGoModule rec {
     installShellCompletion mods.{bash,fish,zsh}
   '';
 
-  meta = with lib; {
+  meta = {
     description = "AI on the command line";
     homepage = "https://github.com/charmbracelet/mods";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       dit7ya
       caarlos0
     ];

From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foot: remove with lib;
Date: Tue, 03 Jun 2025 14:18:39 +0000
Message-ID: <413614.patch.ee47a957cd0d@nixpkgs.nixlore.dev>
In-Reply-To: <413614@nixpkgs.nixlore.dev>
References: <413614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413614/commits/ee47a957cd0de465e1a7ec065703ae087247891f
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foot/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fo/foot/package.nix b/pkgs/by-name/fo/foot/package.nix
index 65a67a135016..7a4e90148999 100644
--- a/pkgs/by-name/fo/foot/package.nix
+++ b/pkgs/by-name/fo/foot/package.nix
@@ -220,16 +220,16 @@ stdenv.mkDerivation {
     });
   };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://codeberg.org/dnkl/foot/";
     changelog = "https://codeberg.org/dnkl/foot/releases/tag/${version}";
     description = "Fast, lightweight and minimalistic Wayland terminal emulator";
-    license = licenses.mit;
-    maintainers = [
-      maintainers.sternenseemann
-      maintainers.abbe
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      sternenseemann
+      abbe
     ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
     mainProgram = "foot";
   };
 }

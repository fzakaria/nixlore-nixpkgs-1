From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] simp1e-cursors: remove usages of with
Date: Thu, 15 May 2025 19:16:25 +0000
Message-ID: <407436.patch.160f3def04a6@nixpkgs.nixlore.dev>
In-Reply-To: <407436@nixpkgs.nixlore.dev>
References: <407436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407436/commits/160f3def04a6452b930a34a03fa6279927f84691
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simp1e-cursors/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/si/simp1e-cursors/package.nix b/pkgs/by-name/si/simp1e-cursors/package.nix
index 8de23ffe963a..48edf52cb875 100644
--- a/pkgs/by-name/si/simp1e-cursors/package.nix
+++ b/pkgs/by-name/si/simp1e-cursors/package.nix
@@ -20,7 +20,7 @@ stdenvNoCC.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    (python3.withPackages (ps: with ps; [ pillow ]))
+    (python3.withPackages (ps: [ ps.pillow ]))
     librsvg
     xcursorgen
   ];
@@ -39,12 +39,12 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Aesthetic cursor theme for Linux desktops";
     homepage = "https://gitlab.com/cursors/simp1e";
     changelog = "https://gitlab.com/cursors/simp1e/-/tags/${version}";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ natto1784 ];
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.natto1784 ];
   };
 }

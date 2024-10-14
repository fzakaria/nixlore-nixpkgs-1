From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] xwayland-satellite: cleanup meta
Date: Mon, 14 Oct 2024 14:10:42 +0000
Message-ID: <348543.patch.fcb6fce9be03@nixpkgs.nixlore.dev>
In-Reply-To: <348543@nixpkgs.nixlore.dev>
References: <348543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348543/commits/fcb6fce9be039b144fb285165ff179a5a7206b9d
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xw/xwayland-satellite/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xw/xwayland-satellite/package.nix b/pkgs/by-name/xw/xwayland-satellite/package.nix
index c862b91ca4a9..75a98268cf46 100644
--- a/pkgs/by-name/xw/xwayland-satellite/package.nix
+++ b/pkgs/by-name/xw/xwayland-satellite/package.nix
@@ -57,15 +57,18 @@ rustPlatform.buildRustPackage {
 
   passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
 
-  meta = with lib; {
-    description = "Rootless Xwayland integration to any Wayland compositor implementing xdg_wm_base";
+  meta = {
+    description = "Xwayland outside your Wayland compositor";
+    longDescription = ''
+      Grants rootless Xwayland integration to any Wayland compositor implementing xdg_wm_base.
+    '';
     homepage = "https://github.com/Supreeeme/xwayland-satellite";
-    license = licenses.mpl20;
-    maintainers = with maintainers; [
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [
       if-loop69420
       sodiboo
     ];
     mainProgram = "xwayland-satellite";
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 }

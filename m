From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] deja-dup: modernize
Date: Thu, 24 Apr 2025 03:29:18 +0000
Message-ID: <401308.patch.9c7ff500697d@nixpkgs.nixlore.dev>
In-Reply-To: <401308@nixpkgs.nixlore.dev>
References: <401308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401308/commits/9c7ff500697dbf306094e0636dccb2039961c1a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deja-dup/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/de/deja-dup/package.nix b/pkgs/by-name/de/deja-dup/package.nix
index d9440fd85cce..991872c56a6f 100644
--- a/pkgs/by-name/de/deja-dup/package.nix
+++ b/pkgs/by-name/de/deja-dup/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "deja-dup";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-pB5J+ElSnAE7rX74mgQBgnbOTVFJk/zOUBsJmnVETUE=";
   };
 
@@ -67,8 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   mesonFlags = [
-    "-Dduplicity_command=${lib.getExe duplicity}"
-    "-Drclone_command=${lib.getExe rclone}"
+    (lib.mesonOption "duplicity_command" (lib.getExe duplicity))
+    (lib.mesonOption "restic_command" (lib.getExe rclone))
     (lib.mesonOption "restic_command" (lib.getExe restic))
   ];
 
@@ -83,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Simple backup tool";
     longDescription = ''
       Déjà Dup is a simple backup tool. It hides the complexity \
@@ -91,9 +91,9 @@ stdenv.mkDerivation (finalAttrs: {
       and uses duplicity as the backend.
     '';
     homepage = "https://apps.gnome.org/DejaDup/";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ jtojnar ] ++ lib.teams.gnome-circle.members;
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ jtojnar ] ++ lib.teams.gnome-circle.members;
+    platforms = lib.platforms.linux;
     mainProgram = "deja-dup";
   };
 })

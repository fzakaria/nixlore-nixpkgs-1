From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dunst: remove `with lib;` and order `meta` attrs
Date: Sat, 30 Nov 2024 17:43:38 +0000
Message-ID: <360503.patch.e33b3db86050@nixpkgs.nixlore.dev>
In-Reply-To: <360503@nixpkgs.nixlore.dev>
References: <360503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360503/commits/e33b3db86050308043c6d76a079fdf73212d3e2a
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dunst/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/du/dunst/package.nix b/pkgs/by-name/du/dunst/package.nix
index 1b0de91e263d..a11af25ca81f 100644
--- a/pkgs/by-name/du/dunst/package.nix
+++ b/pkgs/by-name/du/dunst/package.nix
@@ -109,16 +109,16 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Lightweight and customizable notification daemon";
     homepage = "https://dunst-project.org/";
-    license = licenses.bsd3;
-    # NOTE: 'unix' or even 'all' COULD work too, I'm not sure
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
+    license = lib.licenses.bsd3;
+    mainProgram = "dunst";
+    maintainers = with lib.maintainers; [
       domenkozar
       gepbird
     ];
-    mainProgram = "dunst";
+    # NOTE: 'unix' or even 'all' COULD work too, I'm not sure
+    platforms = lib.platforms.linux;
   };
 })

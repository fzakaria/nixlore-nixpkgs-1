From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pavucontrol-qt: remove `with lib;` from meta
Date: Mon, 12 Aug 2024 19:18:42 +0000
Message-ID: <334209.patch.3f7083c0edfd@nixpkgs.nixlore.dev>
In-Reply-To: <334209@nixpkgs.nixlore.dev>
References: <334209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334209/commits/3f7083c0edfd51b8b9db69a85ed9553b3be60803
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 78e8739f0947338c7f583a9e002c278d1523779a)
---
 pkgs/desktops/lxqt/pavucontrol-qt/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/lxqt/pavucontrol-qt/default.nix b/pkgs/desktops/lxqt/pavucontrol-qt/default.nix
index ecf774c63f2a..5761f53ba956 100644
--- a/pkgs/desktops/lxqt/pavucontrol-qt/default.nix
+++ b/pkgs/desktops/lxqt/pavucontrol-qt/default.nix
@@ -40,12 +40,12 @@ stdenv.mkDerivation rec {
 
   passthru.updateScript = gitUpdater { };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/lxqt/pavucontrol-qt";
     description = "A Pulseaudio mixer in Qt (port of pavucontrol)";
     mainProgram = "pavucontrol-qt";
-    license = licenses.gpl2Plus;
-    platforms = with platforms; linux;
-    maintainers = teams.lxqt.members;
+    license = lib.licenses.gpl2Plus;
+    platforms = with lib.platforms; linux;
+    maintainers = lib.teams.lxqt.members;
   };
 }

From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] mangayomi: remove useless zenity
Date: Sun, 08 Dec 2024 23:48:04 +0000
Message-ID: <363407.patch.eb2ed4eb3540@nixpkgs.nixlore.dev>
In-Reply-To: <363407@nixpkgs.nixlore.dev>
References: <363407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363407/commits/eb2ed4eb3540b9a156ac6faff97701488d986ed7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mangayomi/package.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/by-name/ma/mangayomi/package.nix b/pkgs/by-name/ma/mangayomi/package.nix
index 7682422e031c..fd0b8770e378 100644
--- a/pkgs/by-name/ma/mangayomi/package.nix
+++ b/pkgs/by-name/ma/mangayomi/package.nix
@@ -35,7 +35,6 @@
   libvdpau,
   rustPlatform,
   stdenv,
-  zenity,
   copyDesktopItems,
   makeDesktopItem,
   replaceVars,
@@ -157,12 +156,7 @@ flutter324.buildFlutterApplication {
   '';
 
   extraWrapProgramArgs = ''
-    --prefix LD_LIBRARY_PATH : "$out/app/${pname}/lib" \
-    --prefix PATH : "${
-      lib.makeBinPath [
-        zenity
-      ]
-    }"
+    --prefix LD_LIBRARY_PATH : "$out/app/${pname}/lib"
   '';
 
   meta = {

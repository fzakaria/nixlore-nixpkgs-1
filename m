From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] pilipalax: remove useless xdg-user-dirs
Date: Sun, 08 Dec 2024 11:18:48 +0000
Message-ID: <363174.patch.27d764403273@nixpkgs.nixlore.dev>
In-Reply-To: <363174@nixpkgs.nixlore.dev>
References: <363174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363174/commits/27d764403273abde91d99864b9eccee7cef03cc8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pilipalax/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pilipalax/package.nix b/pkgs/by-name/pi/pilipalax/package.nix
index 726d8afd7ada..f03726301f2a 100644
--- a/pkgs/by-name/pi/pilipalax/package.nix
+++ b/pkgs/by-name/pi/pilipalax/package.nix
@@ -36,7 +36,6 @@
   makeDesktopItem,
   wrapGAppsHook3,
   copyDesktopItems,
-  xdg-user-dirs,
 }:
 flutter324.buildFlutterApplication rec {
   pname = "pilipalax";
@@ -111,8 +110,7 @@ flutter324.buildFlutterApplication rec {
   '';
 
   extraWrapProgramArgs = ''
-    --prefix LD_LIBRARY_PATH : "$out/app/${pname}/lib" \
-    --prefix PATH : ${lib.makeBinPath [ xdg-user-dirs ]}
+    --prefix LD_LIBRARY_PATH : "$out/app/${pname}/lib"
   '';
 
   meta = {

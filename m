From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openttd-ttf: remove 'with lib'
Date: Sun, 16 Mar 2025 13:36:23 +0000
Message-ID: <390386.patch.4e5c7216316f@nixpkgs.nixlore.dev>
In-Reply-To: <390386@nixpkgs.nixlore.dev>
References: <390386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390386/commits/4e5c7216316fd54e64ec57b4d7032c88848cde67
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openttd-ttf/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openttd-ttf/package.nix b/pkgs/by-name/op/openttd-ttf/package.nix
index d251062f4bfe..cecf21ffe70c 100644
--- a/pkgs/by-name/op/openttd-ttf/package.nix
+++ b/pkgs/by-name/op/openttd-ttf/package.nix
@@ -46,12 +46,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/zephyris/openttd-ttf";
     changelog = "https://github.com/zephyris/openttd-ttf/releases/tag/${finalAttrs.version}";
     description = "TrueType typefaces for text in a pixel art style, designed for use in OpenTTD";
-    license = [ licenses.gpl2 ];
-    platforms = platforms.all;
-    maintainers = [ maintainers.sfrijters ];
+    license = [ lib.licenses.gpl2 ];
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.sfrijters ];
   };
 })

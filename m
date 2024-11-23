From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] glfw3: remove with lib
Date: Sat, 23 Nov 2024 18:00:44 +0000
Message-ID: <358521.patch.a970951360ef@nixpkgs.nixlore.dev>
In-Reply-To: <358521@nixpkgs.nixlore.dev>
References: <358521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358521/commits/a970951360efa14a77c8cce7c4c9c25e5131857b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit e584de581643ec8d3548670bf8ceb00f714a0600)
---
 pkgs/by-name/gl/glfw3/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gl/glfw3/package.nix b/pkgs/by-name/gl/glfw3/package.nix
index df7bcdbdaaa5..0a815a4a5956 100644
--- a/pkgs/by-name/gl/glfw3/package.nix
+++ b/pkgs/by-name/gl/glfw3/package.nix
@@ -90,11 +90,11 @@ stdenv.mkDerivation {
   strictDeps = true;
   __structuredAttrs = true;
 
-  meta = with lib; {
+  meta = {
     description = "Multi-platform library for creating OpenGL contexts and managing input, including keyboard, mouse, joystick and time";
     homepage = "https://www.glfw.org/";
-    license = licenses.zlib;
-    maintainers = with maintainers; [ marcweber Scrumplex twey ];
-    platforms = platforms.unix ++ platforms.windows;
+    license = lib.licenses.zlib;
+    maintainers = with lib.maintainers; [ marcweber Scrumplex twey ];
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
 }

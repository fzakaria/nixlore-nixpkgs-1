From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] catppuccin-plymouth: unstable-2022-12-10 -> 0-unstable-2024-05-28
Date: Sun, 02 Jun 2024 10:47:41 +0000
Message-ID: <316641.patch.ac7dea934c9f@nixpkgs.nixlore.dev>
In-Reply-To: <316641@nixpkgs.nixlore.dev>
References: <316641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316641/commits/ac7dea934c9f077d67212bb86c3eae2ebf0ff63b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add update-script
add johnrtitor as maintainer

(cherry picked from commit 5114e98b1f82ee557c7212db7e02828c008866cc)
---
 pkgs/by-name/ca/catppuccin-plymouth/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin-plymouth/package.nix b/pkgs/by-name/ca/catppuccin-plymouth/package.nix
index 994c5ed0df2c..06281a47001d 100644
--- a/pkgs/by-name/ca/catppuccin-plymouth/package.nix
+++ b/pkgs/by-name/ca/catppuccin-plymouth/package.nix
@@ -1,6 +1,7 @@
 { stdenvNoCC
 , lib
 , fetchFromGitHub
+, unstableGitUpdater
 , variant ? "macchiato"
 }:
 
@@ -12,13 +13,13 @@ lib.checkListOfEnum "${pname}: color variant" validVariants [ variant ]
 
 stdenvNoCC.mkDerivation rec {
   inherit pname;
-  version = "unstable-2022-12-10";
+  version = "0-unstable-2024-05-28";
 
   src = fetchFromGitHub {
     owner = "catppuccin";
     repo = "plymouth";
-    rev = "d4105cf336599653783c34c4a2d6ca8c93f9281c";
-    hash = "sha256-quBSH8hx3gD7y1JNWAKQdTk3CmO4t1kVo4cOGbeWlNE=";
+    rev = "e13c348a0f47772303b2da1e9396027d8cda160d";
+    hash = "sha256-6DliqhRncvdPuKzL9LJec3PJWmK/jo9BrrML7g6YcH0=";
   };
 
   sourceRoot = "${src.name}/themes/catppuccin-${variant}";
@@ -33,11 +34,18 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
+
   meta = with lib; {
     description = "Soothing pastel theme for Plymouth";
     homepage = "https://github.com/catppuccin/plymouth";
     license = licenses.mit;
     platforms = platforms.linux;
-    maintainers = [ maintainers.spectre256 ];
+    maintainers = with maintainers; [
+      johnrtitor
+      spectre256
+    ];
   };
 }

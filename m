From: "irealis" <irealis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renderdoc: fix build
Date: Thu, 26 Oct 2023 09:51:20 +0000
Message-ID: <263547.patch.35511fefbbe9@nixpkgs.nixlore.dev>
In-Reply-To: <263547@nixpkgs.nixlore.dev>
References: <263547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263547/commits/35511fefbbe9aa8dd4fad585995814747069efec
X-GitHub-Login: irealis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyside2 requires python <3.11
---
 pkgs/development/tools/renderdoc/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/renderdoc/default.nix b/pkgs/development/tools/renderdoc/default.nix
index 8a79722a9894..79a9932c7797 100644
--- a/pkgs/development/tools/renderdoc/default.nix
+++ b/pkgs/development/tools/renderdoc/default.nix
@@ -11,8 +11,8 @@
 , vulkan-loader
 , libglvnd
 , xorg
-, python3
-, python3Packages
+, python310
+, python310Packages
 , bison
 , pcre
 , automake
@@ -42,8 +42,8 @@ mkDerivation rec {
   };
 
   buildInputs = [
-    qtbase qtsvg xorg.libpthreadstubs xorg.libXdmcp qtx11extras vulkan-loader python3
-  ] ++ (with python3Packages; [
+    qtbase qtsvg xorg.libpthreadstubs xorg.libXdmcp qtx11extras vulkan-loader python310
+  ] ++ (with python310Packages; [
     pyside2 pyside2-tools shiboken2
   ])
   ++ lib.optional waylandSupport wayland;

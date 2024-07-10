From: "DSeeLP" <46624152+DSeeLP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renderdoc: pin to python 3.11 Pin to Python 3.11 since shiboken2 is not compatible with Python 3.12.
Date: Wed, 10 Jul 2024 18:23:15 +0000
Message-ID: <326159.patch.dd782463b9e2@nixpkgs.nixlore.dev>
In-Reply-To: <326159@nixpkgs.nixlore.dev>
References: <326159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326159/commits/dd782463b9e221dd6065da9ae826bb50bfc93ece
X-GitHub-Login: DSeeLP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/renderdoc/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/renderdoc/default.nix b/pkgs/development/tools/renderdoc/default.nix
index 843e4fe2c675..5a8e6a66a6d1 100644
--- a/pkgs/development/tools/renderdoc/default.nix
+++ b/pkgs/development/tools/renderdoc/default.nix
@@ -11,8 +11,8 @@
 , vulkan-loader
 , libglvnd
 , xorg
-, python3
-, python3Packages
+, python311
+, python311Packages
 , bison
 , pcre
 , automake
@@ -42,8 +42,8 @@ mkDerivation rec {
   };
 
   buildInputs = [
-    qtbase qtsvg xorg.libpthreadstubs xorg.libXdmcp qtx11extras vulkan-loader python3
-  ] ++ (with python3Packages; [
+    qtbase qtsvg xorg.libpthreadstubs xorg.libXdmcp qtx11extras vulkan-loader python311
+  ] ++ (with python311Packages; [
     pyside2 pyside2-tools shiboken2
   ])
   ++ lib.optional waylandSupport wayland;

From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] marktext: nixfmt
Date: Thu, 07 Nov 2024 15:49:14 +0000
Message-ID: <354253.patch.9e67608a3ee0@nixpkgs.nixlore.dev>
In-Reply-To: <354253@nixpkgs.nixlore.dev>
References: <354253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354253/commits/9e67608a3ee0b6b15ec31a0c3b2fdeab9a51ffa6
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marktext/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/marktext/package.nix b/pkgs/by-name/ma/marktext/package.nix
index 1cea36541120..a5bcdd7c8c53 100644
--- a/pkgs/by-name/ma/marktext/package.nix
+++ b/pkgs/by-name/ma/marktext/package.nix
@@ -1,4 +1,8 @@
-{ appimageTools, fetchurl, lib }:
+{
+  appimageTools,
+  fetchurl,
+  lib,
+}:
 
 let
   pname = "marktext";
@@ -20,7 +24,10 @@ appimageTools.wrapType2 rec {
     export LC_ALL=C.UTF-8
   '';
 
-  extraPkgs = pkgs: [ pkgs.libsecret pkgs.xorg.libxkbfile  ];
+  extraPkgs = pkgs: [
+    pkgs.libsecret
+    pkgs.xorg.libxkbfile
+  ];
 
   extraInstallCommands = ''
     install -m 444 -D ${appimageContents}/marktext.desktop $out/share/applications/marktext.desktop
@@ -34,7 +41,10 @@ appimageTools.wrapType2 rec {
     description = "Simple and elegant markdown editor, available for Linux, macOS and Windows";
     homepage = "https://www.marktext.cc";
     license = licenses.mit;
-    maintainers = with maintainers; [ nh2 eduarrrd ];
+    maintainers = with maintainers; [
+      nh2
+      eduarrrd
+    ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "marktext";
   };

From: "Yingchi Long" <i@lyc.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] vscode-oss: 1.89.1 -> 1.90.0
Date: Mon, 10 Jun 2024 02:24:37 +0000
Message-ID: <318673.patch.c7388816273b@nixpkgs.nixlore.dev>
In-Reply-To: <318673@nixpkgs.nixlore.dev>
References: <318673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318673/commits/c7388816273bee7885111ac825f5e058033a039e
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump nodejs and electron version according to https://code.visualstudio.com/updates/v1_90#_electron-29-update
---
 pkgs/applications/editors/vscode/vscode-oss.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscode-oss.nix b/pkgs/applications/editors/vscode/vscode-oss.nix
index b08d07237dfd..1dcca074c6b2 100644
--- a/pkgs/applications/editors/vscode/vscode-oss.nix
+++ b/pkgs/applications/editors/vscode/vscode-oss.nix
@@ -11,8 +11,8 @@
   makeDesktopItem,
   makeWrapper,
   moreutils,
-  nodejs_18,
-  electron_28,
+  nodejs_20,
+  electron_29,
   nodePackages,
   pkg-config,
   python3,
@@ -54,9 +54,9 @@ let
 
   inherit (common) desktopItem urlHandlerDesktopItem;
 
-  nodejs = nodejs_18;
+  nodejs = nodejs_20;
 
-  electron = electron_28;
+  electron = electron_29;
 
   yarn' = yarn.override { inherit nodejs; };
 
@@ -113,14 +113,14 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = executableName;
-  version = "1.89.1";
-  commit = "dc96b837cf6bb4af9cd736aa3af08cf8279f7685";
+  version = "1.90.0";
+  commit = "89de5a8d4d6205e5b11647eb6a74844ca23d2573";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "vscode";
     rev = finalAttrs.version;
-    sha256 = "sha256-z4VA1pv+RPAzUOH/yK6EB84h4DOFG5TcRH443N7EIL0=";
+    sha256 = "sha256-Y+tmIZLayW+M3IuNNGufZJSlHD90nakL/WP9ACCiES0=";
   };
 
   passthru.product =
@@ -163,7 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       outputHashMode = "recursive";
       outputHashAlgo = "sha256";
-      outputHash = "sha256-7Qy0xMLcvmZ43EcNbsy7lko0nsXlbVYSMiq6aa4LuoQ=";
+      outputHash = "sha256-GogYDiEwx+IzJi11kPY55QnXSxI1zFsQXx9FJQxDbiU=";
     }
   );
 

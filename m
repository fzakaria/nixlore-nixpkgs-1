From: "Serg" <reznov90210@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qpdfview: Use lrelease to create translations
Date: Thu, 25 Jan 2024 15:52:35 +0000
Message-ID: <283796.patch.2aac3fb65c38@nixpkgs.nixlore.dev>
In-Reply-To: <283796@nixpkgs.nixlore.dev>
References: <283796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283796/commits/2aac3fb65c3814ab1914e9b33cbd3f312940b9e7
X-GitHub-Login: Elserjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/qpdfview/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/office/qpdfview/default.nix b/pkgs/applications/office/qpdfview/default.nix
index dd966433acfb..49e2334c8093 100644
--- a/pkgs/applications/office/qpdfview/default.nix
+++ b/pkgs/applications/office/qpdfview/default.nix
@@ -3,6 +3,7 @@
 , fetchurl
 , qmake
 , qtbase
+, qttools
 , qtsvg
 , pkg-config
 , poppler
@@ -24,6 +25,7 @@ mkDerivation rec {
 
   nativeBuildInputs = [
     qmake
+    qttools
     pkg-config
   ];
 
@@ -39,6 +41,7 @@ mkDerivation rec {
   ];
 
   preConfigure = ''
+    lrelease qpdfview.pro
     qmakeFlags+=(*.pro)
   '';
 

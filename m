From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_zeal:_0.7.1_=E2=86=92_0.7.2?=
Date: Sun, 08 Sep 2024 22:22:00 +0000
Message-ID: <340613.patch.276fb61f4dd5@nixpkgs.nixlore.dev>
In-Reply-To: <340613@nixpkgs.nixlore.dev>
References: <340613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340613/commits/276fb61f4dd57ade9818593c0687284fbe73e8c1
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/documentation/zeal/default.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/data/documentation/zeal/default.nix b/pkgs/data/documentation/zeal/default.nix
index 856f9ad58ca4..bb65f91ee1c3 100644
--- a/pkgs/data/documentation/zeal/default.nix
+++ b/pkgs/data/documentation/zeal/default.nix
@@ -3,8 +3,8 @@
 , fetchFromGitHub
 , cmake
 , extra-cmake-modules
-, fetchpatch2
 , pkg-config
+, httplib
 , qtbase
 , qtimageformats
 , qtwebengine
@@ -22,24 +22,15 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "zeal";
-  version = "0.7.1";
+  version = "0.7.2";
 
   src = fetchFromGitHub {
     owner = "zealdocs";
     repo = "zeal";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-918hWy5be5mHINLbFJPiE29wlL1kRUD4MS3AjML/6fs=";
+    hash = "sha256-9tlo7+namWNWrWVQNqaOvtK4NQIdb0p8qvFrrbUamOo=";
   };
 
-  patches = [
-    # https://github.com/zealdocs/zeal/pull/1644
-    (fetchpatch2 {
-      name = "fix-qtconcurrent-component.patch";
-      url = "https://github.com/zealdocs/zeal/commit/c432a0ac22b59ed44bdcec8819c030d993177883.patch";
-      hash = "sha256-DW7rBRMnXm7r+jps1/3RTXA1PpwEUCprW9qrHMRii84=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
@@ -48,6 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    httplib
     libXdmcp
     libarchive
     libpthreadstubs

From: =?utf-8?q?=E5=8C=97=E9=9B=81_Cryolitia?= <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maa-assistant-arknights: add dependency EmulatorExtras
Date: Mon, 13 May 2024 07:22:11 +0000
Message-ID: <311279.patch.bfb5db26d026@nixpkgs.nixlore.dev>
In-Reply-To: <311279@nixpkgs.nixlore.dev>
References: <311279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311279/commits/bfb5db26d02615456cd56c1257c7c5a06fd3586b
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream: https://github.com/MaaAssistantArknights/MaaAssistantArknights/pull/8939
fix: https://github.com/Cryolitia/nur-packages/actions/runs/9048315830
---
 pkgs/by-name/ma/maa-assistant-arknights/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/maa-assistant-arknights/package.nix b/pkgs/by-name/ma/maa-assistant-arknights/package.nix
index c53c52562db8..074c97133298 100644
--- a/pkgs/by-name/ma/maa-assistant-arknights/package.nix
+++ b/pkgs/by-name/ma/maa-assistant-arknights/package.nix
@@ -5,7 +5,6 @@
 , fetchFromGitHub
 , asio
 , cmake
-, eigen
 , libcpr
 , onnxruntime
 , opencv
@@ -16,6 +15,13 @@
 
 let
   fastdeploy = callPackage ./fastdeploy-ppocr.nix { };
+  emulator-extras = fetchFromGitHub {
+    owner = "MaaXYZ";
+    repo = "EmulatorExtras";
+    # follows https://github.com/MaaAssistantArknights/MaaAssistantArknights/tree/dev/3rdparty
+    rev = "42442b11835844ee1ff01371e6537d0291ca9505";
+    hash = "sha256-gfzEono2v+G6V0PjU8+S7+TSZFBp7jXgJlPFM2KlYl8=";
+  };
   sources = lib.importJSON ./pin.json;
 in
 stdenv.mkDerivation (finalAttr: {
@@ -31,6 +37,8 @@ stdenv.mkDerivation (finalAttr: {
 
   # https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=maa-assistant-arknights
   postPatch = ''
+    cp -r ${emulator-extras}/* ./3rdparty/EmulatorExtras
+
     substituteInPlace CMakeLists.txt \
       --replace-fail 'RUNTIME DESTINATION .' ' ' \
       --replace-fail 'LIBRARY DESTINATION .' ' ' \

From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeal: fix build against Qt 6.7.2
Date: Mon, 19 Aug 2024 08:40:41 +0000
Message-ID: <335763.patch.66c27851b83f@nixpkgs.nixlore.dev>
In-Reply-To: <335763@nixpkgs.nixlore.dev>
References: <335763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335763/commits/66c27851b83f1bfa553f003324722d0ede0b8127
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/data/documentation/zeal/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/data/documentation/zeal/default.nix b/pkgs/data/documentation/zeal/default.nix
index 6cd429071acb..856f9ad58ca4 100644
--- a/pkgs/data/documentation/zeal/default.nix
+++ b/pkgs/data/documentation/zeal/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , cmake
 , extra-cmake-modules
+, fetchpatch2
 , pkg-config
 , qtbase
 , qtimageformats
@@ -30,6 +31,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-918hWy5be5mHINLbFJPiE29wlL1kRUD4MS3AjML/6fs=";
   };
 
+  patches = [
+    # https://github.com/zealdocs/zeal/pull/1644
+    (fetchpatch2 {
+      name = "fix-qtconcurrent-component.patch";
+      url = "https://github.com/zealdocs/zeal/commit/c432a0ac22b59ed44bdcec8819c030d993177883.patch";
+      hash = "sha256-DW7rBRMnXm7r+jps1/3RTXA1PpwEUCprW9qrHMRii84=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     extra-cmake-modules

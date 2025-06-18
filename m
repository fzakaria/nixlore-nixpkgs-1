From: "Vonfry" <dev@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] fcitx5-unikey: 5.1.6 -> 5.1.7
Date: Wed, 18 Jun 2025 12:04:28 +0000
Message-ID: <417815.patch.0729c916a2f7@nixpkgs.nixlore.dev>
In-Reply-To: <417815@nixpkgs.nixlore.dev>
References: <417815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417815/commits/0729c916a2f7f6ae44687d9731df1b2817aac66a
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fcitx/fcitx5-unikey/compare/5.1.6...5.1.7
---
 pkgs/tools/inputmethods/fcitx5/fcitx5-unikey.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-unikey.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-unikey.nix
index c6b43043956b..f1d4f6523e43 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-unikey.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-unikey.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "fcitx5-unikey";
-  version = "5.1.6";
+  version = "5.1.7";
 
   src = fetchFromGitHub {
     owner = "fcitx";
     repo = "fcitx5-unikey";
     rev = version;
-    hash = "sha256-hx3GXoloO3eQP9yhLY8v1ahwvOTCe5XcBey+ZbReRjE=";
+    hash = "sha256-ve+vu/bK3GYgjn9KxuOsFZFi9eymi1TFlzUHu4fJAkk=";
   };
 
   nativeBuildInputs = [
@@ -33,10 +33,6 @@ stdenv.mkDerivation rec {
     fcitx5-qt
   ];
 
-  cmakeFlags = [
-    (lib.cmakeBool "USE_QT6" (lib.versions.major qtbase.version == "6"))
-  ];
-
   dontWrapQtApps = true;
 
   meta = with lib; {

From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] fcitx5-chinese-addons: step towards strictDeps build
Date: Wed, 04 Dec 2024 08:09:21 +0000
Message-ID: <361689.patch.af66699fd2f8@nixpkgs.nixlore.dev>
In-Reply-To: <361689@nixpkgs.nixlore.dev>
References: <361689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361689/commits/af66699fd2f80cd02b98fdd191c7ad24ed1a7b1f
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix
index bc8da47b5e37..101db511b155 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix
@@ -6,6 +6,7 @@
   cmake,
   extra-cmake-modules,
   boost,
+  gettext,
   libime,
   fcitx5,
   fcitx5-qt,
@@ -45,7 +46,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
-    boost
+    gettext
     fcitx5-lua
   ];
 
@@ -55,6 +56,7 @@ stdenv.mkDerivation rec {
   '';
 
   buildInputs = [
+    boost
     fcitx5
     fcitx5-qt
     libime

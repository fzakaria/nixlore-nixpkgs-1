From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] fcitx5-anthy: fix strictDeps build
Date: Wed, 04 Dec 2024 08:09:20 +0000
Message-ID: <361689.patch.61c29e379539@nixpkgs.nixlore.dev>
In-Reply-To: <361689@nixpkgs.nixlore.dev>
References: <361689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361689/commits/61c29e3795392f863fbc9edb26c5f9c373759e21
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fcitx5/fcitx5-anthy.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-anthy.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-anthy.nix
index a9c3d561561c..b604a7e838bf 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-anthy.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-anthy.nix
@@ -23,13 +23,13 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
+    gettext # msgfmt
     pkg-config
     zstd
   ];
   buildInputs = [
     fcitx5
     anthy
-    gettext
   ];
 
   meta = with lib; {

From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fcitx5-rime: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 08:42:42 +0000
Message-ID: <601195.patch.8edb4db8537e@nixpkgs.nixlore.dev>
In-Reply-To: <601195@nixpkgs.nixlore.dev>
References: <601195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601195/commits/8edb4db8537e7de8abfcaa0ef399b3358bb9b1fa
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-rime/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fc/fcitx5-rime/package.nix b/pkgs/by-name/fc/fcitx5-rime/package.nix
index f0955e23c4a1..3045423c436f 100644
--- a/pkgs/by-name/fc/fcitx5-rime/package.nix
+++ b/pkgs/by-name/fc/fcitx5-rime/package.nix
@@ -27,15 +27,18 @@ stdenv.mkDerivation rec {
     "-DRIME_DATA_DIR=${placeholder "out"}/share/rime-data"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
-    kdePackages.extra-cmake-modules
     pkg-config
     gettext
     zstd
   ];
 
   buildInputs = [
+    kdePackages.extra-cmake-modules
     fcitx5
     librime
   ];

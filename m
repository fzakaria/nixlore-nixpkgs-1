From: "Zoe Roux" <zoe.roux@zoriya.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wbg: fix -Werror
Date: Sat, 11 Jan 2025 00:10:31 +0000
Message-ID: <372792.patch.fb931b2c807e@nixpkgs.nixlore.dev>
In-Reply-To: <372792@nixpkgs.nixlore.dev>
References: <372792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372792/commits/fb931b2c807ef61aa8d3cc0a5ddf24bbcd6218da
X-GitHub-Login: zoriya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wb/wbg/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/wb/wbg/package.nix b/pkgs/by-name/wb/wbg/package.nix
index 4cc65f09df6f..47f8ac7844d4 100644
--- a/pkgs/by-name/wb/wbg/package.nix
+++ b/pkgs/by-name/wb/wbg/package.nix
@@ -57,6 +57,10 @@ stdenv.mkDerivation rec {
     (lib.mesonEnable "webp" enableWebp)
   ];
 
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=maybe-uninitialized"
+  ];
+
   meta = with lib; {
     description = "Wallpaper application for Wayland compositors";
     homepage = "https://codeberg.org/dnkl/wbg";

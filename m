From: "Nobody_alias_N" <165517462+Nobody-alias-N@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Fix rofi-file-browser build
Date: Wed, 15 Jan 2025 19:43:25 +0000
Message-ID: <374127.patch.fd63ecdd6b66@nixpkgs.nixlore.dev>
In-Reply-To: <374127@nixpkgs.nixlore.dev>
References: <374127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374127/commits/fd63ecdd6b662a9a10ecc417a707ef2063a3b057
X-GitHub-Login: Nobody-alias-N
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofi-file-browser/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ro/rofi-file-browser/package.nix b/pkgs/by-name/ro/rofi-file-browser/package.nix
index 76bd8da4488a..84e84ad6f760 100644
--- a/pkgs/by-name/ro/rofi-file-browser/package.nix
+++ b/pkgs/by-name/ro/rofi-file-browser/package.nix
@@ -37,6 +37,11 @@ stdenv.mkDerivation rec {
 
   ROFI_PLUGINS_DIR = "$out/lib/rofi";
 
+  NIX_CFLAGS_COMPILE = [
+    "-Wno-deprecated-declarations"
+    "-Wno-incompatible-pointer-types"
+  ];
+
   dontUseCmakeBuildDir = true;
 
   meta = with lib; {

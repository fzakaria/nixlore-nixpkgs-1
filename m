From: "Juul-Mc-Goa" <jules.magois.pro@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zotero: fix linux rpath
Date: Sat, 15 Mar 2025 23:06:13 +0000
Message-ID: <390243.patch.6fd0026bbbee@nixpkgs.nixlore.dev>
In-Reply-To: <390243@nixpkgs.nixlore.dev>
References: <390243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390243/commits/6fd0026bbbeedadcac73452d8733422428df6275
X-GitHub-Login: Juul-Mc-Goa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change library path from `${stdenv.cc.cc.lib}/lib64` to `${stdenv.cc.cc.lib}/lib`
---
 pkgs/by-name/zo/zotero/linux.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zo/zotero/linux.nix b/pkgs/by-name/zo/zotero/linux.nix
index b45182f6b8f5..88e572a1077d 100644
--- a/pkgs/by-name/zo/zotero/linux.nix
+++ b/pkgs/by-name/zo/zotero/linux.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
       pciutils
     ]
     + ":"
-    + lib.makeSearchPathOutput "lib" "lib64" [ stdenv.cc.cc ];
+    + lib.makeSearchPathOutput "lib" "lib" [ stdenv.cc.cc ];
 
   desktopItem = makeDesktopItem {
     name = "zotero";

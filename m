From: "Juul-Mc-Goa" <jules.magois.pro@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zotero-beta: fix linux rpath
Date: Sat, 15 Mar 2025 23:06:14 +0000
Message-ID: <390243.patch.801c1a0d1669@nixpkgs.nixlore.dev>
In-Reply-To: <390243@nixpkgs.nixlore.dev>
References: <390243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390243/commits/801c1a0d1669ae3d17e3719721fa19bf8bcdb951
X-GitHub-Login: Juul-Mc-Goa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zotero-beta/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zo/zotero-beta/package.nix b/pkgs/by-name/zo/zotero-beta/package.nix
index 9b4f1eca9b57..268b6d493d18 100644
--- a/pkgs/by-name/zo/zotero-beta/package.nix
+++ b/pkgs/by-name/zo/zotero-beta/package.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
       pciutils
     ]
     + ":"
-    + lib.makeSearchPathOutput "lib" "lib64" [ stdenv.cc.cc ];
+    + lib.makeSearchPathOutput "lib" "lib" [ stdenv.cc.cc ];
 
   desktopItem = makeDesktopItem {
     name = "zotero";

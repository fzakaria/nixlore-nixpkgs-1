From: =?utf-8?q?Gerg=C5=91_M=C3=B3ricz?= <mo.geryy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httpie-desktop: add aarch64-linux support
Date: Sat, 21 Sep 2024 15:58:23 +0000
Message-ID: <343532.patch.5bf02d69a3bb@nixpkgs.nixlore.dev>
In-Reply-To: <343532@nixpkgs.nixlore.dev>
References: <343532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343532/commits/5bf02d69a3bb124c27f5f49d1d6b0c7dc6fb35f6
X-GitHub-Login: mogery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httpie-desktop/package.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ht/httpie-desktop/package.nix b/pkgs/by-name/ht/httpie-desktop/package.nix
index bc318c071135..77bbe53817fd 100644
--- a/pkgs/by-name/ht/httpie-desktop/package.nix
+++ b/pkgs/by-name/ht/httpie-desktop/package.nix
@@ -2,15 +2,23 @@
   appimageTools,
   lib,
   fetchurl,
+  stdenv,
 }:
 appimageTools.wrapType2 rec {
   pname = "httpie-desktop";
   version = "2024.1.2";
 
-  src = fetchurl {
-    url = "https://github.com/httpie/desktop/releases/download/v${version}/HTTPie-${version}.AppImage";
-    hash = "sha256-OOP1l7J2BgO3nOPSipxfwfN/lOUsl80UzYMBosyBHrM=";
-  };
+  src =
+    if stdenv.hostPlatform.system == "aarch64-linux" then
+      fetchurl {
+        url = "https://github.com/httpie/desktop/releases/download/v${version}/HTTPie-${version}-arm64.AppImage";
+        hash = "sha256-RhIyLakCkMUcXvu0sgl5MtV4YXXkqqH1UUS7bptUzww=";
+      }
+    else
+      fetchurl {
+        url = "https://github.com/httpie/desktop/releases/download/v${version}/HTTPie-${version}.AppImage";
+        hash = "sha256-OOP1l7J2BgO3nOPSipxfwfN/lOUsl80UzYMBosyBHrM=";
+      };
 
   meta = with lib; {
     description = "Cross-platform API testing client for humans. Painlessly test REST, GraphQL, and HTTP APIs";
@@ -18,6 +26,9 @@ appimageTools.wrapType2 rec {
     license = licenses.unfree;
     maintainers = with maintainers; [ luftmensch-luftmensch ];
     mainProgram = "httpie-desktop";
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
   };
 }

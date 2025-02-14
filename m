From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harlequin: fix build on aarch64-linux
Date: Fri, 14 Feb 2025 23:21:20 +0000
Message-ID: <382161.patch.cae84c874841@nixpkgs.nixlore.dev>
In-Reply-To: <382161@nixpkgs.nixlore.dev>
References: <382161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382161/commits/cae84c874841e04ae0648a056f302952ada9a8fb
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harlequin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index 2d811b9825b2..6005946cc340 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -79,8 +79,8 @@ python3Packages.buildPythonApplication rec {
       "test_connect_extensions"
       "test_connect_prql"
     ]
-    ++ lib.optionals (stdenv.hostPlatform.system == "aarch64-darwin") [
-      # Test incorrectly tries to load a dylib compiled for x86_64
+    ++ lib.optionals (!stdenv.hostPlatform.isx86_64) [
+      # Test incorrectly tries to load a dylib/so compiled for x86_64
       "test_load_extension"
     ];
 

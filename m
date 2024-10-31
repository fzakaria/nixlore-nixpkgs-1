From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] pyxel: remove stuff already included by apple-sdk
Date: Thu, 31 Oct 2024 19:36:33 +0000
Message-ID: <352699.patch.d4ca0a4783d1@nixpkgs.nixlore.dev>
In-Reply-To: <352699@nixpkgs.nixlore.dev>
References: <352699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352699/commits/d4ca0a4783d13c851ce62852a83c08b142bca50d
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyxel/package.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/by-name/py/pyxel/package.nix b/pkgs/by-name/py/pyxel/package.nix
index 1103dbba4619..b2041d5e7682 100644
--- a/pkgs/by-name/py/pyxel/package.nix
+++ b/pkgs/by-name/py/pyxel/package.nix
@@ -1,12 +1,9 @@
 {
   lib,
-  stdenv,
   python3,
   fetchFromGitHub,
   rustPlatform,
   SDL2,
-  libiconv,
-  darwin,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -44,12 +41,7 @@ python3.pkgs.buildPythonApplication rec {
     bindgenHook
   ];
 
-  buildInputs =
-    [ SDL2 ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      libiconv
-      darwin.apple_sdk.frameworks.IOKit
-    ];
+  buildInputs = [ SDL2 ];
 
   env.NIX_CFLAGS_COMPILE = "-I${lib.getDev SDL2}/include/SDL2";
 

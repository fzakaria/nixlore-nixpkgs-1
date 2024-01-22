From: "Manuel Frischknecht" <manuel.frischknecht@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fontfor: 0.4.1 -> 0.4.2
Date: Mon, 22 Jan 2024 20:53:58 +0000
Message-ID: <283002.patch.324b02b3b642@nixpkgs.nixlore.dev>
In-Reply-To: <283002@nixpkgs.nixlore.dev>
References: <283002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283002/commits/324b02b3b642a478d5172f280e3a995eb2268a31
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update fixes a build failure with rustc >= 1.75
that caused Hydra build failures on unstable.
See: https://github.com/7sDream/fontfor/pull/69
---
 pkgs/tools/misc/fontfor/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/fontfor/default.nix b/pkgs/tools/misc/fontfor/default.nix
index b973317b722e..7eea563e4bbb 100644
--- a/pkgs/tools/misc/fontfor/default.nix
+++ b/pkgs/tools/misc/fontfor/default.nix
@@ -10,13 +10,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "fontfor";
-  version = "0.4.1";
+  version = "0.4.2";
 
   src = fetchFromGitHub {
     owner = "7sDream";
     repo = "fontfor";
     rev = "v${version}";
-    sha256 = "sha256-/UoZ+5X6Csoyqc+RSP0Hree7NtCDs7BjsqcpALxAazc=";
+    hash = "sha256-NeoEeiCsDHaMZn/Pl+fUl9499ru2nFGQRVBjlHwl0/8=";
   };
 
   nativeBuildInputs = [
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage rec {
     freetype
   ];
 
-  cargoHash = "sha256-j1Qf0IKlAUEyiGAUoF7IlEbPIv2pGkn+YMCoFdF9oUE=";
+  cargoHash = "sha256-9/ObVl4KNBodPbNpBJwiJF2mlXPOBL5eO0nEkvOHCK0=";
 
   meta = with lib; {
     description = "Find fonts which can show a specified character and preview them in browser";

From: "JasperSurmont" <jasper@surmont.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bolt-launcher: 0.15.0 -> 0.17.0
Date: Wed, 25 Jun 2025 20:02:20 +0000
Message-ID: <420019.patch.e6b776fa3659@nixpkgs.nixlore.dev>
In-Reply-To: <420019@nixpkgs.nixlore.dev>
References: <420019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420019/commits/e6b776fa3659e6c3f8d1012155283120a105ed13
X-GitHub-Login: JasperSurmont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bolt-launcher/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index aaa943dd779f..ed4788159c1e 100644
--- a/pkgs/by-name/bo/bolt-launcher/package.nix
+++ b/pkgs/by-name/bo/bolt-launcher/package.nix
@@ -38,14 +38,14 @@ in
 let
   bolt = stdenv.mkDerivation (finalAttrs: {
     pname = "bolt-launcher";
-    version = "0.15.0";
+    version = "0.17.0";
 
     src = fetchFromGitHub {
       owner = "AdamCake";
       repo = "bolt";
       tag = finalAttrs.version;
       fetchSubmodules = true;
-      hash = "sha256-zEExwQRzDmV0xd3lcxFE2ZVfkyTFYZQe3/c0IWJ9C/c=";
+      hash = "sha256-RlWJcxSCKTbj6MNeQwweu20rPBQGzumEk42MtTAhGRU=";
     };
 
     nativeBuildInputs = [
@@ -115,6 +115,7 @@ buildFHSEnv {
       xorg.libSM
       xorg.libXxf86vm
       xorg.libX11
+      xorg.libXext
       glib
       pango
       cairo
@@ -123,6 +124,7 @@ buildFHSEnv {
       libcap
       libsecret
       SDL2
+      sdl3
       libGL
     ])
     ++ lib.optionals enableRS3 (

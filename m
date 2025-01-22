From: "Nadia Holmquist Pedersen" <nadia@nhp.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sdl3: 3.1.8 -> 3.2.0
Date: Wed, 22 Jan 2025 13:24:35 +0000
Message-ID: <375829.patch.e8e654d6325a@nixpkgs.nixlore.dev>
In-Reply-To: <375829@nixpkgs.nixlore.dev>
References: <375829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375829/commits/e8e654d6325a931efa55f354168e9c596443bee2
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl3/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index a160935701fb..feaf44783728 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -51,7 +51,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sdl3";
-  version = "3.1.8";
+  version = "3.2.0";
 
   outputs = [
     "lib"
@@ -62,8 +62,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "libsdl-org";
     repo = "SDL";
-    tag = "preview-${finalAttrs.version}";
-    hash = "sha256-yfnW5y99EegifRavvZWmXPH2NFPKWoe90RmGDGk6PI4=";
+    tag = "release-${finalAttrs.version}";
+    hash = "sha256-gVLZPuXtMdFhylxh3+LC/SJCaQiOwZpbVcBGctyGGYY=";
   };
 
   postPatch =
@@ -213,13 +213,13 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = nix-update-script {
       extraArgs = [
         "--version-regex"
-        "'preview-(.*)'"
+        "'release-(.*)'"
       ];
     };
   };
 
   meta = {
-    description = "Cross-platform development library (Preview version)";
+    description = "Cross-platform development library";
     homepage = "https://libsdl.org";
     changelog = "https://github.com/libsdl-org/SDL/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.zlib;

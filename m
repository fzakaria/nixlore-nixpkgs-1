From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] teetertorture: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:13:45 +0000
Message-ID: <601254.patch.6dfeb6d515d2@nixpkgs.nixlore.dev>
In-Reply-To: <601254@nixpkgs.nixlore.dev>
References: <601254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601254/commits/6dfeb6d515d21824316a02a77a5de795fe04eebc
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/teetertorture/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/te/teetertorture/package.nix b/pkgs/by-name/te/teetertorture/package.nix
index df7a98ff1f6d..7a7fc1116122 100644
--- a/pkgs/by-name/te/teetertorture/package.nix
+++ b/pkgs/by-name/te/teetertorture/package.nix
@@ -15,6 +15,9 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "175gdbkx3m82icyzvwpyzs4v2fd69c695k5n8ca0lnjv81wnw2hr";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     SDL
     SDL_image
@@ -31,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   patchPhase = ''
     sed -i '/free(home)/d' src/teetertorture.c
+    substituteInPlace Makefile \
+      --replace-fail "sdl-config" "${lib.getExe' (lib.getDev SDL) "sdl-config"}"
   '';
 
   installPhase = ''

From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] kobodeluxe: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:13:39 +0000
Message-ID: <601254.patch.c63af15dcf83@nixpkgs.nixlore.dev>
In-Reply-To: <601254@nixpkgs.nixlore.dev>
References: <601254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601254/commits/c63af15dcf83ed88d05863734451caf4580a7071
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kobodeluxe/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ko/kobodeluxe/package.nix b/pkgs/by-name/ko/kobodeluxe/package.nix
index 6be5b8b85cba..1ecc2a515d28 100644
--- a/pkgs/by-name/ko/kobodeluxe/package.nix
+++ b/pkgs/by-name/ko/kobodeluxe/package.nix
@@ -16,6 +16,9 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0f7b910a399d985437564af8c5d81d6dcf22b96b26b01488d72baa6a6fdb5c2c";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     SDL
     SDL_image
@@ -23,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
   ];
 
+  configureFlags = [ "SDL_CONFIG=${lib.getExe' (lib.getDev SDL) "sdl-config"}" ];
+
   prePatch = ''
     sed -e 's/char \*tok/const char \*tok/' -i graphics/window.cpp
   '';

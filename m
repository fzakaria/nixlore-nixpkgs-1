From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] bloodspilot-client: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:02:35 +0000
Message-ID: <600992.patch.f6e11f66cd4a@nixpkgs.nixlore.dev>
In-Reply-To: <600992@nixpkgs.nixlore.dev>
References: <600992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600992/commits/f6e11f66cd4abd7b9a3a9eb8d5e4e8dbb6b5ac37
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bloodspilot-client/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/bl/bloodspilot-client/package.nix b/pkgs/by-name/bl/bloodspilot-client/package.nix
index 7a8e58586e87..ba52c19b6e91 100644
--- a/pkgs/by-name/bl/bloodspilot-client/package.nix
+++ b/pkgs/by-name/bl/bloodspilot-client/package.nix
@@ -23,6 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [ ./bloodspilot-sdl-window-fix.patch ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     libx11
     SDL
@@ -34,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
+  configureFlags = [ "SDL_CONFIG=${lib.getExe' (lib.getDev SDL) "sdl-config"}" ];
+
   env.NIX_LDFLAGS = "-lX11";
 
   meta = {

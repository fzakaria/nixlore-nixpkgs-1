From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] lbreakout2: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:13:40 +0000
Message-ID: <601254.patch.969b6a4d7f23@nixpkgs.nixlore.dev>
In-Reply-To: <601254@nixpkgs.nixlore.dev>
References: <601254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601254/commits/969b6a4d7f230b14da0768bd3e9c02e7e9068f23
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lb/lbreakout2/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/lb/lbreakout2/package.nix b/pkgs/by-name/lb/lbreakout2/package.nix
index cc6aa9ccaf75..1db23e38978f 100644
--- a/pkgs/by-name/lb/lbreakout2/package.nix
+++ b/pkgs/by-name/lb/lbreakout2/package.nix
@@ -28,8 +28,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     (lib.enableFeature (!stdenv.hostPlatform.isDarwin) "sdltest")
+    "SDL_CONFIG=${lib.getExe' (lib.getDev SDL) "sdl-config"}"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     SDL
     SDL_mixer

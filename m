From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] barrage: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:13:37 +0000
Message-ID: <601254.patch.06540ea90f79@nixpkgs.nixlore.dev>
In-Reply-To: <601254@nixpkgs.nixlore.dev>
References: <601254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601254/commits/06540ea90f7996e95dcf29f3b962354d6bbe5fbe
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/barrage/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/barrage/package.nix b/pkgs/by-name/ba/barrage/package.nix
index 4b76b6dbbc09..6c46188d1486 100644
--- a/pkgs/by-name/ba/barrage/package.nix
+++ b/pkgs/by-name/ba/barrage/package.nix
@@ -20,7 +20,13 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "void refresh_screen()" "void refresh_screen(SDL_Surface *screen)"
   '';
 
-  configureFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "--disable-sdltest" ];
+  configureFlags = [
+    "SDL_CONFIG=${lib.getExe' (lib.getDev SDL) "sdl-config"}"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "--disable-sdltest" ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   buildInputs = [
     SDL

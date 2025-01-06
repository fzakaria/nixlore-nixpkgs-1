From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] remmina: remove obsolete `TARGET_OS_*` workaround
Date: Mon, 06 Jan 2025 00:50:47 +0000
Message-ID: <371310.patch.07464c4dca6f@nixpkgs.nixlore.dev>
In-Reply-To: <371310@nixpkgs.nixlore.dev>
References: <371310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371310/commits/07464c4dca6f10b8f3197552eb9b76bd59cc5797
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/remote/remmina/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/networking/remote/remmina/default.nix b/pkgs/applications/networking/remote/remmina/default.nix
index ba512da0c6aa..394bccb19fe1 100644
--- a/pkgs/applications/networking/remote/remmina/default.nix
+++ b/pkgs/applications/networking/remote/remmina/default.nix
@@ -125,11 +125,6 @@ stdenv.mkDerivation (finalAttrs: {
       "-DWITH_ICON_CACHE=OFF"
     ];
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin (toString [
-    "-DTARGET_OS_IPHONE=0"
-    "-DTARGET_OS_WATCH=0"
-  ]);
-
   dontWrapQtApps = true;
 
   preFixup = ''

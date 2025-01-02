From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] freedroidrpg: fix cross build
Date: Thu, 02 Jan 2025 14:38:37 +0000
Message-ID: <370256.patch.639b190d8254@nixpkgs.nixlore.dev>
In-Reply-To: <370256@nixpkgs.nixlore.dev>
References: <370256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370256/commits/639b190d8254478387b0116336897fd92bbcf331
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freedroidrpg/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fr/freedroidrpg/package.nix b/pkgs/by-name/fr/freedroidrpg/package.nix
index 9be15316e687..021abb8c7e9b 100644
--- a/pkgs/by-name/fr/freedroidrpg/package.nix
+++ b/pkgs/by-name/fr/freedroidrpg/package.nix
@@ -56,6 +56,8 @@ stdenv.mkDerivation {
     zlib
   ] ++ lib.optional stdenv.hostPlatform.isDarwin libiconv;
 
+  env.SDL_CONFIG = lib.getExe' SDL.dev "sdl-config";
+
   enableParallelBuilding = true;
 
   meta = with lib; {

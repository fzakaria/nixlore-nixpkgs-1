From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] game-music-emu: fix hash
Date: Thu, 10 Jul 2025 13:31:21 +0000
Message-ID: <424058.patch.4ae4ca60d85e@nixpkgs.nixlore.dev>
In-Reply-To: <424058@nixpkgs.nixlore.dev>
References: <424058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424058/commits/4ae4ca60d85e732f6c09d1cd9cdfb060acac8fbe
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what the hash here refers to, but it substitutes, and it
contains a version of the source that still tries to link with
libubsan, so the build fails.

Fixes: e65c57cbbc5d ("game-music-emu: 0.6.3 -> 0.6.4 | source migration")
---
 pkgs/by-name/ga/game-music-emu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/game-music-emu/package.nix b/pkgs/by-name/ga/game-music-emu/package.nix
index 0328094cb148..ca782008a7b9 100644
--- a/pkgs/by-name/ga/game-music-emu/package.nix
+++ b/pkgs/by-name/ga/game-music-emu/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     owner = "libgme";
     repo = "game-music-emu";
     tag = version;
-    hash = "sha256-XmPcFfKsEe07hH7f0xMs9hRJshOO/p58Zm9fYsmCCoA=";
+    hash = "sha256-qGNWFFUUjv2R5e/nQrriAyDJCARISqNB8e5/1zEJ3fk=";
   };
   nativeBuildInputs = [
     cmake

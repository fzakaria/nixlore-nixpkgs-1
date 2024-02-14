From: "erebfaer" <erebfaer@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] starsector: added missing build input
Date: Wed, 14 Feb 2024 03:44:24 +0000
Message-ID: <288705.patch.d1eb5f6a7ec0@nixpkgs.nixlore.dev>
In-Reply-To: <288705@nixpkgs.nixlore.dev>
References: <288705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288705/commits/d1eb5f6a7ec047293d802aec87c0b8e8500e644d
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3f916c8d59ab7d8e4c9b9cc107f4711064a7b3cf)

Reason: adds missing dependency required to run the game
---
 pkgs/games/starsector/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/starsector/default.nix b/pkgs/games/starsector/default.nix
index e1bc4a8dbbcf..2d70022049e1 100644
--- a/pkgs/games/starsector/default.nix
+++ b/pkgs/games/starsector/default.nix
@@ -1,6 +1,7 @@
 { lib
 , fetchzip
 , libXxf86vm
+, libGL
 , makeWrapper
 , openal
 , openjdk
@@ -21,7 +22,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ copyDesktopItems makeWrapper ];
-  buildInputs = [ xorg.libXxf86vm openal ];
+  buildInputs = [ xorg.libXxf86vm openal libGL ];
 
   dontBuild = true;
 

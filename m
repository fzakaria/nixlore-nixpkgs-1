From: "erebfaer" <erebfaer@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starsector: added missing build input
Date: Sun, 03 Dec 2023 09:20:20 +0000
Message-ID: <271829.patch.2ece4a9248ee@nixpkgs.nixlore.dev>
In-Reply-To: <271829@nixpkgs.nixlore.dev>
References: <271829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271829/commits/2ece4a9248ee16c02214a417f8bbdb4feef4686b
X-GitHub-Login: erebfaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 

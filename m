From: "rafaelrc7" <contact@rafaelrc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] starsector: add missing runtime dependency xrandr
Date: Wed, 14 Feb 2024 03:44:25 +0000
Message-ID: <288705.patch.0455be6eff01@nixpkgs.nixlore.dev>
In-Reply-To: <288705@nixpkgs.nixlore.dev>
References: <288705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288705/commits/0455be6eff01920fc47af19b858c252d61b42ac7
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The starsector game is made using LWJGL, which depends on xrandr. The
library runs `xrandr -q` and parses its output to get screen
resolutions. Thus, if the binary is missing, the game will crash on
startup.

https://github.com/LWJGL/lwjgl/blob/master/src/java/org/lwjgl/opengl/XRandR.java#L72
(cherry picked from commit df68e79bcf0aa7ee141bfc0aa4395c3cddef91f1)

Reason: adds missing dependency required to run the game
---
 pkgs/games/starsector/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/starsector/default.nix b/pkgs/games/starsector/default.nix
index 2d70022049e1..4ccf6578d6e9 100644
--- a/pkgs/games/starsector/default.nix
+++ b/pkgs/games/starsector/default.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     ln -s $out/graphics/ui/s_icon64.png $out/share/icons/hicolor/64x64/apps/starsector.png
 
     wrapProgram $out/share/starsector/starsector.sh \
-      --prefix PATH : ${lib.makeBinPath [ openjdk ]} \
+      --prefix PATH : ${lib.makeBinPath [ openjdk xorg.xrandr ]} \
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs} \
       --run 'mkdir -p ''${XDG_DATA_HOME:-~/.local/share}/starsector' \
       --chdir "$out/share/starsector"

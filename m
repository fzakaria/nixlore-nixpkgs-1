From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] retroarch-bare: remove top-level `with lib` in meta
Date: Sat, 23 Nov 2024 11:44:59 +0000
Message-ID: <358405.patch.2d0d7ee55aca@nixpkgs.nixlore.dev>
In-Reply-To: <358405@nixpkgs.nixlore.dev>
References: <358405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358405/commits/2d0d7ee55aca25cc6fef074fa27e1c762af4fd40
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroarch-bare/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/re/retroarch-bare/package.nix b/pkgs/by-name/re/retroarch-bare/package.nix
index d83e4b226258..9de1b19b6179 100644
--- a/pkgs/by-name/re/retroarch-bare/package.nix
+++ b/pkgs/by-name/re/retroarch-bare/package.nix
@@ -169,19 +169,19 @@ stdenv.mkDerivation rec {
       };
   };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://libretro.com";
     description = "Multi-platform emulator frontend for libretro cores";
-    license = licenses.gpl3Plus;
-    platforms = platforms.unix;
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
     changelog = "https://github.com/libretro/RetroArch/blob/v${version}/CHANGES.md";
     maintainers =
-      with maintainers;
-      teams.libretro.members
-      ++ [
+      with lib.maintainers;
+      [
         matthewbauer
         kolbycrouch
-      ];
+      ]
+      ++ lib.teams.libretro.members;
     mainProgram = "retroarch";
     # If you want to (re)-add support for macOS, see:
     # https://docs.libretro.com/development/retroarch/compilation/osx/

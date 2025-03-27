From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro: fix default meta and passthru
Date: Thu, 27 Mar 2025 22:09:09 +0000
Message-ID: <393840.patch.4c9ea5f89fb7@nixpkgs.nixlore.dev>
In-Reply-To: <393840@nixpkgs.nixlore.dev>
References: <393840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393840/commits/4c9ea5f89fb712b76eb3fc14169eabab3aa3c8da
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They're being overwritten by whatever was called in mkLibretroCore
instead of merging the result.
---
 .../emulators/libretro/mkLibretroCore.nix     | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/mkLibretroCore.nix b/pkgs/applications/emulators/libretro/mkLibretroCore.nix
index da4d73bb121e..35ad4776ef89 100644
--- a/pkgs/applications/emulators/libretro/mkLibretroCore.nix
+++ b/pkgs/applications/emulators/libretro/mkLibretroCore.nix
@@ -33,11 +33,13 @@ let
     "zlib"
 
     "core"
-    "makefile"
     "extraBuildInputs"
     "extraNativeBuildInputs"
     "libretroCore"
+    "makefile"
     "normalizeCore"
+    "passthru"
+    "meta"
   ];
 in
 stdenv.mkDerivation (
@@ -88,15 +90,12 @@ stdenv.mkDerivation (
       updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
     } // (args.passthru or { });
 
-    meta =
-      with lib;
-      {
-        inherit mainProgram;
-        inherit (retroarch-bare.meta) platforms;
-        homepage = "https://www.libretro.com/";
-        maintainers = with maintainers; teams.libretro.members;
-      }
-      // (args.meta or { });
+    meta = {
+      inherit mainProgram;
+      inherit (retroarch-bare.meta) platforms;
+      homepage = "https://www.libretro.com/";
+      maintainers = with lib.maintainers; [ ] ++ lib.teams.libretro.members;
+    } // (args.meta or { });
   }
   // extraArgs
 )

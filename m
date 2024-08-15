From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] doomretro: migrate to by-name
Date: Thu, 15 Aug 2024 02:20:44 +0000
Message-ID: <334752.patch.40d9cf0c869c@nixpkgs.nixlore.dev>
In-Reply-To: <334752@nixpkgs.nixlore.dev>
References: <334752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334752/commits/40d9cf0c869c014b5954119a2159cbe80ec86e6b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doomretro/package.nix       | 78 +++++++++++++++++++++
 pkgs/games/doom-ports/doomretro/default.nix | 75 --------------------
 pkgs/top-level/all-packages.nix             |  4 --
 3 files changed, 78 insertions(+), 79 deletions(-)
 create mode 100644 pkgs/by-name/do/doomretro/package.nix
 delete mode 100644 pkgs/games/doom-ports/doomretro/default.nix

diff --git a/pkgs/by-name/do/doomretro/package.nix b/pkgs/by-name/do/doomretro/package.nix
new file mode 100644
index 000000000000..f7295496f2cd
--- /dev/null
+++ b/pkgs/by-name/do/doomretro/package.nix
@@ -0,0 +1,78 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, SDL2
+, SDL2_image
+, SDL2_mixer
+, darwin
+}:
+
+let
+  inherit (darwin.apple_sdk.frameworks) Cocoa;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "doomretro";
+  version = "5.4";
+
+  src = fetchFromGitHub {
+    owner = "bradharding";
+    repo = "doomretro";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-IOv58BmJvJtO7MMbrvf52MPYI0zjmPuRK7mcTwmBEY0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    SDL2
+    SDL2_image
+    SDL2_mixer
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    Cocoa
+  ];
+
+  meta = {
+    homepage = "https://www.doomretro.com/";
+    description = "Classic, refined DOOM source port";
+    mainProgram = "doomretro";
+    longDescription = ''
+      DOOM Retro is the classic, refined DOOM source port for Windows PC. It
+      represents how I like my DOOM to be today, in all its dark and gritty,
+      unapologetically pixelated glory. I have strived to craft a unique and
+      cohesive set of compelling features, while continuing to uphold my respect
+      for that classic, nostalgic DOOM experience many of us, after all this
+      time, still hold dear.
+
+      DOOM Retro has been under relentless, meticulous development since its
+      debut on December 10, 2013 commemorating DOOM's 20th anniversary, and it
+      has absolutely no intention of stopping. Its source code was originally
+      derived from Chocolate DOOM but is now very much its own beast. It does
+      include the usual, necessary enhancements that you'll find in all those
+      other DOOM source ports out there, but it also has many of its own cool,
+      original ideas that continues to set itself apart.
+
+      DOOM Retro is and always will be intentionally minimalistic in its
+      approach, and does a few things differently. It supports all vanilla,
+      limit removing, BOOM, MBF and MBF21-compatible maps and mods. In order to
+      freely implement certain features, and due to the nature of DOOM demos,
+      DOOM Retro does not support their recording or playback.
+
+      DOOM Retro is singleplayer only. Written in C, and released as free, open
+      source software under version 3 of the GNU General Public License, DOOM
+      Retro's 100,000 or so lines of code are diligently maintained in this
+      public Git repository and regularly compiled into both 32 and 64-bit
+      Windows apps using Microsoft Visual Studio Community 2022. Although next
+      to no support is provided, DOOM Retro's source code may also be compiled
+      and run under Linux and macOS.
+    '';
+    changelog = "https://github.com/bradharding/doomretro/releases/tag/${finalAttrs.src.rev}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/games/doom-ports/doomretro/default.nix b/pkgs/games/doom-ports/doomretro/default.nix
deleted file mode 100644
index 794f3c7194ff..000000000000
--- a/pkgs/games/doom-ports/doomretro/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, pkg-config
-, SDL2
-, SDL2_image
-, SDL2_mixer
-, Cocoa
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "doomretro";
-  version = "5.4";
-
-  src = fetchFromGitHub {
-    owner = "bradharding";
-    repo = "doomretro";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-IOv58BmJvJtO7MMbrvf52MPYI0zjmPuRK7mcTwmBEY0=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    SDL2
-    SDL2_image
-    SDL2_mixer
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    Cocoa
-  ];
-
-  meta = {
-    homepage = "https://www.doomretro.com/";
-    description = "Classic, refined DOOM source port";
-    mainProgram = "doomretro";
-    longDescription = ''
-      DOOM Retro is the classic, refined DOOM source port for Windows PC. It
-      represents how I like my DOOM to be today, in all its dark and gritty,
-      unapologetically pixelated glory. I have strived to craft a unique and
-      cohesive set of compelling features, while continuing to uphold my respect
-      for that classic, nostalgic DOOM experience many of us, after all this
-      time, still hold dear.
-
-      DOOM Retro has been under relentless, meticulous development since its
-      debut on December 10, 2013 commemorating DOOM's 20th anniversary, and it
-      has absolutely no intention of stopping. Its source code was originally
-      derived from Chocolate DOOM but is now very much its own beast. It does
-      include the usual, necessary enhancements that you'll find in all those
-      other DOOM source ports out there, but it also has many of its own cool,
-      original ideas that continues to set itself apart.
-
-      DOOM Retro is and always will be intentionally minimalistic in its
-      approach, and does a few things differently. It supports all vanilla,
-      limit removing, BOOM, MBF and MBF21-compatible maps and mods. In order to
-      freely implement certain features, and due to the nature of DOOM demos,
-      DOOM Retro does not support their recording or playback.
-
-      DOOM Retro is singleplayer only. Written in C, and released as free, open
-      source software under version 3 of the GNU General Public License, DOOM
-      Retro's 100,000 or so lines of code are diligently maintained in this
-      public Git repository and regularly compiled into both 32 and 64-bit
-      Windows apps using Microsoft Visual Studio Community 2022. Although next
-      to no support is provided, DOOM Retro's source code may also be compiled
-      and run under Linux and macOS.
-    '';
-    changelog = "https://github.com/bradharding/doomretro/releases/tag/${finalAttrs.src.rev}";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c2031b4382b9..44af45f82e30 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35414,10 +35414,6 @@ with pkgs;
 
   doomseeker = qt5.callPackage ../games/doom-ports/doomseeker { };
 
-  doomretro = callPackage ../games/doom-ports/doomretro {
-    inherit (darwin.apple_sdk.frameworks) Cocoa;
-  };
-
   doomrunner = qt5.callPackage ../games/doom-ports/doomrunner { };
 
   chocolate-doom = callPackage ../games/doom-ports/chocolate-doom { };

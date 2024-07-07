From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ukmm: fix running on x11
Date: Sun, 07 Jul 2024 00:07:56 +0000
Message-ID: <325139.patch.f88960c7b6a1@nixpkgs.nixlore.dev>
In-Reply-To: <325139@nixpkgs.nixlore.dev>
References: <325139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325139/commits/f88960c7b6a18483791535dac0b133566759ba70
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also switches from using LD_LIBRARY_PATH to RUSTFLAGS to include
required runtime libraries.
---
 pkgs/tools/games/ukmm/default.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/games/ukmm/default.nix b/pkgs/tools/games/ukmm/default.nix
index dcfe3082c911..a13f65553e6e 100644
--- a/pkgs/tools/games/ukmm/default.nix
+++ b/pkgs/tools/games/ukmm/default.nix
@@ -5,6 +5,7 @@
 , pkg-config
 , wrapGAppsHook3
 , libglvnd
+, libxkbcommon
 , nix-update-script
 }:
 
@@ -35,9 +36,21 @@ rustPlatform.buildRustPackage rec {
     wrapGAppsHook3
   ];
 
-  preFixup = ''
-    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libglvnd ]})
-  '';
+  buildInputs = [
+    libglvnd
+    libxkbcommon
+  ];
+
+  # Force linking to libEGL, which is always dlopen()ed, and to
+  # libwayland-client & libxkbcommon, which is dlopen()ed based on the
+  # winit backend.
+  RUSTFLAGS = map (a: "-C link-arg=${a}") [
+    "-Wl,--push-state,--no-as-needed"
+    "-lEGL"
+    "-lwayland-client"
+    "-lxkbcommon"
+    "-Wl,--pop-state"
+  ];
 
   cargoTestFlags = [
     "--all"

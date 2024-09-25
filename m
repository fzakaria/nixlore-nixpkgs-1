From: "Aaron Honeycutt" <aaronhoneycutt@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix build issue but has the NoWayland error when running it
Date: Wed, 25 Sep 2024 16:50:28 +0000
Message-ID: <344475.patch.c069afd95850@nixpkgs.nixlore.dev>
In-Reply-To: <344475@nixpkgs.nixlore.dev>
References: <344475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344475/commits/c069afd95850a4a9995aafc9197facb63076a0ba
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-files/package.nix | 25 ++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-files/package.nix b/pkgs/by-name/co/cosmic-files/package.nix
index fb2e26bb9101..5d94c36f8438 100644
--- a/pkgs/by-name/co/cosmic-files/package.nix
+++ b/pkgs/by-name/co/cosmic-files/package.nix
@@ -3,6 +3,8 @@
 , fetchFromGitHub
 , rustPlatform
 , makeBinaryWrapper
+, mesa
+, libglvnd
 , cosmic-icons
 , just
 , pkg-config
@@ -54,7 +56,7 @@ rustPlatform.buildRustPackage rec {
   '';
 
   nativeBuildInputs = [ just pkg-config makeBinaryWrapper ];
-  buildInputs = [ glib libxkbcommon wayland ];
+  buildInputs = [ glib libglvnd mesa libxkbcommon wayland ];
 
   dontUseJustBuild = true;
 
@@ -70,11 +72,22 @@ rustPlatform.buildRustPackage rec {
     "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-files-applet"
   ];
 
-  # LD_LIBRARY_PATH can be removed once tiny-xlib is bumped above 0.2.2
-  postInstall = ''
-    wrapProgram "$out/bin/cosmic-files" \
-      --suffix XDG_DATA_DIRS : "${cosmic-icons}/share" \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ xorg.libX11 xorg.libXcursor xorg.libXrandr xorg.libXi wayland ]}
+  # TODO: remove next two phases if these packages ever stop requiring mutually exclusive features
+  # Credit to lilyinstarlight
+  buildPhase = ''
+    baseCargoBuildFlags="$cargoBuildFlags"
+    cargoBuildFlags="$baseCargoBuildFlags --package cosmic-files"
+    runHook cargoBuildHook
+    cargoBuildFlags="$baseCargoBuildFlags --package cosmic-files-applet"
+    runHook cargoBuildHook
+  '';
+
+  checkPhase = ''
+    baseCargoTestFlags="$cargoTestFlags"
+    cargoTestFlags="$baseCargoTestFlags --package cosmic-files"
+    runHook cargoCheckHook
+    cargoTestFlags="$baseCargoTestFlags --package cosmic-files-applet"
+    runHook cargoCheckHook
   '';
 
   meta = with lib; {

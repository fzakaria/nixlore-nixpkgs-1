From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cage: modernize
Date: Sun, 20 Apr 2025 03:27:01 +0000
Message-ID: <400244.patch.3ced20c6c257@nixpkgs.nixlore.dev>
In-Reply-To: <400244@nixpkgs.nixlore.dev>
References: <400244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400244/commits/3ced20c6c25715a421745bf137d4e7fdf0c7e2ff
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/cage/default.nix          | 20 +++++++++----------
 pkgs/top-level/all-packages.nix               |  4 +---
 2 files changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/window-managers/cage/default.nix b/pkgs/applications/window-managers/cage/default.nix
index adfa29198ed4..d11cb43ba4fd 100644
--- a/pkgs/applications/window-managers/cage/default.nix
+++ b/pkgs/applications/window-managers/cage/default.nix
@@ -8,7 +8,7 @@
   wayland-scanner,
   scdoc,
   makeWrapper,
-  wlroots,
+  wlroots_0_18,
   wayland,
   wayland-protocols,
   pixman,
@@ -21,14 +21,14 @@
   nixosTests,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "cage";
   version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "cage-kiosk";
     repo = "cage";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-2SFtz62z0EF8cpFTC6wGi125MD4a5mkXqP/C+7fH+3g=";
   };
 
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    wlroots
+    wlroots_0_18
     wayland
     wayland-protocols
     pixman
@@ -57,19 +57,19 @@ stdenv.mkDerivation rec {
     libX11
   ];
 
-  postFixup = lib.optionalString wlroots.enableXWayland ''
+  postFixup = lib.optionalString wlroots_0_18.enableXWayland ''
     wrapProgram $out/bin/cage --prefix PATH : "${xwayland}/bin"
   '';
 
   # Tests Cage using the NixOS module by launching xterm:
   passthru.tests.basic-nixos-module-functionality = nixosTests.cage;
 
-  meta = with lib; {
+  meta = {
     description = "Wayland kiosk that runs a single, maximized application";
     homepage = "https://www.hjdskes.nl/projects/cage/";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ primeos ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ primeos ];
     mainProgram = "cage";
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 548a6291147d..d006489cf50e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13822,9 +13822,7 @@ with pkgs;
 
   breezy = with python3Packages; toPythonApplication breezy;
 
-  cage = callPackage ../applications/window-managers/cage {
-    wlroots = wlroots_0_18;
-  };
+  cage = callPackage ../applications/window-managers/cage { };
 
   calf = callPackage ../applications/audio/calf {
     inherit (gnome2) libglade;

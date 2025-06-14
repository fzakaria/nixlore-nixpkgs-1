From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] freecad: remove explicit wayland version
Date: Sat, 14 Jun 2025 17:01:37 +0000
Message-ID: <416741.patch.34a33ec1bf0e@nixpkgs.nixlore.dev>
In-Reply-To: <416741@nixpkgs.nixlore.dev>
References: <416741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416741/commits/34a33ec1bf0e19457ac3f14c9e3932f840ab0093
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt will figure out which platform plugin to use. Many of our packages already
explicitly unset `QT_QPA_PLATFORM`, it makes little sense to force it here.
---
 pkgs/by-name/fr/freecad/package.nix | 3 +--
 pkgs/top-level/aliases.nix          | 1 +
 pkgs/top-level/all-packages.nix     | 2 --
 3 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 0b1ae7617ae7..613d7d3c709b 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -31,7 +31,6 @@
   xercesc,
   yaml-cpp,
   zlib,
-  withWayland ? false,
   qt6,
   nix-update-script,
 }:
@@ -162,7 +161,7 @@ freecad-utils.makeCustomizable (
     qtWrapperArgs = [
       "--set COIN_GL_NO_CURRENT_CONTEXT_CHECK 1"
       "--prefix PATH : ${libredwg}/bin"
-    ] ++ lib.optionals (!withWayland) [ "--set QT_QPA_PLATFORM xcb" ];
+    ];
 
     postFixup = ''
       mv $out/share/doc $out
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 389bc727fe07..6df3b84edaf5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -697,6 +697,7 @@ mapAliases {
   framework-system-tools = framework-tool; # added 2023-12-09
   francis = kdePackages.francis; # added 2024-07-13
   freecad-qt6 = freecad; # added 2025-06-14
+  freecad-wayland = freecad; # added 2025-06-14
   freerdp3 = freerdp; # added 2025-03-25
   freerdpUnstable = freerdp; # added 2025-03-25
   frostwire = throw "frostwire was removed, as it was broken due to reproducibility issues, use `frostwire-bin` package instead."; # added 2024-05-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 84afe12e8175..bcc92c35afd5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14954,8 +14954,6 @@ with pkgs;
 
   flightgear = libsForQt5.callPackage ../games/flightgear { };
 
-  freecad-wayland = freecad.override { withWayland = true; };
-
   freeciv = callPackage ../games/freeciv {
     sdl2Client = false;
     gtkClient = true;

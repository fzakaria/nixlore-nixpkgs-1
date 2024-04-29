From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] swayfx-unwrapped: 0.3.2 -> 0.4
Date: Mon, 29 Apr 2024 19:11:01 +0000
Message-ID: <307813.patch.32615dea4983@nixpkgs.nixlore.dev>
In-Reply-To: <307813@nixpkgs.nixlore.dev>
References: <307813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307813/commits/32615dea4983a4e1121a82acf09e31db8f0a38eb
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swayfx-unwrapped/package.nix | 31 ++++++++++----------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/sw/swayfx-unwrapped/package.nix b/pkgs/by-name/sw/swayfx-unwrapped/package.nix
index e704fcd7db35..dba0b992d298 100644
--- a/pkgs/by-name/sw/swayfx-unwrapped/package.nix
+++ b/pkgs/by-name/sw/swayfx-unwrapped/package.nix
@@ -22,9 +22,10 @@
   json_c,
   libevdev,
   scdoc,
+  scenefx,
   wayland-scanner,
   xcbutilwm,
-  wlroots_0_16,
+  wlroots,
   # Used by the NixOS module:
   isNixOS ? false,
   enableXWayland ? true,
@@ -32,9 +33,6 @@
   trayEnabled ? systemdSupport,
 }:
 
-let
-  wlroots = wlroots_0_16;
-in
 stdenv.mkDerivation (finalAttrs: {
   inherit
     enableXWayland
@@ -44,13 +42,13 @@ stdenv.mkDerivation (finalAttrs: {
     ;
 
   pname = "swayfx-unwrapped";
-  version = "0.3.2";
+  version = "0.4";
 
   src = fetchFromGitHub {
     owner = "WillPower3309";
     repo = "swayfx";
-    rev = finalAttrs.version;
-    sha256 = "sha256-Gwewb0yDVhEBrefSSGDf1hLtpWcntzifPCPJQhqLqI0=";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-VT+JjQPqCIdtaLeSnRiZ3rES0KgDJR7j5Byxr+d6oRg=";
   };
 
   patches =
@@ -80,24 +78,25 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
-    wayland-scanner
     scdoc
+    wayland-scanner
   ];
 
   buildInputs = [
-    libGL
-    wayland
-    libxkbcommon
-    pcre2
+    cairo
+    gdk-pixbuf
     json_c
+    libdrm
     libevdev
-    pango
-    cairo
+    libGL
     libinput
-    gdk-pixbuf
     librsvg
+    libxkbcommon
+    pango
+    pcre2
+    scenefx
+    wayland
     wayland-protocols
-    libdrm
     (wlroots.override { inherit (finalAttrs) enableXWayland; })
   ] ++ lib.optionals finalAttrs.enableXWayland [ xcbutilwm ];
 

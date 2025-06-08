From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce.libxfce4windowing: 4.20.2 -> 4.20.3
Date: Sun, 08 Jun 2025 11:39:28 +0000
Message-ID: <414992.patch.5f4effe80424@nixpkgs.nixlore.dev>
In-Reply-To: <414992@nixpkgs.nixlore.dev>
References: <414992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414992/commits/5f4effe804243ebf55a38d196e15e8c14e94c186
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/xfce/libxfce4windowing/-/compare/libxfce4windowing-4.20.2...libxfce4windowing-4.20.3
---
 pkgs/desktops/xfce/core/libxfce4windowing/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/core/libxfce4windowing/default.nix b/pkgs/desktops/xfce/core/libxfce4windowing/default.nix
index a79d48d52927..0112316d4c83 100644
--- a/pkgs/desktops/xfce/core/libxfce4windowing/default.nix
+++ b/pkgs/desktops/xfce/core/libxfce4windowing/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   mkXfceDerivation,
+  python3,
   wayland-scanner,
   glib,
   gtk3,
@@ -22,12 +23,13 @@
 mkXfceDerivation {
   category = "xfce";
   pname = "libxfce4windowing";
-  version = "4.20.2";
+  version = "4.20.3";
 
-  sha256 = "sha256-Xw1hs854K5dZCAYoBMoqJzdSxPRFUYqEpWxg4DLSK5Q=";
+  sha256 = "sha256-l58cTz28UPSVfoIpjBCoSwcqdUJfG9e4UlhVYPyEeAs=";
 
   nativeBuildInputs =
     [
+      python3
       wayland-scanner
     ]
     ++ lib.optionals withIntrospection [
@@ -46,6 +48,10 @@ mkXfceDerivation {
     wlr-protocols
   ];
 
+  postPatch = ''
+    patchShebangs xdt-gen-visibility
+  '';
+
   meta = {
     description = "Windowing concept abstraction library for X11 and Wayland";
     license = lib.licenses.lgpl21Plus;

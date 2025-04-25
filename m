From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dosbox: fix cross
Date: Fri, 25 Apr 2025 09:33:43 +0000
Message-ID: <401687.patch.4f9364456121@nixpkgs.nixlore.dev>
In-Reply-To: <401687@nixpkgs.nixlore.dev>
References: <401687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401687/commits/4f93644561213030f8fa43d198aa616999bfcfcb
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/dosbox/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/emulators/dosbox/default.nix b/pkgs/applications/emulators/dosbox/default.nix
index f27d3e06adb5..5f22f277952a 100644
--- a/pkgs/applications/emulators/dosbox/default.nix
+++ b/pkgs/applications/emulators/dosbox/default.nix
@@ -13,6 +13,7 @@
   libGLU,
   OpenGL,
   libpng,
+  binutils,
   makeDesktopItem,
 }:
 
@@ -33,10 +34,17 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     autoreconfHook
     copyDesktopItems
     graphicsmagick
+    SDL # for sdl-config during build time
+  ];
+
+  depsBuildBuild = [
+    binutils # build calls `ar`
   ];
 
   buildInputs =

From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/31] river: move zig and wlroots pin to top-level
Date: Sat, 27 Apr 2024 17:22:46 +0000
Message-ID: <307268.patch.682b131ff6a2@nixpkgs.nixlore.dev>
In-Reply-To: <307268@nixpkgs.nixlore.dev>
References: <307268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307268/commits/682b131ff6a2ad982fbc604d17720dbc96dbc6bd
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/river/default.nix | 8 ++++----
 pkgs/top-level/all-packages.nix                     | 5 ++++-
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/window-managers/river/default.nix b/pkgs/applications/window-managers/river/default.nix
index 3d3008692922..d8ae4955c9d0 100644
--- a/pkgs/applications/window-managers/river/default.nix
+++ b/pkgs/applications/window-managers/river/default.nix
@@ -12,9 +12,9 @@
 , udev
 , wayland
 , wayland-protocols
-, wlroots_0_17
+, wlroots
 , xwayland
-, zig_0_11
+, zig
 , withManpages ? true
 , xwaylandSupport ? true
 }:
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     wayland
     xwayland
-    zig_0_11.hook
+    zig.hook
   ]
   ++ lib.optional withManpages scdoc;
 
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     pixman
     udev
     wayland-protocols
-    wlroots_0_17
+    wlroots
   ] ++ lib.optional xwaylandSupport libX11;
 
   dontConfigure = true;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 43311a51146e..185d4f4dde27 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6165,7 +6165,10 @@ with pkgs;
 
   rex = callPackage ../tools/system/rex { };
 
-  river = callPackage ../applications/window-managers/river { };
+  river = callPackage ../applications/window-managers/river {
+    wlroots = wlroots_0_17;
+    zig = zig_0_11;
+  };
 
   rivercarro = callPackage ../applications/misc/rivercarro { };
 

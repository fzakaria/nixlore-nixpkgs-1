From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipper2: 2.0.1 -> 3.0.0, switch source
Date: Fri, 11 Dec 2026 20:37:23 +0000
Message-ID: <601019.patch.5fcef15cd520@nixpkgs.nixlore.dev>
In-Reply-To: <601019@nixpkgs.nixlore.dev>
References: <601019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601019/commits/5fcef15cd520d538530a337bcf1cbbfab48ad82b
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md |  3 +++
 pkgs/by-name/cl/clipper2/package.nix | 10 ++++++----
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index f3f279c07725..ee88c1fdc99a 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -59,6 +59,9 @@
   The default format changed from `UDBZ` to `ULFO`, `UDRW` is replaced by `RAW`, `compression_level` is ignored, and `license` is deprecated.
   See the [upstream release notes](https://github.com/dmgbuild/dmgbuild/releases/tag/v2.0.0) for all breaking changes.
 
+- `clipper2` has been updated from 2.0.1 to 3.0.0, and the source has switched to the [PolyClipping](https://github.com/PolyClipping/Clipper2) fork, as the original upstream recommends.
+  See the [upstream changelog](https://github.com/PolyClipping/Clipper2/wiki/Changes#version-300) for a list of breaking changes.
+
 - `gpaste` has been updated from 45.5 to [51.3](https://github.com/Keruspe/GPaste/blob/v51.3/NEWS).
   It is now a GTK 4 and libadwaita application, which drops the GTK 3 `libgpaste-gtk3` library, and its D-Bus interface moved to `org.gnome.GPaste3`, so third-party clients need updating.
   The GNOME Shell extension requires GNOME Shell 51.
diff --git a/pkgs/by-name/cl/clipper2/package.nix b/pkgs/by-name/cl/clipper2/package.nix
index 7bd1361a4f9a..b0a4d7d3ee00 100644
--- a/pkgs/by-name/cl/clipper2/package.nix
+++ b/pkgs/by-name/cl/clipper2/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clipper2";
-  version = "2.0.1";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
-    owner = "AngusJohnson";
+    owner = "PolyClipping";
     repo = "Clipper2";
     tag = "Clipper2_${finalAttrs.version}";
-    hash = "sha256-Pqmrj9SDooM+VU4ObQrtaU9+GN//FsD+Brp+OsN0cPM=";
+    hash = "sha256-B1iGhYSrgJ2NdO1iz8ly3s1iigHiF3ih2k4al1mrXJs=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/CPP";
@@ -29,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-DBUILD_SHARED_LIBS=ON"
   ];
 
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=implicit-const-int-float-conversion";
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
@@ -37,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
       The Clipper2 library performs intersection, union, difference and XOR boolean operations on both simple and
       complex polygons. It also performs polygon offsetting.
     '';
-    homepage = "https://github.com/AngusJohnson/Clipper2";
+    homepage = "https://github.com/PolyClipping/Clipper2";
     license = lib.licenses.boost;
     maintainers = [ lib.maintainers.cadkin ];
     platforms = lib.platforms.all;

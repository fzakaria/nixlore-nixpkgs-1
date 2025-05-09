From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibus: add withSystemd option
Date: Fri, 09 May 2025 14:04:18 +0000
Message-ID: <405590.patch.5e9d68a3618d@nixpkgs.nixlore.dev>
In-Reply-To: <405590@nixpkgs.nixlore.dev>
References: <405590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405590/commits/5e9d68a3618d1734561883b20792553dc9457394
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/ibus/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
index 8e2f0bfbbc80..92b7ce630cb9 100644
--- a/pkgs/tools/inputmethods/ibus/default.nix
+++ b/pkgs/tools/inputmethods/ibus/default.nix
@@ -11,6 +11,7 @@
   wrapGAppsHook3,
   dbus,
   systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
   dconf ? null,
   glib,
   gdk-pixbuf,
@@ -156,7 +157,6 @@ stdenv.mkDerivation rec {
   buildInputs =
     [
       dbus
-      systemd
       dconf
       gdk-pixbuf
       python3.pkgs.pygobject3 # for pygobject overrides
@@ -171,7 +171,8 @@ stdenv.mkDerivation rec {
     ++ lib.optionals withWayland [
       libxkbcommon
       wayland
-    ];
+    ]
+    ++ lib.optional withSystemd systemd;
 
   enableParallelBuilding = true;
 
@@ -195,6 +196,7 @@ stdenv.mkDerivation rec {
   '';
 
   passthru = {
+    features = { inherit withSystemd withWayland; };
     tests = {
       installed-tests = nixosTests.installed-tests.ibus;
     };

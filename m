From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibus: 1.5.31 -> 1.5.32
Date: Sat, 19 Apr 2025 04:17:59 +0000
Message-ID: <399949.patch.4344578f9d2d@nixpkgs.nixlore.dev>
In-Reply-To: <399949@nixpkgs.nixlore.dev>
References: <399949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399949/commits/4344578f9d2d3dd542b495d0264920c80efa906b
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/ibus/default.nix | 37 ++++++++++++++----------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
index 8e2f0bfbbc80..f951be91af29 100644
--- a/pkgs/tools/inputmethods/ibus/default.nix
+++ b/pkgs/tools/inputmethods/ibus/default.nix
@@ -31,6 +31,8 @@
   withWayland ? true,
   libxkbcommon,
   wayland,
+  wayland-protocols,
+  wayland-scanner,
   buildPackages,
   runtimeShell,
   nixosTests,
@@ -61,13 +63,13 @@ in
 
 stdenv.mkDerivation rec {
   pname = "ibus";
-  version = "1.5.31";
+  version = "1.5.32";
 
   src = fetchFromGitHub {
     owner = "ibus";
     repo = "ibus";
-    rev = version;
-    sha256 = "sha256-YMCtLIK/9iUdS37Oiow7WMhFFPKhomNXvzWbLzlUkdQ=";
+    tag = version;
+    hash = "sha256-Rp2Aw2C2LXMBp8++pnZtPHiPoFDERpkDsKd0E//twuY=";
   };
 
   patches = [
@@ -136,18 +138,22 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
-  nativeBuildInputs = [
-    autoreconfHook
-    gtk-doc
-    gettext
-    makeWrapper
-    pkg-config
-    python3BuildEnv
-    vala
-    wrapGAppsHook3
-    dbus-launch
-    gobject-introspection
-  ];
+  nativeBuildInputs =
+    [
+      autoreconfHook
+      gtk-doc
+      gettext
+      makeWrapper
+      pkg-config
+      python3BuildEnv
+      vala
+      wrapGAppsHook3
+      dbus-launch
+      gobject-introspection
+    ]
+    ++ lib.optionals withWayland [
+      wayland-scanner
+    ];
 
   propagatedBuildInputs = [
     glib
@@ -171,6 +177,7 @@ stdenv.mkDerivation rec {
     ++ lib.optionals withWayland [
       libxkbcommon
       wayland
+      wayland-protocols
     ];
 
   enableParallelBuilding = true;

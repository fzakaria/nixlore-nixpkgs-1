From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] babl: Add conditional for `withIntrospection`
Date: Sat, 21 Dec 2024 16:41:22 +0000
Message-ID: <367157.patch.55766895aaf7@nixpkgs.nixlore.dev>
In-Reply-To: <367157@nixpkgs.nixlore.dev>
References: <367157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367157/commits/55766895aaf7ba93f44de3d32cd3676cb571dec8
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/babl/package.nix | 44 ++++++++++++++++++++------------
 1 file changed, 28 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ba/babl/package.nix b/pkgs/by-name/ba/babl/package.nix
index ce72edcc6463..12dc25a72ff6 100644
--- a/pkgs/by-name/ba/babl/package.nix
+++ b/pkgs/by-name/ba/babl/package.nix
@@ -5,9 +5,13 @@
   meson,
   ninja,
   pkg-config,
-  gi-docgen,
-  gobject-introspection,
   lcms2,
+  withIntrospection ?
+    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.emulatorAvailable buildPackages,
+  buildPackages,
+  gobject-introspection,
+  gi-docgen,
   vala,
 }:
 
@@ -15,11 +19,14 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "babl";
   version = "0.1.110";
 
-  outputs = [
-    "out"
-    "dev"
-    "devdoc"
-  ];
+  outputs =
+    [
+      "out"
+      "dev"
+    ]
+    ++ lib.optionals withIntrospection [
+      "devdoc"
+    ];
 
   src = fetchurl {
     url = "https://download.gimp.org/pub/babl/${lib.versions.majorMinor finalAttrs.version}/babl-${finalAttrs.version}.tar.xz";
@@ -33,14 +40,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    gi-docgen
-    gobject-introspection
-    vala
-  ];
+  nativeBuildInputs =
+    [
+      meson
+      ninja
+      pkg-config
+
+    ]
+    ++ lib.optionals withIntrospection [
+      gi-docgen
+      gobject-introspection
+      vala
+    ];
 
   buildInputs = [
     lcms2
@@ -49,7 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags = [
     (lib.mesonOption "prefix-dev" (placeholder "dev"))
     (lib.mesonBool "with-docs" true)
-    (lib.mesonBool "enable-gir" true)
+    (lib.mesonEnable "gi-docgen" withIntrospection)
+    (lib.mesonBool "enable-gir" withIntrospection)
   ];
 
   postPatch = ''

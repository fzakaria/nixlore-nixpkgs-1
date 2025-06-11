From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] libglycin: init at 1.2.1
Date: Wed, 11 Jun 2025 15:50:07 +0000
Message-ID: <415883.patch.78a4ae2488fc@nixpkgs.nixlore.dev>
In-Reply-To: <415883@nixpkgs.nixlore.dev>
References: <415883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415883/commits/78a4ae2488fccd752a85d130e0bd586e58c2be32
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glycin-loaders/package.nix | 42 ++++++++++++++--------
 pkgs/by-name/li/libglycin/package.nix      |  1 +
 2 files changed, 28 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/by-name/li/libglycin/package.nix

diff --git a/pkgs/by-name/gl/glycin-loaders/package.nix b/pkgs/by-name/gl/glycin-loaders/package.nix
index c283b70b6b42..c1e16c76ef97 100644
--- a/pkgs/by-name/gl/glycin-loaders/package.nix
+++ b/pkgs/by-name/gl/glycin-loaders/package.nix
@@ -7,7 +7,9 @@
   bubblewrap,
   cairo,
   cargo,
+  fontconfig,
   gettext,
+  gobject-introspection,
   git,
   gnome,
   gtk4,
@@ -21,10 +23,12 @@
   ninja,
   pkg-config,
   rustc,
+
+  libGlycinOnly ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "glycin-loaders";
+  pname = if libGlycinOnly then "libglycin-1" else "glycin-loaders";
   version = "1.2.1";
 
   src = fetchFromGitLab {
@@ -45,10 +49,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs)
-      pname
       version
       src
       ;
+    # as to dedupe between both packages which have mostly the same deps
+    pname = "glycin";
     hash = "sha256-iNSpLvIi3oZKSRlkwkDJp5i8MdixRvmWIOCzbFHIdHw=";
   };
 
@@ -61,22 +66,29 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     rustc
     rustPlatform.cargoSetupHook
-  ];
+  ] ++ lib.optional libGlycinOnly gtk4; # for Gdk-4.0.gir
 
-  buildInputs = [
-    gtk4 # for GdkTexture
-    cairo
-    lcms2
-    libheif
-    libxml2 # for librsvg crate
-    librsvg
-    libseccomp
-    libjxl
-  ];
+  buildInputs =
+    [
+      libseccomp
+      lcms2
+      gtk4 # for GdkTexture
+    ]
+    ++ lib.optionals (!libGlycinOnly) [
+      cairo
+      libheif
+      libxml2 # for librsvg crate
+      librsvg
+      libjxl
+    ]
+    ++ lib.optionals libGlycinOnly [
+      fontconfig
+      gobject-introspection
+    ];
 
   mesonFlags = [
-    "-Dglycin-loaders=true"
-    "-Dlibglycin=false"
+    (lib.mesonBool "glycin-loaders" (!libGlycinOnly))
+    (lib.mesonBool "libglycin" libGlycinOnly)
     "-Dvapi=false"
   ];
 
diff --git a/pkgs/by-name/li/libglycin/package.nix b/pkgs/by-name/li/libglycin/package.nix
new file mode 100644
index 000000000000..186c63c64957
--- /dev/null
+++ b/pkgs/by-name/li/libglycin/package.nix
@@ -0,0 +1 @@
+{ glycin-loaders }: glycin-loaders.override { libGlycinOnly = true; }

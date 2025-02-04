From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxmlb: fix static
Date: Tue, 04 Feb 2025 13:53:18 +0000
Message-ID: <379348.patch.a17fd2b571b8@nixpkgs.nixlore.dev>
In-Reply-To: <379348@nixpkgs.nixlore.dev>
References: <379348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379348/commits/a17fd2b571b8bc8fe4f5176c8267841ec77f6777
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxmlb/package.nix | 49 ++++++++++++++++++-----------
 1 file changed, 30 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/li/libxmlb/package.nix b/pkgs/by-name/li/libxmlb/package.nix
index 79937718941c..d814ee010450 100644
--- a/pkgs/by-name/li/libxmlb/package.nix
+++ b/pkgs/by-name/li/libxmlb/package.nix
@@ -15,19 +15,26 @@
   nixosTests,
   xz,
   zstd,
+  buildPackages,
+  withIntrospection ?
+    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.emulatorAvailable buildPackages,
 }:
 
 stdenv.mkDerivation rec {
   pname = "libxmlb";
   version = "0.3.21";
 
-  outputs = [
-    "out"
-    "lib"
-    "dev"
-    "devdoc"
-    "installedTests"
-  ];
+  outputs =
+    [
+      "out"
+      "lib"
+      "dev"
+      "installedTests"
+    ]
+    ++ lib.optionals withIntrospection [
+      "devdoc"
+    ];
 
   src = fetchFromGitHub {
     owner = "hughsie";
@@ -40,17 +47,20 @@ stdenv.mkDerivation rec {
     ./installed-tests-path.patch
   ];
 
-  nativeBuildInputs = [
-    docbook_xml_dtd_43
-    docbook-xsl-nons
-    gobject-introspection
-    gtk-doc
-    meson
-    ninja
-    pkg-config
-    python3
-    shared-mime-info
-  ];
+  nativeBuildInputs =
+    [
+      docbook_xml_dtd_43
+      docbook-xsl-nons
+      meson
+      ninja
+      pkg-config
+      python3
+      shared-mime-info
+    ]
+    ++ lib.optionals withIntrospection [
+      gobject-introspection
+      gtk-doc
+    ];
 
   buildInputs = [
     glib
@@ -60,7 +70,8 @@ stdenv.mkDerivation rec {
 
   mesonFlags = [
     "--libexecdir=${placeholder "out"}/libexec"
-    "-Dgtkdoc=true"
+    (lib.mesonBool "gtkdoc" withIntrospection)
+    (lib.mesonBool "introspection" withIntrospection)
     "-Dinstalled_test_prefix=${placeholder "installedTests"}"
   ];
 

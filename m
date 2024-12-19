From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calls: fix cross compilation
Date: Thu, 19 Dec 2024 21:32:32 +0000
Message-ID: <366638.patch.45bb312310a6@nixpkgs.nixlore.dev>
In-Reply-To: <366638@nixpkgs.nixlore.dev>
References: <366638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366638/commits/45bb312310a6df0217a0f6e4e944eb14c658f1cb
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtkdoc invokes the host `calls` binary to build documentation.
that's fixed here by providing an emulator; the no-emulator alternative
is `-Dgtk_doc=false` in `mesonFlags`.
---
 pkgs/by-name/ca/calls/package.nix | 31 ++++++++++++++++++-------------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ca/calls/package.nix b/pkgs/by-name/ca/calls/package.nix
index fbb00089be87..42b96b70058e 100644
--- a/pkgs/by-name/ca/calls/package.nix
+++ b/pkgs/by-name/ca/calls/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitLab,
   meson,
+  mesonEmulatorHook,
   ninja,
   pkg-config,
   libadwaita,
@@ -51,19 +52,23 @@ stdenv.mkDerivation (finalAttrs: {
     "devdoc"
   ];
 
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    desktop-file-utils
-    appstream-glib
-    vala
-    wrapGAppsHook4
-    gtk-doc
-    docbook-xsl-nons
-    docbook_xml_dtd_43
-    docutils
-  ];
+  nativeBuildInputs =
+    [
+      meson
+      ninja
+      pkg-config
+      desktop-file-utils
+      appstream-glib
+      vala
+      wrapGAppsHook4
+      gtk-doc
+      docbook-xsl-nons
+      docbook_xml_dtd_43
+      docutils
+    ]
+    ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+      mesonEmulatorHook
+    ];
 
   buildInputs = [
     modemmanager

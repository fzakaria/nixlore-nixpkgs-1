From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cobang: 0.15.0 -> 1.6.1
Date: Wed, 12 Mar 2025 04:47:46 +0000
Message-ID: <389151.patch.84f563167ec4@nixpkgs.nixlore.dev>
In-Reply-To: <389151@nixpkgs.nixlore.dev>
References: <389151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389151/commits/84f563167ec495e5a8c871347acbe3950870c7fc
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dennis Værum <github@varum.dk>
---
 pkgs/by-name/co/cobang/package.nix | 77 +++++++++++++-----------------
 1 file changed, 32 insertions(+), 45 deletions(-)

diff --git a/pkgs/by-name/co/cobang/package.nix b/pkgs/by-name/co/cobang/package.nix
index dac40f8c7851..c14daf4907ae 100644
--- a/pkgs/by-name/co/cobang/package.nix
+++ b/pkgs/by-name/co/cobang/package.nix
@@ -1,89 +1,76 @@
 {
   lib,
   python3Packages,
+  blueprint-compiler,
+  desktop-file-utils,
   fetchFromGitHub,
   gst_all_1,
   gobject-introspection,
-  gtk3,
-  libhandy,
-  librsvg,
+  libadwaita,
+  libportal-gtk4,
+  meson,
   networkmanager,
-  wrapGAppsHook3,
+  ninja,
+  pipewire,
+  pkg-config,
+  wrapGAppsHook4,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "cobang";
-  version = "0.15.0";
-  pyproject = true;
+  version = "1.6.1";
+  pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "hongquan";
     repo = "CoBang";
     tag = "v${version}";
-    hash = "sha256-ozHmGpRx+Ts6yrDXwm4OHXTArunQbJOlA/7zJvRNQio=";
+    hash = "sha256-/0EfE4ZVfDFEbPel/g69sFqsBPMJ4pE9Fqz4t3o7jtY=";
   };
 
+  # https://github.com/hongquan/CoBang/issues/117
   postPatch = ''
-    # Fixes "Multiple top-level packages discovered in a flat-layout"
-    sed -i '$ a\[tool.setuptools]' pyproject.toml
-    sed -i '$ a\packages = ["cobang"]' pyproject.toml
+    substituteInPlace src/window.blp \
+      --replace-fail 'seeing-symbolic' 'scanner-symbolic'
   '';
 
-  nativeBuildInputs = with python3Packages; [
+  nativeBuildInputs = [
+    blueprint-compiler
+    desktop-file-utils
     # Needed to recognize gobject namespaces
     gobject-introspection
-    wrapGAppsHook3
-    setuptools
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
   ];
 
-  buildInputs = with python3Packages; [
+  buildInputs = [
+    gst_all_1.gst-plugins-base
     # Requires v4l2src
     (gst_all_1.gst-plugins-good.override { gtkSupport = true; })
-    # For gobject namespaces
-    libhandy
+    # gtk4paintablesink
+    gst_all_1.gst-plugins-rs
+    libadwaita
+    libportal-gtk4
     networkmanager
+    pipewire
   ];
 
   dependencies = with python3Packages; [
-    brotlicffi
-    kiss-headers
     logbook
+    # Needed as a gobject namespace and to fix 'Caps' object is not subscriptable
+    gst-python
     pillow
-    requests
-    single-version
-    # Unlisted dependencies
     pygobject3
     python-zbar
-    # Needed as a gobject namespace and to fix 'Caps' object is not subscriptable
-    gst-python
-  ];
-
-  nativeCheckInputs = with python3Packages; [
-    pytestCheckHook
-  ];
-
-  pythonRelaxDeps = [
-    "Pillow"
   ];
 
   # Wrapping this manually for SVG recognition
   dontWrapGApps = true;
 
-  postInstall = ''
-    # Needed by the application
-    cp -R data $out/${python3Packages.python.sitePackages}/
-
-    # Icons and applications
-    install -Dm 644 $out/${python3Packages.python.sitePackages}/data/vn.hoabinh.quan.CoBang.svg -t $out/share/pixmaps/
-    install -Dm 644 $out/${python3Packages.python.sitePackages}/data/vn.hoabinh.quan.CoBang.desktop.in -t $out/share/applications/
-    mv $out/${python3Packages.python.sitePackages}/data/vn.hoabinh.quan.CoBang.desktop{.in,}
-  '';
-
   preFixup = ''
-    wrapProgram $out/bin/cobang \
-      ''${gappsWrapperArgs[@]} \
-      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
-      --set GDK_PIXBUF_MODULE_FILE "${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
   meta = {

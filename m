From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] feedbackd: modernize and adopt
Date: Fri, 16 Aug 2024 16:11:24 +0000
Message-ID: <335149.patch.5f95e825ad26@nixpkgs.nixlore.dev>
In-Reply-To: <335149@nixpkgs.nixlore.dev>
References: <335149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335149/commits/5f95e825ad26523026bd1921308cec4ee12965ae
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- factor sources to its own file
- strictDeps
- remove nested with
---
 pkgs/by-name/fe/feedbackd/package.nix | 106 +++++++++++++-------------
 pkgs/by-name/fe/feedbackd/sources.nix |  38 +++++++++
 2 files changed, 89 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/fe/feedbackd/sources.nix

diff --git a/pkgs/by-name/fe/feedbackd/package.nix b/pkgs/by-name/fe/feedbackd/package.nix
index f3c3b0d70347..68ebe5876601 100644
--- a/pkgs/by-name/fe/feedbackd/package.nix
+++ b/pkgs/by-name/fe/feedbackd/package.nix
@@ -1,52 +1,42 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, docbook-xsl-nons
-, docutils
-, gi-docgen
-, gobject-introspection
-, gtk-doc
-, libxslt
-, meson
-, ninja
-, pkg-config
-, vala
-, wrapGAppsHook3
-, glib
-, gsound
-, json-glib
-, libgudev
-, dbus
+{
+  lib,
+  callPackage,
+  dbus,
+  docbook-xsl-nons,
+  docutils,
+  fetchFromGitLab,
+  gi-docgen,
+  glib,
+  gobject-introspection,
+  gsound,
+  gtk-doc,
+  json-glib,
+  libgudev,
+  libxslt,
+  meson,
+  ninja,
+  pkg-config,
+  stdenv,
+  vala,
+  wrapGAppsHook3,
 }:
 
 let
-  themes = fetchFromGitLab {
-    domain = "source.puri.sm";
-    owner = "Librem5";
-    repo = "feedbackd-device-themes";
-    rev = "v0.1.0";
-    sha256 = "sha256-YK9fJ3awmhf1FAhdz95T/POivSO93jsNApm+u4OOZ80=";
-  };
+  sources = callPackage ./sources.nix { };
+  themes = sources.feedbackd-device-themes.src;
 in
-stdenv.mkDerivation rec {
-  pname = "feedbackd";
-  version = "0.2.0";
-
-  outputs = [ "out" "dev" "devdoc" ];
-
-  src = fetchFromGitLab {
-    domain = "source.puri.sm";
-    owner = "Librem5";
-    repo = "feedbackd";
-    rev = "v${version}";
-    hash = "sha256-l5rfMx3ElW25A5WVqzfKBp57ebaNC9msqV7mvnwv10s=";
-    fetchSubmodules = true;
-  };
+stdenv.mkDerivation {
+  inherit (sources.feedbackd) pname version src;
 
-  depsBuildBuild = [
-    pkg-config
+  outputs = [
+    "out"
+    "man"
+    "dev"
+    "devdoc"
   ];
 
+  depsBuildBuild = [ pkg-config ];
+
   nativeBuildInputs = [
     docbook-xsl-nons
     docutils # for rst2man
@@ -68,26 +58,27 @@ stdenv.mkDerivation rec {
     libgudev
   ];
 
-  mesonFlags = [
-    "-Dgtk_doc=true"
-    "-Dman=true"
-  ];
+  nativeCheckInputs = [ dbus ];
 
-  nativeCheckInputs = [
-    dbus
+  mesonFlags = [
+    (lib.mesonBool "gtk_doc" true)
+    (lib.mesonBool "man" true)
   ];
 
   doCheck = true;
 
+  strictDeps = true;
+
   postInstall = ''
     mkdir -p $out/lib/udev/rules.d
     sed "s|/usr/libexec/|$out/libexec/|" < $src/debian/feedbackd.udev > $out/lib/udev/rules.d/90-feedbackd.rules
     cp ${themes}/data/* $out/share/feedbackd/themes/
   '';
 
+  # Move developer documentation to devdoc output.
+  # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move
+  # right back.
   postFixup = ''
-    # Move developer documentation to devdoc output.
-    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
     if [[ -d "$out/share/doc" ]]; then
         find -L "$out/share/doc" -type f -regex '.*\.devhelp2?' -print0 \
           | while IFS= read -r -d ''' file; do
@@ -96,11 +87,16 @@ stdenv.mkDerivation rec {
     fi
   '';
 
-  meta = with lib; {
-    description = "Daemon to provide haptic (and later more) feedback on events";
+  passthru = {
+    inherit sources;
+  };
+
+  meta = {
     homepage = "https://source.puri.sm/Librem5/feedbackd";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.linux;
+    description = "Daemon to provide haptic (and later more) feedback on events";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "fbcli";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/fe/feedbackd/sources.nix b/pkgs/by-name/fe/feedbackd/sources.nix
new file mode 100644
index 000000000000..5d7374259d73
--- /dev/null
+++ b/pkgs/by-name/fe/feedbackd/sources.nix
@@ -0,0 +1,38 @@
+{ fetchFromGitLab }:
+
+{
+  feedbackd-device-themes =
+    let
+      self = {
+        pname = "feedbackd-device-themes";
+        version = "0.1.0";
+
+        src = fetchFromGitLab {
+          domain = "source.puri.sm";
+          owner = "Librem5";
+          repo = "feedbackd-device-themes";
+          rev = "v${self.version}";
+          hash = "sha256-YK9fJ3awmhf1FAhdz95T/POivSO93jsNApm+u4OOZ80=";
+        };
+      };
+    in
+    self;
+
+  feedbackd =
+    let
+      self = {
+        pname = "feedbackd";
+        version = "0.2.0";
+
+        src = fetchFromGitLab {
+          domain = "source.puri.sm";
+          owner = "Librem5";
+          repo = "feedbackd";
+          rev = "v${self.version}";
+          fetchSubmodules = true;
+          hash = "sha256-l5rfMx3ElW25A5WVqzfKBp57ebaNC9msqV7mvnwv10s=";
+        };
+      };
+    in
+    self;
+}

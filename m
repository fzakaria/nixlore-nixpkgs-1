From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] feedbackd: migrate to by-name
Date: Fri, 16 Aug 2024 16:11:23 +0000
Message-ID: <335149.patch.f8332cfe3821@nixpkgs.nixlore.dev>
In-Reply-To: <335149@nixpkgs.nixlore.dev>
References: <335149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335149/commits/f8332cfe38215657af31ecef5d3d317b4be4b384
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/feedbackd/default.nix | 106 -------------------
 pkgs/by-name/fe/feedbackd/package.nix        | 106 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |   2 -
 3 files changed, 106 insertions(+), 108 deletions(-)
 delete mode 100644 pkgs/applications/misc/feedbackd/default.nix
 create mode 100644 pkgs/by-name/fe/feedbackd/package.nix

diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
deleted file mode 100644
index f3c3b0d70347..000000000000
--- a/pkgs/applications/misc/feedbackd/default.nix
+++ /dev/null
@@ -1,106 +0,0 @@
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
-}:
-
-let
-  themes = fetchFromGitLab {
-    domain = "source.puri.sm";
-    owner = "Librem5";
-    repo = "feedbackd-device-themes";
-    rev = "v0.1.0";
-    sha256 = "sha256-YK9fJ3awmhf1FAhdz95T/POivSO93jsNApm+u4OOZ80=";
-  };
-in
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
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-
-  nativeBuildInputs = [
-    docbook-xsl-nons
-    docutils # for rst2man
-    gi-docgen
-    gobject-introspection
-    gtk-doc
-    libxslt
-    meson
-    ninja
-    pkg-config
-    vala
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    gsound
-    json-glib
-    libgudev
-  ];
-
-  mesonFlags = [
-    "-Dgtk_doc=true"
-    "-Dman=true"
-  ];
-
-  nativeCheckInputs = [
-    dbus
-  ];
-
-  doCheck = true;
-
-  postInstall = ''
-    mkdir -p $out/lib/udev/rules.d
-    sed "s|/usr/libexec/|$out/libexec/|" < $src/debian/feedbackd.udev > $out/lib/udev/rules.d/90-feedbackd.rules
-    cp ${themes}/data/* $out/share/feedbackd/themes/
-  '';
-
-  postFixup = ''
-    # Move developer documentation to devdoc output.
-    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
-    if [[ -d "$out/share/doc" ]]; then
-        find -L "$out/share/doc" -type f -regex '.*\.devhelp2?' -print0 \
-          | while IFS= read -r -d ''' file; do
-            moveToOutput "$(dirname "''${file/"$out/"/}")" "$devdoc"
-        done
-    fi
-  '';
-
-  meta = with lib; {
-    description = "Daemon to provide haptic (and later more) feedback on events";
-    homepage = "https://source.puri.sm/Librem5/feedbackd";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/fe/feedbackd/package.nix b/pkgs/by-name/fe/feedbackd/package.nix
new file mode 100644
index 000000000000..f3c3b0d70347
--- /dev/null
+++ b/pkgs/by-name/fe/feedbackd/package.nix
@@ -0,0 +1,106 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, docbook-xsl-nons
+, docutils
+, gi-docgen
+, gobject-introspection
+, gtk-doc
+, libxslt
+, meson
+, ninja
+, pkg-config
+, vala
+, wrapGAppsHook3
+, glib
+, gsound
+, json-glib
+, libgudev
+, dbus
+}:
+
+let
+  themes = fetchFromGitLab {
+    domain = "source.puri.sm";
+    owner = "Librem5";
+    repo = "feedbackd-device-themes";
+    rev = "v0.1.0";
+    sha256 = "sha256-YK9fJ3awmhf1FAhdz95T/POivSO93jsNApm+u4OOZ80=";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "feedbackd";
+  version = "0.2.0";
+
+  outputs = [ "out" "dev" "devdoc" ];
+
+  src = fetchFromGitLab {
+    domain = "source.puri.sm";
+    owner = "Librem5";
+    repo = "feedbackd";
+    rev = "v${version}";
+    hash = "sha256-l5rfMx3ElW25A5WVqzfKBp57ebaNC9msqV7mvnwv10s=";
+    fetchSubmodules = true;
+  };
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    docbook-xsl-nons
+    docutils # for rst2man
+    gi-docgen
+    gobject-introspection
+    gtk-doc
+    libxslt
+    meson
+    ninja
+    pkg-config
+    vala
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib
+    gsound
+    json-glib
+    libgudev
+  ];
+
+  mesonFlags = [
+    "-Dgtk_doc=true"
+    "-Dman=true"
+  ];
+
+  nativeCheckInputs = [
+    dbus
+  ];
+
+  doCheck = true;
+
+  postInstall = ''
+    mkdir -p $out/lib/udev/rules.d
+    sed "s|/usr/libexec/|$out/libexec/|" < $src/debian/feedbackd.udev > $out/lib/udev/rules.d/90-feedbackd.rules
+    cp ${themes}/data/* $out/share/feedbackd/themes/
+  '';
+
+  postFixup = ''
+    # Move developer documentation to devdoc output.
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    if [[ -d "$out/share/doc" ]]; then
+        find -L "$out/share/doc" -type f -regex '.*\.devhelp2?' -print0 \
+          | while IFS= read -r -d ''' file; do
+            moveToOutput "$(dirname "''${file/"$out/"/}")" "$devdoc"
+        done
+    fi
+  '';
+
+  meta = with lib; {
+    description = "Daemon to provide haptic (and later more) feedback on events";
+    homepage = "https://source.puri.sm/Librem5/feedbackd";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 000d48f02d3e..4313b82a2d40 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29925,8 +29925,6 @@ with pkgs;
 
   fdr = libsForQt5.callPackage ../applications/science/programming/fdr { };
 
-  feedbackd = callPackage ../applications/misc/feedbackd { };
-
   fehlstart = callPackage ../applications/misc/fehlstart { };
 
   fetchmail = callPackage ../applications/misc/fetchmail { };

From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notepadqq: fix build
Date: Tue, 03 Dec 2024 06:22:03 +0000
Message-ID: <361337.patch.171b08a518f8@nixpkgs.nixlore.dev>
In-Reply-To: <361337@nixpkgs.nixlore.dev>
References: <361337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361337/commits/171b08a518f84a359b9a237bb6bfd4a2446d6e92
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
(cherry picked from commit a29b36945dad5e5481a9269a921e1e8b1f36f541)
---
 .../editors/notepadqq/default.nix             |  9 ++++++++
 .../editors/notepadqq/fix-configure.patch     | 22 +++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/applications/editors/notepadqq/fix-configure.patch

diff --git a/pkgs/applications/editors/notepadqq/default.nix b/pkgs/applications/editors/notepadqq/default.nix
index 56de0b332a55..0fbf6685a79d 100644
--- a/pkgs/applications/editors/notepadqq/default.nix
+++ b/pkgs/applications/editors/notepadqq/default.nix
@@ -23,6 +23,12 @@ mkDerivation rec {
     sha256 = "sha256-XA9Ay9kJApY+bDeOf0iPv+BWYFuTmIuqsLEPgRTCZCE=";
   };
 
+  patches = [
+    # Fix: chmod in the Makefile fails randomly
+    # Move it to preFixup instead
+    ./fix-configure.patch
+  ];
+
   nativeBuildInputs = [
     pkg-config
     which
@@ -37,6 +43,8 @@ mkDerivation rec {
     qtwebsockets
   ];
 
+  strictDeps = false; # breaks qmake
+
   preConfigure = ''
     export LRELEASE="lrelease"
   '';
@@ -44,6 +52,7 @@ mkDerivation rec {
   dontWrapQtApps = true;
 
   preFixup = ''
+    chmod +x $out/bin/notepadqq
     wrapQtApp $out/bin/notepadqq
   '';
 
diff --git a/pkgs/applications/editors/notepadqq/fix-configure.patch b/pkgs/applications/editors/notepadqq/fix-configure.patch
new file mode 100644
index 000000000000..56c0eaadd5e0
--- /dev/null
+++ b/pkgs/applications/editors/notepadqq/fix-configure.patch
@@ -0,0 +1,22 @@
+diff --git a/src/ui/ui.pro b/src/ui/ui.pro
+index a1346eb..f8052a2 100644
+--- a/src/ui/ui.pro
++++ b/src/ui/ui.pro
+@@ -293,16 +293,9 @@ unix:!macx {
+     appstream.path = "$$INSTALL_ROOT$$PREFIX/share/metainfo/"
+     appstream.files += "$$INSTALLFILESDIR/notepadqq.appdata.xml"
+ 
+-    # == Dummy target used to fix permissions at the end of the install ==
+-    # A random path. Without one, qmake refuses to create the rule.
+-    set_permissions.path = "$$INSTALL_ROOT$$PREFIX/bin/"
+-    # We want to keep $$INSTALL_ROOT as a variable in the makefile, so we use $(INSTALL_ROOT)
+-    unix:set_permissions.extra = chmod 755 $(INSTALL_ROOT)\"$$PREFIX/bin/notepadqq\"
+-
+     # MAKE INSTALL
+     INSTALLS += target \
+          icon_h16 icon_h22 icon_h24 icon_h32 icon_h48 icon_h64 icon_h96 icon_h128 icon_h256 icon_h512 icon_hscalable \
+-         misc_data launch shortcuts appstream \
+-         set_permissions
++         misc_data launch shortcuts appstream
+ 
+ }

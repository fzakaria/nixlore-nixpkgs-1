From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] power-profiles-daemon: reformat with nixfmt
Date: Tue, 03 Sep 2024 13:05:38 +0000
Message-ID: <339242.patch.7d2350b795e7@nixpkgs.nixlore.dev>
In-Reply-To: <339242@nixpkgs.nixlore.dev>
References: <339242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339242/commits/7d2350b795e7a9e2fe45a8c290be3f0d329799be
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/power-profiles-daemon/default.nix   | 112 ++++++++++--------
 1 file changed, 62 insertions(+), 50 deletions(-)

diff --git a/pkgs/os-specific/linux/power-profiles-daemon/default.nix b/pkgs/os-specific/linux/power-profiles-daemon/default.nix
index 1c3dc9acab4d..0a4c7f67560c 100644
--- a/pkgs/os-specific/linux/power-profiles-daemon/default.nix
+++ b/pkgs/os-specific/linux/power-profiles-daemon/default.nix
@@ -1,35 +1,39 @@
-{ stdenv
-, lib
-, bash-completion
-, pkg-config
-, meson
-, mesonEmulatorHook
-, ninja
-, fetchFromGitLab
-, libgudev
-, glib
-, polkit
-, dbus
-, gobject-introspection
-, wrapGAppsNoGuiHook
-, gettext
-, gtk-doc
-, docbook-xsl-nons
-, docbook_xml_dtd_412
-, libxml2
-, libxslt
-, upower
-, umockdev
-, systemd
-, python3
-, nixosTests
+{
+  stdenv,
+  lib,
+  bash-completion,
+  pkg-config,
+  meson,
+  mesonEmulatorHook,
+  ninja,
+  fetchFromGitLab,
+  libgudev,
+  glib,
+  polkit,
+  dbus,
+  gobject-introspection,
+  wrapGAppsNoGuiHook,
+  gettext,
+  gtk-doc,
+  docbook-xsl-nons,
+  docbook_xml_dtd_412,
+  libxml2,
+  libxslt,
+  upower,
+  umockdev,
+  systemd,
+  python3,
+  nixosTests,
 }:
 
 stdenv.mkDerivation rec {
   pname = "power-profiles-daemon";
   version = "0.22";
 
-  outputs = [ "out" "devdoc" ];
+  outputs = [
+    "out"
+    "devdoc"
+  ];
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
@@ -39,29 +43,33 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-NzaneS/Za73HSK2abBZNmP+ZPbhIG+JXfBTPHm2vBeU=";
   };
 
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-    gettext
-    gtk-doc
-    docbook-xsl-nons
-    docbook_xml_dtd_412
-    libxml2 # for xmllint for stripping GResources
-    libxslt # for xsltproc for building docs
-    gobject-introspection
-    wrapGAppsNoGuiHook
-    # checkInput but cheked for during the configuring
-    (python3.pythonOnBuildForHost.withPackages (ps: with ps; [
-      pygobject3
-      dbus-python
-      python-dbusmock
-      argparse-manpage
-      shtab
-    ]))
-  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    mesonEmulatorHook
-  ];
+  nativeBuildInputs =
+    [
+      pkg-config
+      meson
+      ninja
+      gettext
+      gtk-doc
+      docbook-xsl-nons
+      docbook_xml_dtd_412
+      libxml2 # for xmllint for stripping GResources
+      libxslt # for xsltproc for building docs
+      gobject-introspection
+      wrapGAppsNoGuiHook
+      # checkInput but checked for during the configuring
+      (python3.pythonOnBuildForHost.withPackages (
+        ps: with ps; [
+          pygobject3
+          dbus-python
+          python-dbusmock
+          argparse-manpage
+          shtab
+        ]
+      ))
+    ]
+    ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+      mesonEmulatorHook
+    ];
 
   buildInputs = [
     bash-completion
@@ -127,6 +135,10 @@ stdenv.mkDerivation rec {
     mainProgram = "powerprofilesctl";
     platforms = platforms.linux;
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ mvnetbiz picnoir lyndeno ];
+    maintainers = with maintainers; [
+      mvnetbiz
+      picnoir
+      lyndeno
+    ];
   };
 }

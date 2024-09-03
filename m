From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] power-profiles-daemon: move to pkgs/by-name
Date: Tue, 03 Sep 2024 13:05:39 +0000
Message-ID: <339242.patch.916f08fab3ca@nixpkgs.nixlore.dev>
In-Reply-To: <339242@nixpkgs.nixlore.dev>
References: <339242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339242/commits/916f08fab3ca9fb8dd99aa0a96a7c6edd2c011ef
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../po/power-profiles-daemon/package.nix      | 144 ++++++++++++++++++
 .../linux/power-profiles-daemon/default.nix   | 144 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 144 insertions(+), 146 deletions(-)
 create mode 100644 pkgs/by-name/po/power-profiles-daemon/package.nix
 delete mode 100644 pkgs/os-specific/linux/power-profiles-daemon/default.nix

diff --git a/pkgs/by-name/po/power-profiles-daemon/package.nix b/pkgs/by-name/po/power-profiles-daemon/package.nix
new file mode 100644
index 000000000000..0a4c7f67560c
--- /dev/null
+++ b/pkgs/by-name/po/power-profiles-daemon/package.nix
@@ -0,0 +1,144 @@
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
+}:
+
+stdenv.mkDerivation rec {
+  pname = "power-profiles-daemon";
+  version = "0.22";
+
+  outputs = [
+    "out"
+    "devdoc"
+  ];
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "upower";
+    repo = "power-profiles-daemon";
+    rev = version;
+    sha256 = "sha256-NzaneS/Za73HSK2abBZNmP+ZPbhIG+JXfBTPHm2vBeU=";
+  };
+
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
+
+  buildInputs = [
+    bash-completion
+    libgudev
+    systemd
+    upower
+    glib
+    polkit
+    # for cli tool
+    (python3.withPackages (ps: [
+      ps.pygobject3
+    ]))
+  ];
+
+  strictDeps = true;
+
+  checkInputs = [
+    umockdev
+  ];
+
+  nativeCheckInputs = [
+    umockdev
+    dbus
+  ];
+
+  mesonFlags = [
+    "-Dsystemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
+    "-Dgtk_doc=true"
+    "-Dpylint=disabled"
+    "-Dzshcomp=${placeholder "out"}/share/zsh/site-functions"
+    "-Dtests=${lib.boolToString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)}"
+  ];
+
+  doCheck = true;
+
+  # Only need to wrap the Python tool (powerprofilectl)
+  dontWrapGApps = true;
+
+  PKG_CONFIG_POLKIT_GOBJECT_1_POLICYDIR = "${placeholder "out"}/share/polkit-1/actions";
+
+  postPatch = ''
+    patchShebangs --build \
+      tests/integration-test.py \
+      tests/unittest_inspector.py
+
+    patchShebangs --host \
+      src/powerprofilesctl
+  '';
+
+  postFixup = ''
+    wrapGApp "$out/bin/powerprofilesctl"
+  '';
+
+  passthru = {
+    tests = {
+      nixos = nixosTests.power-profiles-daemon;
+    };
+  };
+
+  meta = with lib; {
+    homepage = "https://gitlab.freedesktop.org/hadess/power-profiles-daemon";
+    description = "Makes user-selected power profiles handling available over D-Bus";
+    mainProgram = "powerprofilesctl";
+    platforms = platforms.linux;
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [
+      mvnetbiz
+      picnoir
+      lyndeno
+    ];
+  };
+}
diff --git a/pkgs/os-specific/linux/power-profiles-daemon/default.nix b/pkgs/os-specific/linux/power-profiles-daemon/default.nix
deleted file mode 100644
index 0a4c7f67560c..000000000000
--- a/pkgs/os-specific/linux/power-profiles-daemon/default.nix
+++ /dev/null
@@ -1,144 +0,0 @@
-{
-  stdenv,
-  lib,
-  bash-completion,
-  pkg-config,
-  meson,
-  mesonEmulatorHook,
-  ninja,
-  fetchFromGitLab,
-  libgudev,
-  glib,
-  polkit,
-  dbus,
-  gobject-introspection,
-  wrapGAppsNoGuiHook,
-  gettext,
-  gtk-doc,
-  docbook-xsl-nons,
-  docbook_xml_dtd_412,
-  libxml2,
-  libxslt,
-  upower,
-  umockdev,
-  systemd,
-  python3,
-  nixosTests,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "power-profiles-daemon";
-  version = "0.22";
-
-  outputs = [
-    "out"
-    "devdoc"
-  ];
-
-  src = fetchFromGitLab {
-    domain = "gitlab.freedesktop.org";
-    owner = "upower";
-    repo = "power-profiles-daemon";
-    rev = version;
-    sha256 = "sha256-NzaneS/Za73HSK2abBZNmP+ZPbhIG+JXfBTPHm2vBeU=";
-  };
-
-  nativeBuildInputs =
-    [
-      pkg-config
-      meson
-      ninja
-      gettext
-      gtk-doc
-      docbook-xsl-nons
-      docbook_xml_dtd_412
-      libxml2 # for xmllint for stripping GResources
-      libxslt # for xsltproc for building docs
-      gobject-introspection
-      wrapGAppsNoGuiHook
-      # checkInput but checked for during the configuring
-      (python3.pythonOnBuildForHost.withPackages (
-        ps: with ps; [
-          pygobject3
-          dbus-python
-          python-dbusmock
-          argparse-manpage
-          shtab
-        ]
-      ))
-    ]
-    ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-      mesonEmulatorHook
-    ];
-
-  buildInputs = [
-    bash-completion
-    libgudev
-    systemd
-    upower
-    glib
-    polkit
-    # for cli tool
-    (python3.withPackages (ps: [
-      ps.pygobject3
-    ]))
-  ];
-
-  strictDeps = true;
-
-  checkInputs = [
-    umockdev
-  ];
-
-  nativeCheckInputs = [
-    umockdev
-    dbus
-  ];
-
-  mesonFlags = [
-    "-Dsystemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
-    "-Dgtk_doc=true"
-    "-Dpylint=disabled"
-    "-Dzshcomp=${placeholder "out"}/share/zsh/site-functions"
-    "-Dtests=${lib.boolToString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)}"
-  ];
-
-  doCheck = true;
-
-  # Only need to wrap the Python tool (powerprofilectl)
-  dontWrapGApps = true;
-
-  PKG_CONFIG_POLKIT_GOBJECT_1_POLICYDIR = "${placeholder "out"}/share/polkit-1/actions";
-
-  postPatch = ''
-    patchShebangs --build \
-      tests/integration-test.py \
-      tests/unittest_inspector.py
-
-    patchShebangs --host \
-      src/powerprofilesctl
-  '';
-
-  postFixup = ''
-    wrapGApp "$out/bin/powerprofilesctl"
-  '';
-
-  passthru = {
-    tests = {
-      nixos = nixosTests.power-profiles-daemon;
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://gitlab.freedesktop.org/hadess/power-profiles-daemon";
-    description = "Makes user-selected power profiles handling available over D-Bus";
-    mainProgram = "powerprofilesctl";
-    platforms = platforms.linux;
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
-      mvnetbiz
-      picnoir
-      lyndeno
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 69e98c04372a..a2fcab62e4a8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11613,8 +11613,6 @@ with pkgs;
     stdenv = gcc12Stdenv;
   };
 
-  power-profiles-daemon = callPackage ../os-specific/linux/power-profiles-daemon { };
-
   ppl = callPackage ../development/libraries/ppl { };
 
   pplite = callPackage ../development/libraries/pplite { };

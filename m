From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] xfce.catfish: 4.18.0 -> 4.20.0
Date: Sat, 28 Dec 2024 09:53:09 +0000
Message-ID: <368767.patch.fd78de769a60@nixpkgs.nixlore.dev>
In-Reply-To: <368767@nixpkgs.nixlore.dev>
References: <368767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368767/commits/fd78de769a608aaadea5fce8f02aef8901457c3b
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/catfish/-/compare/catfish-4.18.0...catfish-4.20.0

* Ported to meson.
---
 .../xfce/applications/catfish/default.nix     | 78 ++++++++-----------
 1 file changed, 33 insertions(+), 45 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/catfish/default.nix b/pkgs/desktops/xfce/applications/catfish/default.nix
index 5eeec6ccfa1e..4c3bd14bc2a9 100644
--- a/pkgs/desktops/xfce/applications/catfish/default.nix
+++ b/pkgs/desktops/xfce/applications/catfish/default.nix
@@ -1,77 +1,65 @@
 {
+  stdenv,
   lib,
   fetchFromGitLab,
-  gitUpdater,
-  file,
-  which,
-  intltool,
+  desktop-file-utils,
   gobject-introspection,
-  findutils,
-  xdg-utils,
-  dconf,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
+  glib,
   gtk3,
-  python3Packages,
+  python3,
   xfconf,
-  wrapGAppsHook3,
+  shared-mime-info,
+  xdg-utils,
+  gitUpdater,
 }:
 
-python3Packages.buildPythonApplication rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "catfish";
-  version = "4.18.0";
+  version = "4.20.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "apps";
-    repo = pname;
-    rev = "${pname}-${version}";
-    sha256 = "sha256-hfbIgSFn48++eGrJXzhXRxhWkrjgTYsr7BX/n0EXhGo=";
+    repo = "catfish";
+    rev = "catfish-${finalAttrs.version}";
+    hash = "sha256-7ERE6R714OuqTjeNZw3K6HvQTA8OIglG6+8Kiawwzu8=";
   };
 
   nativeBuildInputs = [
-    python3Packages.distutils-extra
-    file
-    which
-    intltool
-    gobject-introspection # for setup hook populating GI_TYPELIB_PATH
+    desktop-file-utils
+    gobject-introspection
+    meson
+    ninja
+    pkg-config
     wrapGAppsHook3
   ];
 
   buildInputs = [
+    glib
     gtk3
-    dconf
-    python3Packages.pyxdg
-    python3Packages.ptyprocess
-    python3Packages.pycairo
-  ];
-
-  propagatedBuildInputs = [
-    python3Packages.dbus-python
-    python3Packages.pygobject3
-    python3Packages.pexpect
-    xdg-utils
-    findutils
+    (python3.withPackages (p: [
+      p.dbus-python
+      p.pygobject3
+      p.pexpect
+    ]))
     xfconf
   ];
 
-  # Explicitly set the prefix dir in "setup.py" because setuptools is
-  # not using "$out" as the prefix when installing catfish data. In
-  # particular the variable "__catfish_data_directory__" in
-  # "catfishconfig.py" is being set to a subdirectory in the python
-  # path in the store.
   postPatch = ''
-    sed -i "/^        if self.root/i\\        self.prefix = \"$out\"" setup.py
+    substituteInPlace catfish/CatfishWindow.py \
+      --replace-fail "/usr/share/mime" "${shared-mime-info}/share/mime"
   '';
 
-  # Disable check because there is no test in the source distribution
-  doCheck = false;
-
-  dontWrapGApps = true;
-
   preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+    # For xdg-mime and xdg-open.
+    gappsWrapperArgs+=(--prefix PATH : "${lib.makeBinPath [ xdg-utils ]}")
   '';
 
-  passthru.updateScript = gitUpdater { rev-prefix = "${pname}-"; };
+  passthru.updateScript = gitUpdater { rev-prefix = "catfish-"; };
 
   meta = with lib; {
     homepage = "https://docs.xfce.org/apps/catfish/start";
@@ -87,4 +75,4 @@ python3Packages.buildPythonApplication rec {
     platforms = platforms.linux;
     maintainers = with maintainers; [ ] ++ teams.xfce.members;
   };
-}
+})

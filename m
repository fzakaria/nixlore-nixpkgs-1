From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] nemo-with-extensions: Move from cinnamon scope to top-level
Date: Mon, 22 Jul 2024 16:45:57 +0000
Message-ID: <329199.patch.f3d0454e4acb@nixpkgs.nixlore.dev>
In-Reply-To: <329199@nixpkgs.nixlore.dev>
References: <329199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329199/commits/f3d0454e4acbcda623a6262d17a6d61f67dc66ad
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../x11/desktop-managers/cinnamon.nix         |  4 +-
 .../ne/nemo-with-extensions/package.nix       | 55 +++++++++++++++++++
 pkgs/desktops/cinnamon/default.nix            |  4 +-
 pkgs/desktops/cinnamon/nemo/wrapper.nix       | 55 -------------------
 4 files changed, 59 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/ne/nemo-with-extensions/package.nix
 delete mode 100644 pkgs/desktops/cinnamon/nemo/wrapper.nix

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index be64c89b1a50..00533b840bf4 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -104,7 +104,7 @@ in
       services.dbus.packages = with pkgs; [
         cinnamon.cinnamon-common
         cinnamon.cinnamon-screensaver
-        cinnamon.nemo-with-extensions
+        nemo-with-extensions
         xapp
       ];
       services.cinnamon.apps.enable = mkDefault true;
@@ -156,7 +156,7 @@ in
         polkit_gnome
 
         # packages
-        cinnamon.nemo-with-extensions
+        nemo-with-extensions
         gnome-online-accounts-gtk
         cinnamon.cinnamon-control-center
         cinnamon-settings-daemon
diff --git a/pkgs/by-name/ne/nemo-with-extensions/package.nix b/pkgs/by-name/ne/nemo-with-extensions/package.nix
new file mode 100644
index 000000000000..2c97367695ee
--- /dev/null
+++ b/pkgs/by-name/ne/nemo-with-extensions/package.nix
@@ -0,0 +1,55 @@
+{ symlinkJoin
+, lib
+, makeWrapper
+, folder-color-switcher
+, nemo
+, nemo-emblems
+, nemo-fileroller
+, nemo-python
+, python3
+, extensions ? [ ]
+, useDefaultExtensions ? true
+}:
+
+let
+  selectedExtensions = extensions ++ lib.optionals useDefaultExtensions [
+    # We keep this in sync with a default Mint installation
+    # Right now (only) nemo-share is missing
+    folder-color-switcher
+    nemo-emblems
+    nemo-fileroller
+    nemo-python
+  ];
+  nemoPythonExtensionsDeps = lib.concatMap (x: x.nemoPythonExtensionDeps or []) selectedExtensions;
+in
+symlinkJoin {
+  name = "nemo-with-extensions-${nemo.version}";
+
+  paths = [ nemo ] ++ selectedExtensions;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postBuild = ''
+    for f in $(find $out/bin/ $out/libexec/ -type l -not -path "*/.*"); do
+      wrapProgram "$f" \
+        --set "NEMO_EXTENSION_DIR" "$out/${nemo.extensiondir}" \
+        --set "NEMO_PYTHON_EXTENSION_DIR" "$out/share/nemo-python/extensions" \
+        --set "NEMO_PYTHON_SEARCH_PATH" "${python3.pkgs.makePythonPath nemoPythonExtensionsDeps}"
+    done
+
+    # Don't populate the same nemo actions twice when having this globally installed
+    # https://github.com/NixOS/nixpkgs/issues/190781#issuecomment-1365601853
+    rm -r $out/share/nemo/actions
+
+    # Point to wrapped binary in all service files
+    for file in "share/dbus-1/services/nemo.FileManager1.service" \
+      "share/dbus-1/services/nemo.service"
+    do
+      rm "$out/$file"
+      substitute "${nemo}/$file" "$out/$file" \
+        --replace "${nemo}" "$out"
+    done
+  '';
+
+  meta = builtins.removeAttrs nemo.meta [ "name" "outputsToInstall" "position" ];
+}
diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
index 72ebc54624f5..69193426f29b 100644
--- a/pkgs/desktops/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/default.nix
@@ -6,7 +6,6 @@ lib.makeScope pkgs.newScope (self: with self; {
   cinnamon-gsettings-overrides = callPackage ./cinnamon-gsettings-overrides { };
   cinnamon-screensaver = callPackage ./cinnamon-screensaver { };
   cinnamon-session = callPackage ./cinnamon-session { };
-  nemo-with-extensions = callPackage ./nemo/wrapper.nix { };
   muffin = callPackage ./muffin { };
 }) // lib.optionalAttrs config.allowAliases {
   # Aliases need to be outside the scope or they will shadow the attributes from parent scope.
@@ -30,7 +29,8 @@ lib.makeScope pkgs.newScope (self: with self; {
   nemo-emblems = lib.warn "cinnamon.nemo-emblems was moved to top-level. Please use pkgs.nemo-emblems directly." pkgs.nemo-emblems; # Added on 2024-07-22
   nemo-fileroller = lib.warn "cinnamon.nemo-fileroller was moved to top-level. Please use pkgs.nemo-fileroller directly." pkgs.nemo-fileroller; # Added on 2024-07-22
   nemo-python = lib.warn "cinnamon.nemo-python was moved to top-level. Please use pkgs.nemo-python directly." pkgs.nemo-python; # Added on 2024-07-22
-  nemoExtensions = throw "cinnamon.nemoExtensions is no longer exposed. To modify list of selected nemo extensions please override cinnamon.nemo-with-extensions."; # Added on 2024-07-14
+  nemo-with-extensions = lib.warn "cinnamon.nemo-with-extensions was moved to top-level. Please use pkgs.nemo-with-extensions directly." pkgs.nemo-with-extensions; # Added on 2024-07-22
+  nemoExtensions = throw "cinnamon.nemoExtensions is no longer exposed. To modify list of selected nemo extensions please override pkgs.nemo-with-extensions."; # Added on 2024-07-14
   pix = lib.warn "cinnamon.pix was moved to top-level. Please use pkgs.pix directly." pkgs.pix; # Added on 2024-07-14
   warpinator = lib.warn "cinnamon.warpinator was moved to top-level. Please use pkgs.warpinator directly." pkgs.warpinator; # Added on 2024-07-14
   xapp = lib.warn "cinnamon.xapp was moved to top-level. Please use pkgs.xapp directly." pkgs.xapp; # Added on 2024-07-14
diff --git a/pkgs/desktops/cinnamon/nemo/wrapper.nix b/pkgs/desktops/cinnamon/nemo/wrapper.nix
deleted file mode 100644
index 2f7216251d20..000000000000
--- a/pkgs/desktops/cinnamon/nemo/wrapper.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ symlinkJoin
-, lib
-, makeWrapper
-, folder-color-switcher
-, nemo
-, nemo-emblems
-, nemo-fileroller
-, nemo-python
-, python3
-, extensions ? [ ]
-, useDefaultExtensions ? true
-}:
-
-let
-  selectedExtensions = extensions ++ lib.optionals useDefaultExtensions [
-    # We keep this in sync with a default Mint installation
-    # Right now (only) nemo-share is missing
-    folder-color-switcher
-    nemo-emblems
-    nemo-fileroller
-    nemo-python
-  ];
-  nemoPythonExtensionsDeps = lib.concatMap (x: x.nemoPythonExtensionDeps or []) selectedExtensions;
-in
-symlinkJoin {
-  name = "nemo-with-extensions-${nemo.version}";
-
-  paths = [ nemo ] ++ selectedExtensions;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postBuild = ''
-    for f in $(find $out/bin/ $out/libexec/ -type l -not -path "*/.*"); do
-      wrapProgram "$f" \
-        --set "NEMO_EXTENSION_DIR" "$out/${nemo.extensiondir}" \
-        --set "NEMO_PYTHON_EXTENSION_DIR" "$out/share/nemo-python/extensions" \
-        --set "NEMO_PYTHON_SEARCH_PATH" "${python3.pkgs.makePythonPath nemoPythonExtensionsDeps}"
-    done
-
-    # Don't populate the same nemo actions twice when having this globally installed
-    # https://github.com/NixOS/nixpkgs/issues/190781#issuecomment-1365601853
-    rm -r $out/share/nemo/actions
-
-    # Point to wrapped binary in all service files
-    for file in "share/dbus-1/services/nemo.FileManager1.service" \
-      "share/dbus-1/services/nemo.service"
-    do
-      rm "$out/$file"
-      substitute "${nemo}/$file" "$out/$file" \
-        --replace "${nemo}" "$out"
-    done
-  '';
-
-  inherit (nemo) meta;
-}

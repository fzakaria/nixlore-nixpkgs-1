From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/24] rofi: move to by-name
Date: Thu, 21 Nov 2024 07:28:32 +0000
Message-ID: <357786.patch.6560a6f22e0f@nixpkgs.nixlore.dev>
In-Reply-To: <357786@nixpkgs.nixlore.dev>
References: <357786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357786/commits/6560a6f22e0fabb43db30c90e7c3210de05c132e
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofi/default.nix | 72 -------------------------
 pkgs/applications/misc/rofi/wayland.nix | 34 ------------
 pkgs/applications/misc/rofi/wrapper.nix | 42 ---------------
 pkgs/by-name/ro/rofi/package.nix        | 72 +++++++++++++++++++++++++
 pkgs/by-name/ro/rofi/wayland.nix        | 34 ++++++++++++
 pkgs/by-name/ro/rofi/wrapper.nix        | 42 +++++++++++++++
 pkgs/top-level/all-packages.nix         |  1 -
 7 files changed, 148 insertions(+), 149 deletions(-)
 delete mode 100644 pkgs/applications/misc/rofi/default.nix
 delete mode 100644 pkgs/applications/misc/rofi/wayland.nix
 delete mode 100644 pkgs/applications/misc/rofi/wrapper.nix
 create mode 100644 pkgs/by-name/ro/rofi/package.nix
 create mode 100644 pkgs/by-name/ro/rofi/wayland.nix
 create mode 100644 pkgs/by-name/ro/rofi/wrapper.nix

diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
deleted file mode 100644
index cad73779a85e..000000000000
--- a/pkgs/applications/misc/rofi/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, meson
-, ninja
-, pkg-config
-, libxkbcommon
-, pango
-, which
-, git
-, cairo
-, libxcb
-, xcbutil
-, xcbutilwm
-, xcbutilxrm
-, xcb-util-cursor
-, libstartup_notification
-, bison
-, flex
-, librsvg
-, check
-, glib
-, buildPackages
-}:
-
-stdenv.mkDerivation rec {
-  pname = "rofi-unwrapped";
-  version = "1.7.5";
-
-  src = fetchFromGitHub {
-    owner = "davatorium";
-    repo = "rofi";
-    rev = version;
-    fetchSubmodules = true;
-    hash = "sha256-3XFusKeckagEPfbLtt1xAVTEfn1Qebdi/Iq1AYbHCR4=";
-  };
-
-  preConfigure = ''
-    patchShebangs "script"
-    # root not present in build /etc/passwd
-    sed -i 's/~root/~nobody/g' test/helper-expand.c
-  '';
-
-  depsBuildBuild = [ buildPackages.stdenv.cc pkg-config glib ];
-  nativeBuildInputs = [ meson ninja pkg-config flex bison ];
-  buildInputs = [
-    libxkbcommon
-    pango
-    cairo
-    git
-    librsvg
-    check
-    libstartup_notification
-    libxcb
-    xcbutil
-    xcbutilwm
-    xcbutilxrm
-    xcb-util-cursor
-    which
-  ];
-
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Window switcher, run dialog and dmenu replacement";
-    homepage = "https://github.com/davatorium/rofi";
-    license = licenses.mit;
-    maintainers = with maintainers; [ bew ];
-    platforms = with platforms; linux;
-    mainProgram = "rofi";
-  };
-}
diff --git a/pkgs/applications/misc/rofi/wayland.nix b/pkgs/applications/misc/rofi/wayland.nix
deleted file mode 100644
index ee0a183f6b5d..000000000000
--- a/pkgs/applications/misc/rofi/wayland.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib
-, fetchFromGitHub
-, rofi-unwrapped
-, wayland-scanner
-, pkg-config
-, wayland-protocols
-, wayland
-}:
-
-rofi-unwrapped.overrideAttrs (oldAttrs: rec {
-  pname = "rofi-wayland-unwrapped";
-  version = "1.7.5+wayland3";
-
-  src = fetchFromGitHub {
-    owner = "lbonn";
-    repo = "rofi";
-    rev = version;
-    fetchSubmodules = true;
-    hash = "sha256-pKxraG3fhBh53m+bLPzCigRr6dBcH/A9vbdf67CO2d8=";
-  };
-
-  depsBuildBuild = oldAttrs.depsBuildBuild ++ [ pkg-config ];
-  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ wayland-protocols wayland-scanner ];
-  buildInputs = oldAttrs.buildInputs ++ [ wayland wayland-protocols ];
-
-  meta = with lib; {
-    description = "Window switcher, run dialog and dmenu replacement for Wayland";
-    homepage = "https://github.com/lbonn/rofi";
-    license = licenses.mit;
-    mainProgram = "rofi";
-    maintainers = with maintainers; [ bew ];
-    platforms = with platforms; linux;
-  };
-})
diff --git a/pkgs/applications/misc/rofi/wrapper.nix b/pkgs/applications/misc/rofi/wrapper.nix
deleted file mode 100644
index 3f08a5047590..000000000000
--- a/pkgs/applications/misc/rofi/wrapper.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ symlinkJoin, lib, rofi-unwrapped, makeWrapper, wrapGAppsHook3, gdk-pixbuf, hicolor-icon-theme, theme ? null, plugins ? [], symlink-dmenu ? false }:
-
-symlinkJoin {
-  name = "rofi-${rofi-unwrapped.version}";
-
-  paths = [
-    rofi-unwrapped.out
-  ] ++ (lib.forEach plugins (p: p.out));
-
-  nativeBuildInputs = [ makeWrapper wrapGAppsHook3 ];
-  buildInputs = [ gdk-pixbuf ];
-
-  preferLocalBuild = true;
-  passthru.unwrapped = rofi-unwrapped;
-
-  dontWrapGApps = true;
-
-  postBuild = ''
-    rm -rf $out/bin
-    mkdir $out/bin
-    ln -s ${rofi-unwrapped}/bin/* $out/bin
-    rm $out/bin/rofi
-
-    gappsWrapperArgsHook
-    makeWrapper ${rofi-unwrapped}/bin/rofi $out/bin/rofi \
-      ''${gappsWrapperArgs[@]} \
-      --prefix XDG_DATA_DIRS : ${hicolor-icon-theme}/share \
-      ${lib.optionalString (plugins != []) ''--prefix XDG_DATA_DIRS : ${lib.concatStringsSep ":" (lib.forEach plugins (p: "${p.out}/share"))}''} \
-      ${lib.optionalString (theme != null) ''--add-flags "-theme ${theme}"''} \
-      ${lib.optionalString (plugins != []) ''--add-flags "-plugin-path $out/lib/rofi"''}
-
-    ${lib.optionalString symlink-dmenu "ln -s ${rofi-unwrapped}/bin/rofi $out/bin/dmenu"}
-
-    rm $out/bin/rofi-theme-selector
-    makeWrapper ${rofi-unwrapped}/bin/rofi-theme-selector $out/bin/rofi-theme-selector \
-      --prefix XDG_DATA_DIRS : $out/share
-  '';
-
-  meta = rofi-unwrapped.meta // {
-    priority = (rofi-unwrapped.meta.priority or lib.meta.defaultPriority) - 1;
-  };
-}
diff --git a/pkgs/by-name/ro/rofi/package.nix b/pkgs/by-name/ro/rofi/package.nix
new file mode 100644
index 000000000000..cad73779a85e
--- /dev/null
+++ b/pkgs/by-name/ro/rofi/package.nix
@@ -0,0 +1,72 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, meson
+, ninja
+, pkg-config
+, libxkbcommon
+, pango
+, which
+, git
+, cairo
+, libxcb
+, xcbutil
+, xcbutilwm
+, xcbutilxrm
+, xcb-util-cursor
+, libstartup_notification
+, bison
+, flex
+, librsvg
+, check
+, glib
+, buildPackages
+}:
+
+stdenv.mkDerivation rec {
+  pname = "rofi-unwrapped";
+  version = "1.7.5";
+
+  src = fetchFromGitHub {
+    owner = "davatorium";
+    repo = "rofi";
+    rev = version;
+    fetchSubmodules = true;
+    hash = "sha256-3XFusKeckagEPfbLtt1xAVTEfn1Qebdi/Iq1AYbHCR4=";
+  };
+
+  preConfigure = ''
+    patchShebangs "script"
+    # root not present in build /etc/passwd
+    sed -i 's/~root/~nobody/g' test/helper-expand.c
+  '';
+
+  depsBuildBuild = [ buildPackages.stdenv.cc pkg-config glib ];
+  nativeBuildInputs = [ meson ninja pkg-config flex bison ];
+  buildInputs = [
+    libxkbcommon
+    pango
+    cairo
+    git
+    librsvg
+    check
+    libstartup_notification
+    libxcb
+    xcbutil
+    xcbutilwm
+    xcbutilxrm
+    xcb-util-cursor
+    which
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Window switcher, run dialog and dmenu replacement";
+    homepage = "https://github.com/davatorium/rofi";
+    license = licenses.mit;
+    maintainers = with maintainers; [ bew ];
+    platforms = with platforms; linux;
+    mainProgram = "rofi";
+  };
+}
diff --git a/pkgs/by-name/ro/rofi/wayland.nix b/pkgs/by-name/ro/rofi/wayland.nix
new file mode 100644
index 000000000000..ee0a183f6b5d
--- /dev/null
+++ b/pkgs/by-name/ro/rofi/wayland.nix
@@ -0,0 +1,34 @@
+{ lib
+, fetchFromGitHub
+, rofi-unwrapped
+, wayland-scanner
+, pkg-config
+, wayland-protocols
+, wayland
+}:
+
+rofi-unwrapped.overrideAttrs (oldAttrs: rec {
+  pname = "rofi-wayland-unwrapped";
+  version = "1.7.5+wayland3";
+
+  src = fetchFromGitHub {
+    owner = "lbonn";
+    repo = "rofi";
+    rev = version;
+    fetchSubmodules = true;
+    hash = "sha256-pKxraG3fhBh53m+bLPzCigRr6dBcH/A9vbdf67CO2d8=";
+  };
+
+  depsBuildBuild = oldAttrs.depsBuildBuild ++ [ pkg-config ];
+  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ wayland-protocols wayland-scanner ];
+  buildInputs = oldAttrs.buildInputs ++ [ wayland wayland-protocols ];
+
+  meta = with lib; {
+    description = "Window switcher, run dialog and dmenu replacement for Wayland";
+    homepage = "https://github.com/lbonn/rofi";
+    license = licenses.mit;
+    mainProgram = "rofi";
+    maintainers = with maintainers; [ bew ];
+    platforms = with platforms; linux;
+  };
+})
diff --git a/pkgs/by-name/ro/rofi/wrapper.nix b/pkgs/by-name/ro/rofi/wrapper.nix
new file mode 100644
index 000000000000..3f08a5047590
--- /dev/null
+++ b/pkgs/by-name/ro/rofi/wrapper.nix
@@ -0,0 +1,42 @@
+{ symlinkJoin, lib, rofi-unwrapped, makeWrapper, wrapGAppsHook3, gdk-pixbuf, hicolor-icon-theme, theme ? null, plugins ? [], symlink-dmenu ? false }:
+
+symlinkJoin {
+  name = "rofi-${rofi-unwrapped.version}";
+
+  paths = [
+    rofi-unwrapped.out
+  ] ++ (lib.forEach plugins (p: p.out));
+
+  nativeBuildInputs = [ makeWrapper wrapGAppsHook3 ];
+  buildInputs = [ gdk-pixbuf ];
+
+  preferLocalBuild = true;
+  passthru.unwrapped = rofi-unwrapped;
+
+  dontWrapGApps = true;
+
+  postBuild = ''
+    rm -rf $out/bin
+    mkdir $out/bin
+    ln -s ${rofi-unwrapped}/bin/* $out/bin
+    rm $out/bin/rofi
+
+    gappsWrapperArgsHook
+    makeWrapper ${rofi-unwrapped}/bin/rofi $out/bin/rofi \
+      ''${gappsWrapperArgs[@]} \
+      --prefix XDG_DATA_DIRS : ${hicolor-icon-theme}/share \
+      ${lib.optionalString (plugins != []) ''--prefix XDG_DATA_DIRS : ${lib.concatStringsSep ":" (lib.forEach plugins (p: "${p.out}/share"))}''} \
+      ${lib.optionalString (theme != null) ''--add-flags "-theme ${theme}"''} \
+      ${lib.optionalString (plugins != []) ''--add-flags "-plugin-path $out/lib/rofi"''}
+
+    ${lib.optionalString symlink-dmenu "ln -s ${rofi-unwrapped}/bin/rofi $out/bin/dmenu"}
+
+    rm $out/bin/rofi-theme-selector
+    makeWrapper ${rofi-unwrapped}/bin/rofi-theme-selector $out/bin/rofi-theme-selector \
+      --prefix XDG_DATA_DIRS : $out/share
+  '';
+
+  meta = rofi-unwrapped.meta // {
+    priority = (rofi-unwrapped.meta.priority or lib.meta.defaultPriority) - 1;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 21f4903f166b..9f7cdb158dd2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15693,7 +15693,6 @@ with pkgs;
   rke2 = rke2_stable;
 
   rofi-unwrapped = callPackage ../applications/misc/rofi { };
-  rofi = callPackage ../applications/misc/rofi/wrapper.nix { };
   rofi-wayland-unwrapped = callPackage ../applications/misc/rofi/wayland.nix { };
   rofi-wayland = callPackage ../applications/misc/rofi/wrapper.nix {
     rofi-unwrapped = rofi-wayland-unwrapped;

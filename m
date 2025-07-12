From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/22] dwm: move to pkgs/by-name
Date: Sat, 12 Jul 2025 16:27:06 +0000
Message-ID: <424634.patch.8fb8dc8382d2@nixpkgs.nixlore.dev>
In-Reply-To: <424634@nixpkgs.nixlore.dev>
References: <424634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424634/commits/8fb8dc8382d2a38cf5121763725a005468692874
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/dwm/default.nix           | 78 -------------------
 pkgs/by-name/dw/dwm/package.nix               | 78 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 78 insertions(+), 80 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/dwm/default.nix
 create mode 100644 pkgs/by-name/dw/dwm/package.nix

diff --git a/pkgs/applications/window-managers/dwm/default.nix b/pkgs/applications/window-managers/dwm/default.nix
deleted file mode 100644
index 62fb5a5e1043..000000000000
--- a/pkgs/applications/window-managers/dwm/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libX11,
-  libXinerama,
-  libXft,
-  writeText,
-  pkg-config,
-  # customization
-  config,
-  conf ? config.dwm.conf or null,
-  patches ? config.dwm.patches or [ ],
-  extraLibs ? config.dwm.extraLibs or [ ],
-  # update script dependencies
-  gitUpdater,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "dwm";
-  version = "6.5";
-
-  src = fetchurl {
-    url = "https://dl.suckless.org/dwm/${pname}-${version}.tar.gz";
-    sha256 = "sha256-Ideev6ny+5MUGDbCZmy4H0eExp1k5/GyNS+blwuglyk=";
-  };
-
-  nativeBuildInputs = lib.optional stdenv.hostPlatform.isStatic pkg-config;
-
-  buildInputs = [
-    libX11
-    libXinerama
-    libXft
-  ] ++ extraLibs;
-
-  prePatch = ''
-    sed -i "s@/usr/local@$out@" config.mk
-  '';
-
-  preBuild = lib.optional stdenv.hostPlatform.isStatic ''
-    makeFlagsArray+=(LDFLAGS="$(${stdenv.cc.targetPrefix}pkg-config --static --libs x11 xinerama xft)")
-  '';
-
-  # Allow users set their own list of patches
-  inherit patches;
-
-  # Allow users to set the config.def.h file containing the configuration
-  postPatch =
-    let
-      configFile =
-        if lib.isDerivation conf || builtins.isPath conf then conf else writeText "config.def.h" conf;
-    in
-    lib.optionalString (conf != null) "cp ${configFile} config.def.h";
-
-  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
-
-  passthru.updateScript = gitUpdater {
-    url = "git://git.suckless.org/dwm";
-  };
-
-  meta = with lib; {
-    homepage = "https://dwm.suckless.org/";
-    description = "Extremely fast, small, and dynamic window manager for X";
-    longDescription = ''
-      dwm is a dynamic window manager for X. It manages windows in tiled,
-      monocle and floating layouts. All of the layouts can be applied
-      dynamically, optimising the environment for the application in use and the
-      task performed.
-      Windows are grouped by tags. Each window can be tagged with one or
-      multiple tags. Selecting certain tags displays all windows with these
-      tags.
-    '';
-    license = licenses.mit;
-    maintainers = with maintainers; [ neonfuz ];
-    platforms = platforms.all;
-    mainProgram = "dwm";
-  };
-}
diff --git a/pkgs/by-name/dw/dwm/package.nix b/pkgs/by-name/dw/dwm/package.nix
new file mode 100644
index 000000000000..62fb5a5e1043
--- /dev/null
+++ b/pkgs/by-name/dw/dwm/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libX11,
+  libXinerama,
+  libXft,
+  writeText,
+  pkg-config,
+  # customization
+  config,
+  conf ? config.dwm.conf or null,
+  patches ? config.dwm.patches or [ ],
+  extraLibs ? config.dwm.extraLibs or [ ],
+  # update script dependencies
+  gitUpdater,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dwm";
+  version = "6.5";
+
+  src = fetchurl {
+    url = "https://dl.suckless.org/dwm/${pname}-${version}.tar.gz";
+    sha256 = "sha256-Ideev6ny+5MUGDbCZmy4H0eExp1k5/GyNS+blwuglyk=";
+  };
+
+  nativeBuildInputs = lib.optional stdenv.hostPlatform.isStatic pkg-config;
+
+  buildInputs = [
+    libX11
+    libXinerama
+    libXft
+  ] ++ extraLibs;
+
+  prePatch = ''
+    sed -i "s@/usr/local@$out@" config.mk
+  '';
+
+  preBuild = lib.optional stdenv.hostPlatform.isStatic ''
+    makeFlagsArray+=(LDFLAGS="$(${stdenv.cc.targetPrefix}pkg-config --static --libs x11 xinerama xft)")
+  '';
+
+  # Allow users set their own list of patches
+  inherit patches;
+
+  # Allow users to set the config.def.h file containing the configuration
+  postPatch =
+    let
+      configFile =
+        if lib.isDerivation conf || builtins.isPath conf then conf else writeText "config.def.h" conf;
+    in
+    lib.optionalString (conf != null) "cp ${configFile} config.def.h";
+
+  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
+
+  passthru.updateScript = gitUpdater {
+    url = "git://git.suckless.org/dwm";
+  };
+
+  meta = with lib; {
+    homepage = "https://dwm.suckless.org/";
+    description = "Extremely fast, small, and dynamic window manager for X";
+    longDescription = ''
+      dwm is a dynamic window manager for X. It manages windows in tiled,
+      monocle and floating layouts. All of the layouts can be applied
+      dynamically, optimising the environment for the application in use and the
+      task performed.
+      Windows are grouped by tags. Each window can be tagged with one or
+      multiple tags. Selecting certain tags displays all windows with these
+      tags.
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [ neonfuz ];
+    platforms = platforms.all;
+    mainProgram = "dwm";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ba9311b383ce..fa4f58b9d35f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12042,8 +12042,6 @@ with pkgs;
     wlroots = wlroots_0_18;
   };
 
-  dwm = callPackage ../applications/window-managers/dwm { };
-
   evilwm = callPackage ../applications/window-managers/evilwm {
     patches = config.evilwm.patches or [ ];
   };

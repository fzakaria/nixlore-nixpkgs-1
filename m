From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] bulky: Move from cinnamon scope to top-level
Date: Sun, 14 Jul 2024 16:09:37 +0000
Message-ID: <327144.patch.029c124ea8d9@nixpkgs.nixlore.dev>
In-Reply-To: <327144@nixpkgs.nixlore.dev>
References: <327144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327144/commits/029c124ea8d9eaaecbae9e026d5b603dcb3fa591
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulky/package.nix        | 67 ++++++++++++++++++++++++
 pkgs/desktops/cinnamon/bulky/default.nix | 67 ------------------------
 pkgs/desktops/cinnamon/default.nix       |  3 +-
 3 files changed, 68 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/by-name/bu/bulky/package.nix
 delete mode 100644 pkgs/desktops/cinnamon/bulky/default.nix

diff --git a/pkgs/by-name/bu/bulky/package.nix b/pkgs/by-name/bu/bulky/package.nix
new file mode 100644
index 000000000000..df9c7bb5d16f
--- /dev/null
+++ b/pkgs/by-name/bu/bulky/package.nix
@@ -0,0 +1,67 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, wrapGAppsHook3
+, python3
+, gobject-introspection
+, gsettings-desktop-schemas
+, gettext
+, gtk3
+, glib
+, common-licenses
+}:
+
+stdenv.mkDerivation rec {
+  pname = "bulky";
+  version = "3.4";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = "bulky";
+    rev = version;
+    hash = "sha256-YByzRDL/LuI/VwBHLRZ3+S2VnttYeuMgJpRLPhR/NCA=";
+  };
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    gsettings-desktop-schemas
+    gettext
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    (python3.withPackages (p: with p; [ pygobject3 magic setproctitle ]))
+    gsettings-desktop-schemas
+    gtk3
+    glib
+  ];
+
+  postPatch = ''
+    substituteInPlace usr/lib/bulky/bulky.py \
+                     --replace "/usr/share/locale" "$out/share/locale" \
+                     --replace /usr/share/bulky "$out/share/bulky" \
+                     --replace /usr/share/common-licenses "${common-licenses}/share/common-licenses" \
+                     --replace __DEB_VERSION__  "${version}"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    chmod +x usr/share/applications/*
+    cp -ra usr $out
+    ln -sf $out/lib/bulky/bulky.py $out/bin/bulky
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    glib-compile-schemas $out/share/glib-2.0/schemas
+  '';
+
+  meta = with lib; {
+    description = "Bulk rename app";
+    mainProgram = "bulky";
+    homepage = "https://github.com/linuxmint/bulky";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = teams.cinnamon.members;
+  };
+}
diff --git a/pkgs/desktops/cinnamon/bulky/default.nix b/pkgs/desktops/cinnamon/bulky/default.nix
deleted file mode 100644
index df9c7bb5d16f..000000000000
--- a/pkgs/desktops/cinnamon/bulky/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, wrapGAppsHook3
-, python3
-, gobject-introspection
-, gsettings-desktop-schemas
-, gettext
-, gtk3
-, glib
-, common-licenses
-}:
-
-stdenv.mkDerivation rec {
-  pname = "bulky";
-  version = "3.4";
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = "bulky";
-    rev = version;
-    hash = "sha256-YByzRDL/LuI/VwBHLRZ3+S2VnttYeuMgJpRLPhR/NCA=";
-  };
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    gsettings-desktop-schemas
-    gettext
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    (python3.withPackages (p: with p; [ pygobject3 magic setproctitle ]))
-    gsettings-desktop-schemas
-    gtk3
-    glib
-  ];
-
-  postPatch = ''
-    substituteInPlace usr/lib/bulky/bulky.py \
-                     --replace "/usr/share/locale" "$out/share/locale" \
-                     --replace /usr/share/bulky "$out/share/bulky" \
-                     --replace /usr/share/common-licenses "${common-licenses}/share/common-licenses" \
-                     --replace __DEB_VERSION__  "${version}"
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    chmod +x usr/share/applications/*
-    cp -ra usr $out
-    ln -sf $out/lib/bulky/bulky.py $out/bin/bulky
-    runHook postInstall
-  '';
-
-  postInstall = ''
-    glib-compile-schemas $out/share/glib-2.0/schemas
-  '';
-
-  meta = with lib; {
-    description = "Bulk rename app";
-    mainProgram = "bulky";
-    homepage = "https://github.com/linuxmint/bulky";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = teams.cinnamon.members;
-  };
-}
diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
index 5b5ca276425a..fadc269a6382 100644
--- a/pkgs/desktops/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/default.nix
@@ -22,8 +22,6 @@ lib.makeScope pkgs.newScope (self: with self; {
     nemo-python
   ];
 
-  # blueberry -> pkgs/tools/bluetooth/blueberry/default.nix
-  bulky = callPackage ./bulky { };
   cinnamon-common = callPackage ./cinnamon-common { };
   cinnamon-control-center = callPackage ./cinnamon-control-center { };
   cinnamon-desktop = callPackage ./cinnamon-desktop { };
@@ -55,5 +53,6 @@ lib.makeScope pkgs.newScope (self: with self; {
   xviewer = callPackage ./xviewer { };
 }) // lib.optionalAttrs config.allowAliases {
   # Aliases need to be outside the scope or they will shadow the attributes from parent scope.
+  bulky = lib.warn "cinnamon.bulky was moved to top-level. Please use pkgs.bulky directly." pkgs.bulky; # Added on 2024-07-14
   xapps = pkgs.cinnamon.xapp; # added 2022-07-27
 }

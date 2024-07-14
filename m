From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] folder-color-switcher: Move from cinnamon scope to top-level
Date: Sun, 14 Jul 2024 16:09:43 +0000
Message-ID: <327144.patch.1edf8fb1c379@nixpkgs.nixlore.dev>
In-Reply-To: <327144@nixpkgs.nixlore.dev>
References: <327144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327144/commits/1edf8fb1c379597854760bb9117e559bc9a32490
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fo/folder-color-switcher/package.nix      | 55 +++++++++++++++++++
 pkgs/desktops/cinnamon/default.nix            |  4 +-
 .../folder-color-switcher/default.nix         | 55 -------------------
 3 files changed, 57 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/fo/folder-color-switcher/package.nix
 delete mode 100644 pkgs/desktops/cinnamon/folder-color-switcher/default.nix

diff --git a/pkgs/by-name/fo/folder-color-switcher/package.nix b/pkgs/by-name/fo/folder-color-switcher/package.nix
new file mode 100644
index 000000000000..9870ed046d34
--- /dev/null
+++ b/pkgs/by-name/fo/folder-color-switcher/package.nix
@@ -0,0 +1,55 @@
+{ stdenvNoCC
+, lib
+, fetchFromGitHub
+, gettext
+, python3
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "folder-color-switcher";
+  version = "1.6.3";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = pname;
+    # They don't really do tags, this is just a named commit.
+    rev = "35aa5b9839935fc3415ba6b7c77171459e7325fa";
+    sha256 = "sha256-2ItjQ3CO1kG2QdAEqNxlrZ1AOfHmUBCE99kLalU7AUc=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    python3.pkgs.wrapPython
+  ];
+
+  postPatch = ''
+    substituteInPlace usr/share/nemo-python/extensions/nemo-folder-color-switcher.py \
+      --replace "/usr/share/locale" "$out/share/locale" \
+      --replace "/usr/share/folder-color-switcher/colors.d" "/run/current-system/sw/share/folder-color-switcher/colors.d" \
+      --replace "/usr/share/folder-color-switcher/color.svg" "$out/share/folder-color-switcher/color.svg"
+
+    substituteInPlace usr/share/caja-python/extensions/caja-folder-color-switcher.py \
+      --replace "/usr/share/folder-color-switcher/colors.d" "/run/current-system/sw/share/folder-color-switcher/colors.d"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    mv usr/share $out
+
+    runHook postInstall
+  '';
+
+  # For Gdk.cairo_surface_create_from_pixbuf()
+  # TypeError: Couldn't find foreign struct converter for 'cairo.Surface'
+  passthru.nemoPythonExtensionDeps = [ python3.pkgs.pycairo ];
+
+  meta = with lib; {
+    homepage = "https://github.com/linuxmint/folder-color-switcher";
+    description = "Change folder colors for Nemo and Caja";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = teams.cinnamon.members;
+  };
+}
diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
index 56c39b62257e..caafd5c8aefc 100644
--- a/pkgs/desktops/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/default.nix
@@ -16,7 +16,7 @@ lib.makeScope pkgs.newScope (self: with self; {
   # We keep this in sync with a default Mint installation
   # Right now (only) nemo-share is missing
   nemoExtensions = [
-    folder-color-switcher
+    pkgs.folder-color-switcher
     nemo-emblems
     nemo-fileroller
     nemo-python
@@ -32,7 +32,6 @@ lib.makeScope pkgs.newScope (self: with self; {
   cinnamon-session = callPackage ./cinnamon-session { };
   cinnamon-settings-daemon = callPackage ./cinnamon-settings-daemon { };
   cjs = callPackage ./cjs { };
-  folder-color-switcher = callPackage ./folder-color-switcher { };
   nemo = callPackage ./nemo { };
   nemo-emblems = callPackage ./nemo-extensions/nemo-emblems { };
   nemo-fileroller = callPackage ./nemo-extensions/nemo-fileroller { };
@@ -50,6 +49,7 @@ lib.makeScope pkgs.newScope (self: with self; {
 }) // lib.optionalAttrs config.allowAliases {
   # Aliases need to be outside the scope or they will shadow the attributes from parent scope.
   bulky = lib.warn "cinnamon.bulky was moved to top-level. Please use pkgs.bulky directly." pkgs.bulky; # Added on 2024-07-14
+  folder-color-switcher = lib.warn "cinnamon.folder-color-switcher was moved to top-level. Please use pkgs.folder-color-switcher directly." pkgs.folder-color-switcher; # Added on 2024-07-14
   pix = lib.warn "cinnamon.pix was moved to top-level. Please use pkgs.pix directly." pkgs.pix; # Added on 2024-07-14
   warpinator = lib.warn "cinnamon.warpinator was moved to top-level. Please use pkgs.warpinator directly." pkgs.warpinator; # Added on 2024-07-14
   xapps = pkgs.cinnamon.xapp; # added 2022-07-27
diff --git a/pkgs/desktops/cinnamon/folder-color-switcher/default.nix b/pkgs/desktops/cinnamon/folder-color-switcher/default.nix
deleted file mode 100644
index 9870ed046d34..000000000000
--- a/pkgs/desktops/cinnamon/folder-color-switcher/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ stdenvNoCC
-, lib
-, fetchFromGitHub
-, gettext
-, python3
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "folder-color-switcher";
-  version = "1.6.3";
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = pname;
-    # They don't really do tags, this is just a named commit.
-    rev = "35aa5b9839935fc3415ba6b7c77171459e7325fa";
-    sha256 = "sha256-2ItjQ3CO1kG2QdAEqNxlrZ1AOfHmUBCE99kLalU7AUc=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    python3.pkgs.wrapPython
-  ];
-
-  postPatch = ''
-    substituteInPlace usr/share/nemo-python/extensions/nemo-folder-color-switcher.py \
-      --replace "/usr/share/locale" "$out/share/locale" \
-      --replace "/usr/share/folder-color-switcher/colors.d" "/run/current-system/sw/share/folder-color-switcher/colors.d" \
-      --replace "/usr/share/folder-color-switcher/color.svg" "$out/share/folder-color-switcher/color.svg"
-
-    substituteInPlace usr/share/caja-python/extensions/caja-folder-color-switcher.py \
-      --replace "/usr/share/folder-color-switcher/colors.d" "/run/current-system/sw/share/folder-color-switcher/colors.d"
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    mv usr/share $out
-
-    runHook postInstall
-  '';
-
-  # For Gdk.cairo_surface_create_from_pixbuf()
-  # TypeError: Couldn't find foreign struct converter for 'cairo.Surface'
-  passthru.nemoPythonExtensionDeps = [ python3.pkgs.pycairo ];
-
-  meta = with lib; {
-    homepage = "https://github.com/linuxmint/folder-color-switcher";
-    description = "Change folder colors for Nemo and Caja";
-    license = licenses.gpl3Only;
-    platforms = platforms.linux;
-    maintainers = teams.cinnamon.members;
-  };
-}

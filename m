From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] hunspell: migrate to by-name
Date: Sat, 15 Mar 2025 22:52:57 +0000
Message-ID: <390242.patch.ba069577ebb4@nixpkgs.nixlore.dev>
In-Reply-To: <390242@nixpkgs.nixlore.dev>
References: <390242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390242/commits/ba069577ebb4282db4dbccb9e3decc2b8dbde573
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bdaec34cfd783943c4b3ddc2f3accedcaa9d2f35)
---
 ...ok-in-XDG_DATA_DIRS-for-dictionaries.patch |  37 +++++++
 pkgs/by-name/hu/hunspell/package.nix          | 101 ++++++++++++++++++
 pkgs/by-name/hu/hunspell/wrapper.nix          |  18 ++++
 ...ok-in-XDG_DATA_DIRS-for-dictionaries.patch |  37 -------
 .../libraries/hunspell/default.nix            | 101 ------------------
 .../libraries/hunspell/wrapper.nix            |  18 ----
 pkgs/top-level/all-packages.nix               |   4 +-
 7 files changed, 157 insertions(+), 159 deletions(-)
 create mode 100644 pkgs/by-name/hu/hunspell/0001-Make-hunspell-look-in-XDG_DATA_DIRS-for-dictionaries.patch
 create mode 100644 pkgs/by-name/hu/hunspell/package.nix
 create mode 100644 pkgs/by-name/hu/hunspell/wrapper.nix
 delete mode 100644 pkgs/development/libraries/hunspell/0001-Make-hunspell-look-in-XDG_DATA_DIRS-for-dictionaries.patch
 delete mode 100644 pkgs/development/libraries/hunspell/default.nix
 delete mode 100644 pkgs/development/libraries/hunspell/wrapper.nix

diff --git a/pkgs/by-name/hu/hunspell/0001-Make-hunspell-look-in-XDG_DATA_DIRS-for-dictionaries.patch b/pkgs/by-name/hu/hunspell/0001-Make-hunspell-look-in-XDG_DATA_DIRS-for-dictionaries.patch
new file mode 100644
index 000000000000..4607f8b8ee09
--- /dev/null
+++ b/pkgs/by-name/hu/hunspell/0001-Make-hunspell-look-in-XDG_DATA_DIRS-for-dictionaries.patch
@@ -0,0 +1,37 @@
+From 8c67f314de2684d77315eecd99ef091d441f17dd Mon Sep 17 00:00:00 2001
+From: Matthew Bauer <mjbauer95@gmail.com>
+Date: Wed, 24 Jul 2019 15:35:18 -0400
+Subject: [PATCH] Make hunspell look in XDG_DATA_DIRS for dictionaries
+
+Some dictionaries may exist but only show up under XDG_DATA_DIRS. For
+instance, $HOME/.local/share/hunspell could contain some dictionaries.
+
+This patch adds each directory in the hunspell subdir of each
+XDG_DATA_DIRS to the lookup path.
+
+Upstream pr is available at: https://github.com/hunspell/hunspell/pull/637
+---
+ src/tools/hunspell.cxx | 7 +++++++
+ 1 file changed, 7 insertions(+)
+
+diff --git a/src/tools/hunspell.cxx b/src/tools/hunspell.cxx
+index 690e34a..6cd127e 100644
+--- a/src/tools/hunspell.cxx
++++ b/src/tools/hunspell.cxx
+@@ -2044,6 +2044,13 @@ int main(int argc, char** argv) {
+     if (getenv("DICPATH")) {
+       path_std_str.append(getenv("DICPATH")).append(PATHSEP);
+     }
++    if (getenv("XDG_DATA_DIRS")) {
++      char* dir = strtok(getenv("XDG_DATA_DIRS"), ":");
++      while (dir != NULL) {
++        path_std_str.append(dir).append("/hunspell:");
++        dir = strtok(NULL, ":");
++      }
++    }
+     path_std_str.append(LIBDIR).append(PATHSEP);
+     if (HOME) {
+       const char * userooodir[] = USEROOODIR;
+-- 
+2.22.0
+
diff --git a/pkgs/by-name/hu/hunspell/package.nix b/pkgs/by-name/hu/hunspell/package.nix
new file mode 100644
index 000000000000..45b7105a4ef3
--- /dev/null
+++ b/pkgs/by-name/hu/hunspell/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  stdenv,
+  autoreconfHook,
+  fetchFromGitHub,
+  ncurses,
+  nix-update-script,
+  readline,
+  testers,
+  validatePkgConfig,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hunspell";
+  version = "1.7.2";
+
+  outputs = [
+    "bin"
+    "dev"
+    "out"
+    "man"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "hunspell";
+    repo = "hunspell";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-x2FXxnVIqsf5/UEQcvchAndXBv/3mW8Z55djQAFgNA8=";
+  };
+
+  patches = [ ./0001-Make-hunspell-look-in-XDG_DATA_DIRS-for-dictionaries.patch ];
+
+  postPatch = ''
+    patchShebangs tests
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    validatePkgConfig
+  ];
+
+  buildInputs = [
+    ncurses
+    readline
+  ];
+
+  autoreconfFlags = [ "-vfi" ];
+
+  configureFlags = [
+    "--with-ui"
+    "--with-readline"
+  ];
+
+  hardeningDisable = [ "format" ];
+
+  passthru = {
+    tests = {
+      pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+      version = testers.testVersion { package = finalAttrs.finalPackage; };
+    };
+
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Spell checker";
+    longDescription = ''
+      Hunspell is the spell checker of LibreOffice, OpenOffice.org, Mozilla
+      Firefox 3 & Thunderbird, Google Chrome, and it is also used by
+      proprietary software packages, like macOS, InDesign, memoQ, Opera and
+      SDL Trados.
+
+      Main features:
+
+      * Extended support for language peculiarities; Unicode character encoding, compounding and complex morphology.
+      * Improved suggestion using n-gram similarity, rule and dictionary based pronunciation data.
+      * Morphological analysis, stemming and generation.
+      * Hunspell is based on MySpell and works also with MySpell dictionaries.
+      * C++ library under GPL/LGPL/MPL tri-license.
+      * Interfaces and ports:
+        * Enchant (Generic spelling library from the Abiword project),
+        * XSpell (macOS port, but Hunspell is part of the macOS from version 10.6 (Snow Leopard), and
+            now it is enough to place Hunspell dictionary files into
+            ~/Library/Spelling or /Library/Spelling for spell checking),
+        * Delphi, Java (JNA, JNI), Perl, .NET, Python, Ruby ([1], [2]), UNO.
+    '';
+    homepage = "http://hunspell.github.io/";
+    changelog = "https://github.com/hunspell/hunspell/releases/tag/${finalAttrs.src.rev}";
+    license = with lib.licenses; [
+      gpl2
+      lgpl21
+      mpl11
+    ];
+    maintainers = with lib.maintainers; [ getchoo ];
+    mainProgram = "hunspell";
+    platforms = lib.platforms.all;
+    pkgConfigModules = [ "hunspell" ];
+  };
+})
diff --git a/pkgs/by-name/hu/hunspell/wrapper.nix b/pkgs/by-name/hu/hunspell/wrapper.nix
new file mode 100644
index 000000000000..47a5e88a03aa
--- /dev/null
+++ b/pkgs/by-name/hu/hunspell/wrapper.nix
@@ -0,0 +1,18 @@
+{
+  stdenv,
+  lib,
+  hunspell,
+  makeWrapper,
+  dicts ? [ ],
+}:
+let
+  searchPath = lib.makeSearchPath "share/hunspell" dicts;
+in
+stdenv.mkDerivation {
+  name = (lib.appendToName "with-dicts" hunspell).name;
+  nativeBuildInputs = [ makeWrapper ];
+  buildCommand = ''
+    makeWrapper ${hunspell.bin}/bin/hunspell $out/bin/hunspell --prefix DICPATH : ${lib.escapeShellArg searchPath}
+  '';
+  meta = removeAttrs hunspell.meta [ "outputsToInstall" ];
+}
diff --git a/pkgs/development/libraries/hunspell/0001-Make-hunspell-look-in-XDG_DATA_DIRS-for-dictionaries.patch b/pkgs/development/libraries/hunspell/0001-Make-hunspell-look-in-XDG_DATA_DIRS-for-dictionaries.patch
deleted file mode 100644
index 4607f8b8ee09..000000000000
--- a/pkgs/development/libraries/hunspell/0001-Make-hunspell-look-in-XDG_DATA_DIRS-for-dictionaries.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-From 8c67f314de2684d77315eecd99ef091d441f17dd Mon Sep 17 00:00:00 2001
-From: Matthew Bauer <mjbauer95@gmail.com>
-Date: Wed, 24 Jul 2019 15:35:18 -0400
-Subject: [PATCH] Make hunspell look in XDG_DATA_DIRS for dictionaries
-
-Some dictionaries may exist but only show up under XDG_DATA_DIRS. For
-instance, $HOME/.local/share/hunspell could contain some dictionaries.
-
-This patch adds each directory in the hunspell subdir of each
-XDG_DATA_DIRS to the lookup path.
-
-Upstream pr is available at: https://github.com/hunspell/hunspell/pull/637
----
- src/tools/hunspell.cxx | 7 +++++++
- 1 file changed, 7 insertions(+)
-
-diff --git a/src/tools/hunspell.cxx b/src/tools/hunspell.cxx
-index 690e34a..6cd127e 100644
---- a/src/tools/hunspell.cxx
-+++ b/src/tools/hunspell.cxx
-@@ -2044,6 +2044,13 @@ int main(int argc, char** argv) {
-     if (getenv("DICPATH")) {
-       path_std_str.append(getenv("DICPATH")).append(PATHSEP);
-     }
-+    if (getenv("XDG_DATA_DIRS")) {
-+      char* dir = strtok(getenv("XDG_DATA_DIRS"), ":");
-+      while (dir != NULL) {
-+        path_std_str.append(dir).append("/hunspell:");
-+        dir = strtok(NULL, ":");
-+      }
-+    }
-     path_std_str.append(LIBDIR).append(PATHSEP);
-     if (HOME) {
-       const char * userooodir[] = USEROOODIR;
--- 
-2.22.0
-
diff --git a/pkgs/development/libraries/hunspell/default.nix b/pkgs/development/libraries/hunspell/default.nix
deleted file mode 100644
index 45b7105a4ef3..000000000000
--- a/pkgs/development/libraries/hunspell/default.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-{
-  lib,
-  stdenv,
-  autoreconfHook,
-  fetchFromGitHub,
-  ncurses,
-  nix-update-script,
-  readline,
-  testers,
-  validatePkgConfig,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "hunspell";
-  version = "1.7.2";
-
-  outputs = [
-    "bin"
-    "dev"
-    "out"
-    "man"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "hunspell";
-    repo = "hunspell";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-x2FXxnVIqsf5/UEQcvchAndXBv/3mW8Z55djQAFgNA8=";
-  };
-
-  patches = [ ./0001-Make-hunspell-look-in-XDG_DATA_DIRS-for-dictionaries.patch ];
-
-  postPatch = ''
-    patchShebangs tests
-  '';
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    autoreconfHook
-    validatePkgConfig
-  ];
-
-  buildInputs = [
-    ncurses
-    readline
-  ];
-
-  autoreconfFlags = [ "-vfi" ];
-
-  configureFlags = [
-    "--with-ui"
-    "--with-readline"
-  ];
-
-  hardeningDisable = [ "format" ];
-
-  passthru = {
-    tests = {
-      pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
-      version = testers.testVersion { package = finalAttrs.finalPackage; };
-    };
-
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Spell checker";
-    longDescription = ''
-      Hunspell is the spell checker of LibreOffice, OpenOffice.org, Mozilla
-      Firefox 3 & Thunderbird, Google Chrome, and it is also used by
-      proprietary software packages, like macOS, InDesign, memoQ, Opera and
-      SDL Trados.
-
-      Main features:
-
-      * Extended support for language peculiarities; Unicode character encoding, compounding and complex morphology.
-      * Improved suggestion using n-gram similarity, rule and dictionary based pronunciation data.
-      * Morphological analysis, stemming and generation.
-      * Hunspell is based on MySpell and works also with MySpell dictionaries.
-      * C++ library under GPL/LGPL/MPL tri-license.
-      * Interfaces and ports:
-        * Enchant (Generic spelling library from the Abiword project),
-        * XSpell (macOS port, but Hunspell is part of the macOS from version 10.6 (Snow Leopard), and
-            now it is enough to place Hunspell dictionary files into
-            ~/Library/Spelling or /Library/Spelling for spell checking),
-        * Delphi, Java (JNA, JNI), Perl, .NET, Python, Ruby ([1], [2]), UNO.
-    '';
-    homepage = "http://hunspell.github.io/";
-    changelog = "https://github.com/hunspell/hunspell/releases/tag/${finalAttrs.src.rev}";
-    license = with lib.licenses; [
-      gpl2
-      lgpl21
-      mpl11
-    ];
-    maintainers = with lib.maintainers; [ getchoo ];
-    mainProgram = "hunspell";
-    platforms = lib.platforms.all;
-    pkgConfigModules = [ "hunspell" ];
-  };
-})
diff --git a/pkgs/development/libraries/hunspell/wrapper.nix b/pkgs/development/libraries/hunspell/wrapper.nix
deleted file mode 100644
index 47a5e88a03aa..000000000000
--- a/pkgs/development/libraries/hunspell/wrapper.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{
-  stdenv,
-  lib,
-  hunspell,
-  makeWrapper,
-  dicts ? [ ],
-}:
-let
-  searchPath = lib.makeSearchPath "share/hunspell" dicts;
-in
-stdenv.mkDerivation {
-  name = (lib.appendToName "with-dicts" hunspell).name;
-  nativeBuildInputs = [ makeWrapper ];
-  buildCommand = ''
-    makeWrapper ${hunspell.bin}/bin/hunspell $out/bin/hunspell --prefix DICPATH : ${lib.escapeShellArg searchPath}
-  '';
-  meta = removeAttrs hunspell.meta [ "outputsToInstall" ];
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2f3bbf774f99..4178e0a88b41 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9626,13 +9626,11 @@ with pkgs;
 
   hspellDicts = callPackage ../development/libraries/hspell/dicts.nix { };
 
-  hunspell = callPackage ../development/libraries/hunspell { };
-
   hunspellDicts = recurseIntoAttrs (callPackages ../development/libraries/hunspell/dictionaries.nix {});
 
   hunspellDictsChromium = recurseIntoAttrs (callPackages ../development/libraries/hunspell/dictionaries-chromium.nix {});
 
-  hunspellWithDicts = dicts: callPackage ../development/libraries/hunspell/wrapper.nix { inherit dicts; };
+  hunspellWithDicts = dicts: callPackage ../by-name/hu/hunspell/wrapper.nix { inherit dicts; };
 
   hydra = callPackage ../by-name/hy/hydra/package.nix { nix = nixVersions.nix_2_24; };
 

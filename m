From: "Thomas Singer" <tmssngr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] smartgithg: rename to "smartgit"
Date: Tue, 25 Feb 2025 11:24:17 +0000
Message-ID: <384989.patch.fdad224e14d0@nixpkgs.nixlore.dev>
In-Reply-To: <384989@nixpkgs.nixlore.dev>
References: <384989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384989/commits/fdad224e14d07524a8b60042fa819bb63385a2d2
X-GitHub-Login: tmssngr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smartgit/package.nix   | 115 +++++++++++++++++++++++++
 pkgs/by-name/sm/smartgithg/package.nix | 115 -------------------------
 pkgs/top-level/aliases.nix             |   1 +
 3 files changed, 116 insertions(+), 115 deletions(-)
 create mode 100644 pkgs/by-name/sm/smartgit/package.nix
 delete mode 100644 pkgs/by-name/sm/smartgithg/package.nix

diff --git a/pkgs/by-name/sm/smartgit/package.nix b/pkgs/by-name/sm/smartgit/package.nix
new file mode 100644
index 000000000000..94b87f0118c0
--- /dev/null
+++ b/pkgs/by-name/sm/smartgit/package.nix
@@ -0,0 +1,115 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeDesktopItem,
+  openjdk21,
+  gtk3,
+  glib,
+  adwaita-icon-theme,
+  wrapGAppsHook3,
+  libXtst,
+  which,
+}:
+let
+  jre = openjdk21;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "smartgit";
+  version = "24.1.2";
+
+  src = fetchurl {
+    url = "https://www.syntevo.com/downloads/smartgit/smartgit-linux-${
+      builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
+    }.tar.gz";
+    hash = "sha256-bPiPb/k5f9dRpwm4Wj+c2mhFhH9WOz2hzKeDfQLRLHQ=";
+  };
+
+  nativeBuildInputs = [ wrapGAppsHook3 ];
+
+  buildInputs = [
+    jre
+    adwaita-icon-theme
+    gtk3
+  ];
+
+  preFixup = ''
+    gappsWrapperArgs+=( \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          jre
+          which
+        ]
+      } \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          gtk3
+          glib
+          libXtst
+        ]
+      } \
+      --prefix JRE_HOME : ${jre} \
+      --prefix JAVA_HOME : ${jre} \
+      --prefix SMARTGITHG_JAVA_HOME : ${jre} \
+    )
+    # add missing shebang for start script
+    sed -i $out/bin/smartgit \
+      -e '1i#!/bin/bash'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    sed -i '/ --login/d' bin/smartgit.sh
+    mkdir -pv $out/{bin,share/applications,share/icons/hicolor/scalable/apps/}
+    cp -av ./{dictionaries,lib} $out/
+    cp -av bin/smartgit.sh $out/bin/smartgit
+    ln -sfv $out/bin/smartgit $out/bin/smartgithg
+
+    cp -av $desktopItem/share/applications/* $out/share/applications/
+    for icon_size in 32 48 64 128 256; do
+        path=$icon_size'x'$icon_size
+        icon=bin/smartgit-$icon_size.png
+        mkdir -p $out/share/icons/hicolor/$path/apps
+        cp $icon $out/share/icons/hicolor/$path/apps/smartgit.png
+    done
+
+    cp -av bin/smartgit.svg $out/share/icons/hicolor/scalable/apps/
+
+    runHook postInstall
+  '';
+
+  desktopItem = makeDesktopItem {
+    name = "smartgit";
+    exec = "smartgit";
+    comment = finalAttrs.meta.description;
+    icon = "smartgit";
+    desktopName = "SmartGit";
+    categories = [
+      "Application"
+      "Development"
+      "RevisionControl"
+    ];
+    mimeTypes = [
+      "x-scheme-handler/git"
+      "x-scheme-handler/smartgit"
+      "x-scheme-handler/sourcetree"
+    ];
+    startupNotify = true;
+    startupWMClass = "smartgit";
+    keywords = [ "git" ];
+  };
+
+  meta = {
+    description = "Git GUI client";
+    longDescription = ''
+      SmartGit is a multi-platform Git GUI client, free to use for active Open Source developers and users from academic institutions.
+      Command line Git is required.
+    '';
+    homepage = "https://www.syntevo.com/smartgit/";
+    changelog = "https://www.syntevo.com/smartgit/changelog.txt";
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ jraygauthier ];
+  };
+})
diff --git a/pkgs/by-name/sm/smartgithg/package.nix b/pkgs/by-name/sm/smartgithg/package.nix
deleted file mode 100644
index bf6372173667..000000000000
--- a/pkgs/by-name/sm/smartgithg/package.nix
+++ /dev/null
@@ -1,115 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  makeDesktopItem,
-  openjdk21,
-  gtk3,
-  glib,
-  adwaita-icon-theme,
-  wrapGAppsHook3,
-  libXtst,
-  which,
-}:
-let
-  jre = openjdk21;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "smartgithg";
-  version = "24.1.2";
-
-  src = fetchurl {
-    url = "https://www.syntevo.com/downloads/smartgit/smartgit-linux-${
-      builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
-    }.tar.gz";
-    hash = "sha256-bPiPb/k5f9dRpwm4Wj+c2mhFhH9WOz2hzKeDfQLRLHQ=";
-  };
-
-  nativeBuildInputs = [ wrapGAppsHook3 ];
-
-  buildInputs = [
-    jre
-    adwaita-icon-theme
-    gtk3
-  ];
-
-  preFixup = ''
-    gappsWrapperArgs+=( \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          jre
-          which
-        ]
-      } \
-      --prefix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath [
-          gtk3
-          glib
-          libXtst
-        ]
-      } \
-      --prefix JRE_HOME : ${jre} \
-      --prefix JAVA_HOME : ${jre} \
-      --prefix SMARTGITHG_JAVA_HOME : ${jre} \
-    )
-    # add missing shebang for start script
-    sed -i $out/bin/smartgit \
-      -e '1i#!/bin/bash'
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    sed -i '/ --login/d' bin/smartgit.sh
-    mkdir -pv $out/{bin,share/applications,share/icons/hicolor/scalable/apps/}
-    cp -av ./{dictionaries,lib} $out/
-    cp -av bin/smartgit.sh $out/bin/smartgit
-    ln -sfv $out/bin/smartgit $out/bin/smartgithg
-
-    cp -av $desktopItem/share/applications/* $out/share/applications/
-    for icon_size in 32 48 64 128 256; do
-        path=$icon_size'x'$icon_size
-        icon=bin/smartgit-$icon_size.png
-        mkdir -p $out/share/icons/hicolor/$path/apps
-        cp $icon $out/share/icons/hicolor/$path/apps/smartgit.png
-    done
-
-    cp -av bin/smartgit.svg $out/share/icons/hicolor/scalable/apps/
-
-    runHook postInstall
-  '';
-
-  desktopItem = makeDesktopItem {
-    name = "smartgit";
-    exec = "smartgit";
-    comment = finalAttrs.meta.description;
-    icon = "smartgit";
-    desktopName = "SmartGit";
-    categories = [
-      "Application"
-      "Development"
-      "RevisionControl"
-    ];
-    mimeTypes = [
-      "x-scheme-handler/git"
-      "x-scheme-handler/smartgit"
-      "x-scheme-handler/sourcetree"
-    ];
-    startupNotify = true;
-    startupWMClass = "smartgit";
-    keywords = [ "git" ];
-  };
-
-  meta = {
-    description = "Git GUI client";
-    longDescription = ''
-      SmartGit is a multi-platform Git GUI client, free to use for active Open Source developers and users from academic institutions.
-      Command line Git is required.
-    '';
-    homepage = "https://www.syntevo.com/smartgit/";
-    changelog = "https://www.syntevo.com/smartgit/changelog.txt";
-    license = lib.licenses.unfree;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ jraygauthier ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2f12b0bbc463..cf5fe454b1f9 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1354,6 +1354,7 @@ mapAliases {
   slimerjs = throw "slimerjs does not work with any version of Firefox newer than 59; upstream ended the project in 2021. <https://slimerjs.org/faq.html#end-of-development>"; # added 2025-01-06
   slurm-llnl = slurm; # renamed July 2017
   sm64ex-coop = throw "'sm64ex-coop' was removed as it was archived upstream. Consider migrating to 'sm64coopdx'"; # added 2024-11-23
+  smartgithg = smartgit; # renamed March 2025
   snapTools = throw "snapTools was removed because makeSnap produced broken snaps and it was the only function in snapTools. See https://github.com/NixOS/nixpkgs/issues/100618 for more details."; # 2024-03-04;
   soldat-unstable = opensoldat; # Added 2022-07-02
   soundOfSorting = sound-of-sorting; # Added 2023-07-07

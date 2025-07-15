From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tela-circle-icon-themes: migrate to by-name
Date: Tue, 15 Jul 2025 14:11:16 +0000
Message-ID: <425443.patch.756117b09fa0@nixpkgs.nixlore.dev>
In-Reply-To: <425443@nixpkgs.nixlore.dev>
References: <425443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425443/commits/756117b09fa08e61c7bf6fe63b9321788c60745d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../te/tela-circle-icon-theme/package.nix     | 94 +++++++++++++++++++
 .../icons/tela-circle-icon-theme/default.nix  | 94 -------------------
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 94 insertions(+), 98 deletions(-)
 create mode 100644 pkgs/by-name/te/tela-circle-icon-theme/package.nix
 delete mode 100644 pkgs/data/icons/tela-circle-icon-theme/default.nix

diff --git a/pkgs/by-name/te/tela-circle-icon-theme/package.nix b/pkgs/by-name/te/tela-circle-icon-theme/package.nix
new file mode 100644
index 000000000000..dd1c27305de6
--- /dev/null
+++ b/pkgs/by-name/te/tela-circle-icon-theme/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  adwaita-icon-theme,
+  libsForQt5,
+  gtk3,
+  hicolor-icon-theme,
+  jdupes,
+  gitUpdater,
+  allColorVariants ? false,
+  circularFolder ? false,
+  colorVariants ? [ ], # default is standard
+}:
+
+let
+  pname = "tela-circle-icon-theme";
+in
+lib.checkListOfEnum "${pname}: color variants"
+  [
+    "standard"
+    "black"
+    "blue"
+    "brown"
+    "green"
+    "grey"
+    "orange"
+    "pink"
+    "purple"
+    "red"
+    "yellow"
+    "manjaro"
+    "ubuntu"
+    "dracula"
+    "nord"
+  ]
+  colorVariants
+
+  stdenvNoCC.mkDerivation
+  rec {
+    inherit pname;
+    version = "2025-02-10";
+
+    src = fetchFromGitHub {
+      owner = "vinceliuice";
+      repo = pname;
+      tag = version;
+      hash = "sha256-5Kqf6QNM+/JGGp2H3Vcl69Vh1iZYPq3HJxhvSH6k+eQ=";
+    };
+
+    nativeBuildInputs = [
+      gtk3
+      jdupes
+    ];
+
+    propagatedBuildInputs = [
+      adwaita-icon-theme
+      libsForQt5.breeze-icons
+      hicolor-icon-theme
+    ];
+
+    dontDropIconThemeCache = true;
+
+    # These fixup steps are slow and unnecessary for this package.
+    # Package may install almost 400 000 small files.
+    dontPatchELF = true;
+    dontRewriteSymlinks = true;
+
+    postPatch = ''
+      patchShebangs install.sh
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      ./install.sh -d $out/share/icons \
+        ${lib.optionalString circularFolder "-c"} \
+        ${if allColorVariants then "-a" else builtins.toString colorVariants}
+
+      jdupes --quiet --link-soft --recurse $out/share
+
+      runHook postInstall
+    '';
+
+    passthru.updateScript = gitUpdater { };
+
+    meta = {
+      description = "Flat and colorful personality icon theme";
+      homepage = "https://github.com/vinceliuice/Tela-circle-icon-theme";
+      license = lib.licenses.gpl3Only;
+      platforms = lib.platforms.linux; # darwin use case-insensitive filesystems that cause hash mismatches
+      maintainers = with lib.maintainers; [ romildo ];
+    };
+  }
diff --git a/pkgs/data/icons/tela-circle-icon-theme/default.nix b/pkgs/data/icons/tela-circle-icon-theme/default.nix
deleted file mode 100644
index e9226c205d0a..000000000000
--- a/pkgs/data/icons/tela-circle-icon-theme/default.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  adwaita-icon-theme,
-  breeze-icons,
-  gtk3,
-  hicolor-icon-theme,
-  jdupes,
-  gitUpdater,
-  allColorVariants ? false,
-  circularFolder ? false,
-  colorVariants ? [ ], # default is standard
-}:
-
-let
-  pname = "tela-circle-icon-theme";
-in
-lib.checkListOfEnum "${pname}: color variants"
-  [
-    "standard"
-    "black"
-    "blue"
-    "brown"
-    "green"
-    "grey"
-    "orange"
-    "pink"
-    "purple"
-    "red"
-    "yellow"
-    "manjaro"
-    "ubuntu"
-    "dracula"
-    "nord"
-  ]
-  colorVariants
-
-  stdenvNoCC.mkDerivation
-  rec {
-    inherit pname;
-    version = "2025-02-10";
-
-    src = fetchFromGitHub {
-      owner = "vinceliuice";
-      repo = pname;
-      rev = version;
-      hash = "sha256-5Kqf6QNM+/JGGp2H3Vcl69Vh1iZYPq3HJxhvSH6k+eQ=";
-    };
-
-    nativeBuildInputs = [
-      gtk3
-      jdupes
-    ];
-
-    propagatedBuildInputs = [
-      adwaita-icon-theme
-      breeze-icons
-      hicolor-icon-theme
-    ];
-
-    dontDropIconThemeCache = true;
-
-    # These fixup steps are slow and unnecessary for this package.
-    # Package may install almost 400 000 small files.
-    dontPatchELF = true;
-    dontRewriteSymlinks = true;
-
-    postPatch = ''
-      patchShebangs install.sh
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      ./install.sh -d $out/share/icons \
-        ${lib.optionalString circularFolder "-c"} \
-        ${if allColorVariants then "-a" else builtins.toString colorVariants}
-
-      jdupes --quiet --link-soft --recurse $out/share
-
-      runHook postInstall
-    '';
-
-    passthru.updateScript = gitUpdater { };
-
-    meta = with lib; {
-      description = "Flat and colorful personality icon theme";
-      homepage = "https://github.com/vinceliuice/Tela-circle-icon-theme";
-      license = licenses.gpl3Only;
-      platforms = platforms.linux; # darwin use case-insensitive filesystems that cause hash mismatches
-      maintainers = with maintainers; [ romildo ];
-    };
-  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1f6cde488533..b3c726d4ab85 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11700,10 +11700,6 @@ with pkgs;
 
   themes = name: callPackage (../data/misc/themes + ("/" + name + ".nix")) { };
 
-  tela-circle-icon-theme = callPackage ../data/icons/tela-circle-icon-theme {
-    inherit (libsForQt5) breeze-icons;
-  };
-
   tex-gyre = callPackages ../data/fonts/tex-gyre { };
 
   tex-gyre-math = callPackages ../data/fonts/tex-gyre-math { };

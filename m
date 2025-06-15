From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] papirus-icon-theme: move to by-name
Date: Sun, 15 Jun 2025 15:38:15 +0000
Message-ID: <417002.patch.d30e4fe6f25f@nixpkgs.nixlore.dev>
In-Reply-To: <417002@nixpkgs.nixlore.dev>
References: <417002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417002/commits/d30e4fe6f25fe8da485d92909ff13fff9c5b235b
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/pa/papirus-icon-theme/package.nix | 66 +++++++++++++++++++
 .../data/icons/papirus-icon-theme/default.nix | 63 ------------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 66 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/by-name/pa/papirus-icon-theme/package.nix
 delete mode 100644 pkgs/data/icons/papirus-icon-theme/default.nix

diff --git a/pkgs/by-name/pa/papirus-icon-theme/package.nix b/pkgs/by-name/pa/papirus-icon-theme/package.nix
new file mode 100644
index 000000000000..dee8528770f7
--- /dev/null
+++ b/pkgs/by-name/pa/papirus-icon-theme/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  gtk3,
+  kdePackages,
+  hicolor-icon-theme,
+  papirus-folders,
+  color ? null,
+  gitUpdater,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "papirus-icon-theme";
+  version = "20250501";
+
+  src = fetchFromGitHub {
+    owner = "PapirusDevelopmentTeam";
+    repo = "papirus-icon-theme";
+    tag = finalAttrs.version;
+    hash = "sha256-KbUjHmNzaj7XKj+MOsPM6zh2JI+HfwuXvItUVAZAClk=";
+  };
+
+  nativeBuildInputs = [
+    gtk3
+    papirus-folders
+  ];
+
+  propagatedBuildInputs = [
+    kdePackages.breeze-icons
+    hicolor-icon-theme
+  ];
+
+  # breeze-icons propagates qtbase
+  dontWrapQtApps = true;
+
+  dontDropIconThemeCache = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/icons
+    mv Papirus* $out/share/icons
+
+    for theme in $out/share/icons/*; do
+      ${lib.optionalString (color != null) "papirus-folders -t $theme -o -C ${color}"}
+      gtk-update-icon-cache --force $theme
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Pixel perfect icon theme for Linux";
+    homepage = "https://github.com/PapirusDevelopmentTeam/papirus-icon-theme";
+    license = lib.licenses.gpl3Only;
+    # darwin gives hash mismatch in source, probably because of file names differing only in case
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      romildo
+      moni
+    ];
+  };
+})
diff --git a/pkgs/data/icons/papirus-icon-theme/default.nix b/pkgs/data/icons/papirus-icon-theme/default.nix
deleted file mode 100644
index 39f657e3d92a..000000000000
--- a/pkgs/data/icons/papirus-icon-theme/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  gtk3,
-  breeze-icons,
-  hicolor-icon-theme,
-  papirus-folders,
-  color ? null,
-  gitUpdater,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "papirus-icon-theme";
-  version = "20250501";
-
-  src = fetchFromGitHub {
-    owner = "PapirusDevelopmentTeam";
-    repo = "papirus-icon-theme";
-    tag = finalAttrs.version;
-    hash = "sha256-KbUjHmNzaj7XKj+MOsPM6zh2JI+HfwuXvItUVAZAClk=";
-  };
-
-  nativeBuildInputs = [
-    gtk3
-    papirus-folders
-  ];
-
-  propagatedBuildInputs = [
-    breeze-icons
-    hicolor-icon-theme
-  ];
-
-  dontDropIconThemeCache = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/icons
-    mv Papirus* $out/share/icons
-
-    for theme in $out/share/icons/*; do
-      ${lib.optionalString (color != null) "papirus-folders -t $theme -o -C ${color}"}
-      gtk-update-icon-cache --force $theme
-    done
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = {
-    description = "Pixel perfect icon theme for Linux";
-    homepage = "https://github.com/PapirusDevelopmentTeam/papirus-icon-theme";
-    license = lib.licenses.gpl3Only;
-    # darwin gives hash mismatch in source, probably because of file names differing only in case
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      romildo
-      moni
-    ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8ad12cffccf3..df6b54dae6ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11745,10 +11745,6 @@ with pkgs;
 
   openmoji-black = callPackage ../data/fonts/openmoji { fontFormats = [ "glyf" ]; };
 
-  papirus-icon-theme = callPackage ../data/icons/papirus-icon-theme {
-    inherit (plasma5Packages) breeze-icons;
-  };
-
   papirus-maia-icon-theme = callPackage ../data/icons/papirus-maia-icon-theme {
     inherit (plasma5Packages) breeze-icons;
   };

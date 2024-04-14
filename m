From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] catppuccin-sddm-corners: pkgs/data/themes -> pkgs/by-name
Date: Sun, 14 Apr 2024 04:14:07 +0000
Message-ID: <303961.patch.640814b56d27@nixpkgs.nixlore.dev>
In-Reply-To: <303961@nixpkgs.nixlore.dev>
References: <303961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303961/commits/640814b56d276fcceea8c7106738aa5f445bd516
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ca/catppuccin-sddm-corners/package.nix    | 54 +++++++++++++++++++
 .../catppuccin-sddm-corners/default.nix       | 54 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 54 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/ca/catppuccin-sddm-corners/package.nix
 delete mode 100644 pkgs/data/themes/catppuccin-sddm-corners/default.nix

diff --git a/pkgs/by-name/ca/catppuccin-sddm-corners/package.nix b/pkgs/by-name/ca/catppuccin-sddm-corners/package.nix
new file mode 100644
index 000000000000..952399f7bf86
--- /dev/null
+++ b/pkgs/by-name/ca/catppuccin-sddm-corners/package.nix
@@ -0,0 +1,54 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, libsForQt5
+, unstableGitUpdater
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "catppuccin-sddm-corners";
+  version = "unstable-2023-05-30";
+
+  src = fetchFromGitHub {
+    owner = "khaneliman";
+    repo = "catppuccin-sddm-corners";
+    rev = "ffaad5c8964b52ccd92a80dfd3a7931c8b68c446";
+    hash = "sha256-CaCMrXlwt7JfSycB8WH3XCWUu+i7bPSfFv3duo7ZlZo=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontWrapQtApps = true;
+
+  propagatedBuildInputs = with libsForQt5.qt5; [
+    qtgraphicaleffects
+    qtquickcontrols2
+    qtsvg
+  ];
+
+  postFixup = ''
+    mkdir -p $out/nix-support
+    echo ${libsForQt5.qt5.qtgraphicaleffects}  >> $out/nix-support/propagated-user-env-packages
+    echo ${libsForQt5.qt5.qtquickcontrols2}  >> $out/nix-support/propagated-user-env-packages
+    echo ${libsForQt5.qt5.qtsvg}  >> $out/nix-support/propagated-user-env-packages
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/share/sddm/themes/"
+    cp -r catppuccin/ "$out/share/sddm/themes/catppuccin-sddm-corners"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Soothing pastel theme for SDDM based on corners theme.";
+    homepage = "https://github.com/khaneliman/sddm-catppuccin-corners";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ khaneliman ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/data/themes/catppuccin-sddm-corners/default.nix b/pkgs/data/themes/catppuccin-sddm-corners/default.nix
deleted file mode 100644
index 952399f7bf86..000000000000
--- a/pkgs/data/themes/catppuccin-sddm-corners/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{ lib
-, stdenvNoCC
-, fetchFromGitHub
-, libsForQt5
-, unstableGitUpdater
-}:
-
-stdenvNoCC.mkDerivation {
-  pname = "catppuccin-sddm-corners";
-  version = "unstable-2023-05-30";
-
-  src = fetchFromGitHub {
-    owner = "khaneliman";
-    repo = "catppuccin-sddm-corners";
-    rev = "ffaad5c8964b52ccd92a80dfd3a7931c8b68c446";
-    hash = "sha256-CaCMrXlwt7JfSycB8WH3XCWUu+i7bPSfFv3duo7ZlZo=";
-  };
-
-  dontConfigure = true;
-  dontBuild = true;
-  dontWrapQtApps = true;
-
-  propagatedBuildInputs = with libsForQt5.qt5; [
-    qtgraphicaleffects
-    qtquickcontrols2
-    qtsvg
-  ];
-
-  postFixup = ''
-    mkdir -p $out/nix-support
-    echo ${libsForQt5.qt5.qtgraphicaleffects}  >> $out/nix-support/propagated-user-env-packages
-    echo ${libsForQt5.qt5.qtquickcontrols2}  >> $out/nix-support/propagated-user-env-packages
-    echo ${libsForQt5.qt5.qtsvg}  >> $out/nix-support/propagated-user-env-packages
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p "$out/share/sddm/themes/"
-    cp -r catppuccin/ "$out/share/sddm/themes/catppuccin-sddm-corners"
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Soothing pastel theme for SDDM based on corners theme.";
-    homepage = "https://github.com/khaneliman/sddm-catppuccin-corners";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ khaneliman ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6174f711db99..896dcc122daf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -440,8 +440,6 @@ with pkgs;
 
   catppuccin-plymouth = callPackage ../data/themes/catppuccin-plymouth { };
 
-  catppuccin-sddm-corners = callPackage ../data/themes/catppuccin-sddm-corners { };
-
   btdu = callPackage ../tools/misc/btdu { };
 
   ccal = callPackage ../tools/misc/ccal { };

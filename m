From: "emaryn" <197520219+emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] protonup-qt: move to by-name
Date: Mon, 07 Apr 2025 21:18:35 +0000
Message-ID: <396920.patch.af52943bd346@nixpkgs.nixlore.dev>
In-Reply-To: <396920@nixpkgs.nixlore.dev>
References: <396920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396920/commits/af52943bd3467b33d0c500a77c86847e87c6fb39
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/protonup-qt/default.nix | 45 -------------------
 pkgs/by-name/pr/protonup-qt/package.nix       | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 45 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/applications/misc/protonup-qt/default.nix
 create mode 100644 pkgs/by-name/pr/protonup-qt/package.nix

diff --git a/pkgs/applications/misc/protonup-qt/default.nix b/pkgs/applications/misc/protonup-qt/default.nix
deleted file mode 100644
index 2034a0f939af..000000000000
--- a/pkgs/applications/misc/protonup-qt/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  appimageTools,
-  fetchurl,
-  makeWrapper,
-}:
-
-appimageTools.wrapAppImage rec {
-  pname = "protonup-qt";
-  version = "2.12.0";
-
-  src = appimageTools.extractType2 {
-    inherit pname version;
-    src = fetchurl {
-      url = "https://github.com/DavidoTek/ProtonUp-Qt/releases/download/v${version}/ProtonUp-Qt-${version}-x86_64.AppImage";
-      hash = "sha256-8MeHSy3XW1oXAD2xrDSIB0ZLJxtk5UBIMpDRTPF9ksU=";
-    };
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  extraInstallCommands = ''
-    install -Dm644 ${src}/net.davidotek.pupgui2.desktop $out/share/applications/protonup-qt.desktop
-    install -Dm644 ${src}/net.davidotek.pupgui2.png $out/share/pixmaps/protonup-qt.png
-    substituteInPlace $out/share/applications/protonup-qt.desktop \
-      --replace-fail "Exec=net.davidotek.pupgui2" "Exec=protonup-qt" \
-      --replace-fail "Icon=net.davidotek.pupgui2" "Icon=protonup-qt"
-    wrapProgram $out/bin/protonup-qt \
-      --unset QT_PLUGIN_PATH \
-      --unset QML2_IMPORT_PATH
-  '';
-
-  extraPkgs = pkgs: with pkgs; [ zstd ];
-
-  meta = {
-    homepage = "https://davidotek.github.io/protonup-qt/";
-    description = "Install and manage Proton-GE and Luxtorpeda for Steam and Wine-GE for Lutris with this graphical user interface";
-    license = lib.licenses.gpl3Plus;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    mainProgram = "protonup-qt";
-    changelog = "https://github.com/DavidoTek/ProtonUp-Qt/releases/tag/v${version}";
-    platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [ michaelBelsanti ];
-  };
-}
diff --git a/pkgs/by-name/pr/protonup-qt/package.nix b/pkgs/by-name/pr/protonup-qt/package.nix
new file mode 100644
index 000000000000..2034a0f939af
--- /dev/null
+++ b/pkgs/by-name/pr/protonup-qt/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+  makeWrapper,
+}:
+
+appimageTools.wrapAppImage rec {
+  pname = "protonup-qt";
+  version = "2.12.0";
+
+  src = appimageTools.extractType2 {
+    inherit pname version;
+    src = fetchurl {
+      url = "https://github.com/DavidoTek/ProtonUp-Qt/releases/download/v${version}/ProtonUp-Qt-${version}-x86_64.AppImage";
+      hash = "sha256-8MeHSy3XW1oXAD2xrDSIB0ZLJxtk5UBIMpDRTPF9ksU=";
+    };
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  extraInstallCommands = ''
+    install -Dm644 ${src}/net.davidotek.pupgui2.desktop $out/share/applications/protonup-qt.desktop
+    install -Dm644 ${src}/net.davidotek.pupgui2.png $out/share/pixmaps/protonup-qt.png
+    substituteInPlace $out/share/applications/protonup-qt.desktop \
+      --replace-fail "Exec=net.davidotek.pupgui2" "Exec=protonup-qt" \
+      --replace-fail "Icon=net.davidotek.pupgui2" "Icon=protonup-qt"
+    wrapProgram $out/bin/protonup-qt \
+      --unset QT_PLUGIN_PATH \
+      --unset QML2_IMPORT_PATH
+  '';
+
+  extraPkgs = pkgs: with pkgs; [ zstd ];
+
+  meta = {
+    homepage = "https://davidotek.github.io/protonup-qt/";
+    description = "Install and manage Proton-GE and Luxtorpeda for Steam and Wine-GE for Lutris with this graphical user interface";
+    license = lib.licenses.gpl3Plus;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "protonup-qt";
+    changelog = "https://github.com/DavidoTek/ProtonUp-Qt/releases/tag/v${version}";
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ michaelBelsanti ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3bb21e64bf6d..b814a369a58a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14766,8 +14766,6 @@ with pkgs;
 
   pixinsight = qt6Packages.callPackage ../applications/graphics/pixinsight { };
 
-  protonup-qt = python3Packages.callPackage ../applications/misc/protonup-qt { };
-
   inherit (callPackage ../applications/virtualization/singularity/packages.nix { })
     apptainer
     singularity

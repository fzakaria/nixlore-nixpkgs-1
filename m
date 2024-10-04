From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] p3x-onenote: move to by-name
Date: Fri, 04 Oct 2024 18:28:25 +0000
Message-ID: <346490.patch.7be3d140aabc@nixpkgs.nixlore.dev>
In-Reply-To: <346490@nixpkgs.nixlore.dev>
References: <346490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346490/commits/7be3d140aabc12a01e7c99ac45f82c83c23d0b2e
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/p3x-onenote/default.nix            | 65 -------------------
 pkgs/by-name/p3/p3x-onenote/package.nix       | 65 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 65 insertions(+), 67 deletions(-)
 delete mode 100644 pkgs/applications/office/p3x-onenote/default.nix
 create mode 100644 pkgs/by-name/p3/p3x-onenote/package.nix

diff --git a/pkgs/applications/office/p3x-onenote/default.nix b/pkgs/applications/office/p3x-onenote/default.nix
deleted file mode 100644
index 1992021964e9..000000000000
--- a/pkgs/applications/office/p3x-onenote/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  stdenv,
-  appimageTools,
-  desktop-file-utils,
-  fetchurl,
-}:
-
-let
-  pname = "p3x-onenote";
-  version = "2023.4.117";
-
-  plat =
-    {
-      aarch64-linux = "-arm64";
-      armv7l-linux = "-armv7l";
-      x86_64-linux = "";
-    }
-    .${stdenv.hostPlatform.system};
-
-  sha256 =
-    {
-      aarch64-linux = "sha256-HFuxmMo0m4UOxEQVd32LGvbFsOS8jwCCCS6K/YJIIBE=";
-      armv7l-linux = "sha256-JMgYvqkaRw5sfjbKybAkk28KT12+c19dMir2DUN7Ub0=";
-      x86_64-linux = "sha256-hr/mPOrliP8Dej3DVE2+wYkb1J789WCkkY3xe9EcM44=";
-    }
-    .${stdenv.hostPlatform.system};
-
-  src = fetchurl {
-    url = "https://github.com/patrikx3/onenote/releases/download/v${version}/P3X-OneNote-${version}${plat}.AppImage";
-    inherit sha256;
-  };
-
-  appimageContents = appimageTools.extractType2 {
-    inherit pname version src;
-  };
-in
-appimageTools.wrapType2 rec {
-  inherit pname version src;
-
-  extraInstallCommands = ''
-    mkdir -p $out/share/pixmaps $out/share/licenses/p3x-onenote
-    cp ${appimageContents}/p3x-onenote.png $out/share/pixmaps/
-    cp ${appimageContents}/p3x-onenote.desktop $out
-    cp ${appimageContents}/LICENSE.electron.txt $out/share/licenses/p3x-onenote/LICENSE
-
-    ${desktop-file-utils}/bin/desktop-file-install --dir $out/share/applications \
-      --set-key Exec --set-value $out/bin/p3x-onenote \
-      --set-key Comment --set-value "P3X OneNote Linux" \
-      --delete-original $out/p3x-onenote.desktop
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/patrikx3/onenote";
-    description = "Linux Electron Onenote - A Linux compatible version of OneNote";
-    license = licenses.mit;
-    maintainers = with maintainers; [ tiagolobocastro ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "armv7l-linux"
-    ];
-    mainProgram = "p3x-onenote";
-  };
-}
diff --git a/pkgs/by-name/p3/p3x-onenote/package.nix b/pkgs/by-name/p3/p3x-onenote/package.nix
new file mode 100644
index 000000000000..1992021964e9
--- /dev/null
+++ b/pkgs/by-name/p3/p3x-onenote/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  appimageTools,
+  desktop-file-utils,
+  fetchurl,
+}:
+
+let
+  pname = "p3x-onenote";
+  version = "2023.4.117";
+
+  plat =
+    {
+      aarch64-linux = "-arm64";
+      armv7l-linux = "-armv7l";
+      x86_64-linux = "";
+    }
+    .${stdenv.hostPlatform.system};
+
+  sha256 =
+    {
+      aarch64-linux = "sha256-HFuxmMo0m4UOxEQVd32LGvbFsOS8jwCCCS6K/YJIIBE=";
+      armv7l-linux = "sha256-JMgYvqkaRw5sfjbKybAkk28KT12+c19dMir2DUN7Ub0=";
+      x86_64-linux = "sha256-hr/mPOrliP8Dej3DVE2+wYkb1J789WCkkY3xe9EcM44=";
+    }
+    .${stdenv.hostPlatform.system};
+
+  src = fetchurl {
+    url = "https://github.com/patrikx3/onenote/releases/download/v${version}/P3X-OneNote-${version}${plat}.AppImage";
+    inherit sha256;
+  };
+
+  appimageContents = appimageTools.extractType2 {
+    inherit pname version src;
+  };
+in
+appimageTools.wrapType2 rec {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    mkdir -p $out/share/pixmaps $out/share/licenses/p3x-onenote
+    cp ${appimageContents}/p3x-onenote.png $out/share/pixmaps/
+    cp ${appimageContents}/p3x-onenote.desktop $out
+    cp ${appimageContents}/LICENSE.electron.txt $out/share/licenses/p3x-onenote/LICENSE
+
+    ${desktop-file-utils}/bin/desktop-file-install --dir $out/share/applications \
+      --set-key Exec --set-value $out/bin/p3x-onenote \
+      --set-key Comment --set-value "P3X OneNote Linux" \
+      --delete-original $out/p3x-onenote.desktop
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/patrikx3/onenote";
+    description = "Linux Electron Onenote - A Linux compatible version of OneNote";
+    license = licenses.mit;
+    maintainers = with maintainers; [ tiagolobocastro ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "armv7l-linux"
+    ];
+    mainProgram = "p3x-onenote";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7bd456cadc28..e941958753cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10978,8 +10978,6 @@ with pkgs;
 
   payload-dumper-go = callPackage ../tools/archivers/payload-dumper-go { };
 
-  p3x-onenote = callPackage ../applications/office/p3x-onenote { };
-
   p4c = callPackage ../development/compilers/p4c {
     protobuf = protobuf_21;
   };

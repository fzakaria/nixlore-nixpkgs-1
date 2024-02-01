From: "yakrobat" <yakrobat@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] Abandon buildFHSEnv idea for xppen
Date: Thu, 01 Feb 2024 22:51:59 +0000
Message-ID: <285660.patch.a2a8e199d5d9@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660/commits/a2a8e199d5d90aa5a45bbb60cb4dcfe9ae510477
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/xppen.nix            |  4 +-
 pkgs/by-name/xp/xppen-unwrapped/package.nix | 64 -------------------
 pkgs/by-name/xp/xppen/package.nix           | 71 +++++++++++++++------
 3 files changed, 55 insertions(+), 84 deletions(-)
 delete mode 100644 pkgs/by-name/xp/xppen-unwrapped/package.nix

diff --git a/nixos/modules/programs/xppen.nix b/nixos/modules/programs/xppen.nix
index ecb4ecab1835..4b445d4f64f0 100644
--- a/nixos/modules/programs/xppen.nix
+++ b/nixos/modules/programs/xppen.nix
@@ -20,10 +20,10 @@ in
     system.activationScripts.xppen.text = with pkgs; ''
       install -m 755 -d "/var/lib/pentablet/conf/xppen"
 
-      readarray -d "" files < <(find ${xppen-unwrapped}/usr/lib/pentablet/conf -type f -print0)
+      readarray -d "" files < <(find ${xppen}/usr/lib/pentablet/conf -type f -print0)
 
       for file in "''${files[@]}"; do
-        file_new="/var''${file#${xppen-unwrapped + "/usr"}}"
+        file_new="/var''${file#${xppen + "/usr"}}"
         if [ ! -f $file_new ]; then
           install -m 666 "''$file" "''$file_new"
         fi
diff --git a/pkgs/by-name/xp/xppen-unwrapped/package.nix b/pkgs/by-name/xp/xppen-unwrapped/package.nix
deleted file mode 100644
index dfbabd4064dd..000000000000
--- a/pkgs/by-name/xp/xppen-unwrapped/package.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{ stdenv
-, lib
-, fetchzip
-, autoPatchelfHook
-
-, libusb1
-, qt5
-, libGL
-}:
-stdenv.mkDerivation {
-  pname = "xppen-unwrapped";
-  version = "3.4.9";
-
-  src = fetchzip {
-    extension = "tar.gz";
-    url = "https://www.xp-pen.com/download/file.html?id=1936&pid=990&ext=gz";
-    hash = "sha256-A/dv6DpelH0NHjlGj32tKv37S+9q3F8cYByiYlMuqLg=";
-  };
-
-  nativeBuildInputs = [ autoPatchelfHook qt5.wrapQtAppsHook ];
-
-  buildInputs = [ qt5.full libusb1 libGL ];
-
-  dontConfigure = true;
-  dontBuild = true;
-  dontCheck = true;
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin $out/share/doc $out/usr/lib/pentablet
-
-    cp -r App/usr/share/. $out/share
-    cp -r App/usr/lib/pentablet/doc/. $out/share/doc
-    cp -r App/lib $out/lib
-
-    cp -r App/usr/lib/pentablet/. $out/bin/
-    cp -r $out/bin/conf $out/usr/lib/pentablet
-
-    rm $out/bin/PenTablet.sh
-    rm -r $out/bin/conf
-    rm -r $out/bin/doc
-    rm -r $out/bin/lib
-    rm -r $out/bin/platforms
-    runHook postInstall
-  '';
-
-  postInstall = ''
-    sed -i 's#/usr/lib/pentablet#/var/lib/pentablet#g' $out/bin/PenTablet
-
-    substituteInPlace $out/share/applications/xppentablet.desktop \
-      --replace "/usr/lib/pentablet/PenTablet.sh" "PenTablet" \
-      --replace "/usr/share/icons/hicolor/256x256/apps/xppentablet.png" "xppentablet"
-  '';
-
-  meta = with lib; {
-    description = "XPPen driver";
-    homepage = "https://www.xp-pen.com/";
-    downloadPage = "https://www.xp-pen.com/download/";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ nasrally ];
-    mainProgram = "PenTablet";
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/xp/xppen/package.nix b/pkgs/by-name/xp/xppen/package.nix
index 6e99e940547d..8fe61ccb44c3 100644
--- a/pkgs/by-name/xp/xppen/package.nix
+++ b/pkgs/by-name/xp/xppen/package.nix
@@ -1,29 +1,64 @@
-{ lib
-, buildFHSEnv
-, xppen-unwrapped
+{ stdenv
+, lib
+, fetchzip
+, autoPatchelfHook
+
 , libusb1
 , qt5
 , libGL
 }:
-buildFHSEnv {
-  name = "xppen";
+stdenv.mkDerivation {
+  pname = "xppen";
+  version = "3.4.9";
+
+  src = fetchzip {
+    extension = "tar.gz";
+    url = "https://www.xp-pen.com/download/file.html?id=1936&pid=990&ext=gz";
+    hash = "sha256-A/dv6DpelH0NHjlGj32tKv37S+9q3F8cYByiYlMuqLg=";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook qt5.wrapQtAppsHook ];
+
+  buildInputs = [ qt5.full libusb1 libGL ];
 
-  runScript = "PenTablet";
+  dontConfigure = true;
+  dontBuild = true;
+  dontCheck = true;
 
-  targetPkgs = pkgs: [
-    xppen-unwrapped
-    libusb1
-    qt5.full
-    libGL
-  ];
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin $out/share/doc $out/usr/lib/pentablet
+
+    cp -r App/usr/share/. $out/share
+    cp -r App/usr/lib/pentablet/doc/. $out/share/doc
+    cp -r App/lib $out/lib
+
+    cp -r App/usr/lib/pentablet/. $out/bin/
+    cp -r $out/bin/conf $out/usr/lib/pentablet
+
+    rm $out/bin/PenTablet.sh
+    rm -r $out/bin/conf
+    rm -r $out/bin/doc
+    rm -r $out/bin/lib
+    rm -r $out/bin/platforms
+    runHook postInstall
+  '';
 
-  extraBwrapArgs = [
-    "--bind /var/lib/pentablet /var/lib/pentablet"
-  ];
+  postInstall = ''
+    sed -i 's#/usr/lib/pentablet#/var/lib/pentablet#g' $out/bin/PenTablet
 
-  extraBuildCommands = ''
-    mkdir -p $out/var/lib/pentablet
+    substituteInPlace $out/share/applications/xppentablet.desktop \
+      --replace "/usr/lib/pentablet/PenTablet.sh" "PenTablet" \
+      --replace "/usr/share/icons/hicolor/256x256/apps/xppentablet.png" "xppentablet"
   '';
 
-  meta = xppen-unwrapped.meta;
+  meta = with lib; {
+    description = "XPPen driver";
+    homepage = "https://www.xp-pen.com/";
+    downloadPage = "https://www.xp-pen.com/download/";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ nasrally ];
+    mainProgram = "PenTablet";
+    platforms = platforms.linux;
+  };
 }

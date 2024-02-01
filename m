From: "yakrobat" <yakrobat@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] Create wrapper for xppen-unwrapped
Date: Thu, 01 Feb 2024 22:51:56 +0000
Message-ID: <285660.patch.e4a9c0f0c8a8@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660/commits/e4a9c0f0c8a810e97d623861e93e7d225d4e8fbd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xppen/package.nix | 60 ++++++++++---------------------
 1 file changed, 18 insertions(+), 42 deletions(-)

diff --git a/pkgs/by-name/xp/xppen/package.nix b/pkgs/by-name/xp/xppen/package.nix
index ead000c9b2cb..74a99b77be39 100644
--- a/pkgs/by-name/xp/xppen/package.nix
+++ b/pkgs/by-name/xp/xppen/package.nix
@@ -1,53 +1,29 @@
-{ stdenv
-, lib
-, fetchzip
+{ lib
+, buildFHSEnv
+, xppen-unwrapped
 , libusb1
-, autoPatchelfHook
 , qt5
 , libGL
 }:
-stdenv.mkDerivation {
-  pname = "xppen";
-  version = "3.4.9";
+buildFHSEnv {
+  name = "xppen";
 
-  src = fetchzip {
-    extension = "tar.gz";
-    url = "https://www.xp-pen.com/download/file.html?id=1936&pid=990&ext=gz";
-    hash = "sha256-A/dv6DpelH0NHjlGj32tKv37S+9q3F8cYByiYlMuqLg=";
-  };
+  runScript = "PenTablet";
 
-  nativeBuildInputs = [ autoPatchelfHook qt5.wrapQtAppsHook ];
+  targetPkgs = pkgs: [
+    xppen-unwrapped
+    libusb1
+    qt5.full
+    libGL
+  ];
 
-  buildInputs = [ qt5.full libusb1 libGL ];
+  extraBwrapArgs = [
+    "--ro-bind ${xppen-unwrapped}/usr/lib/pentablet /var/lib/pentablet"
+  ];
 
-  dontConfigure = true;
-  dontBuild = true;
-  dontCheck = true;
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin $out/share
-    cp -r App/usr/lib/pentablet/. $out/bin
-    rm $out/bin/PenTablet.sh
-    cp -r App/usr/share/. $out/share
-    rm -r $out/bin/lib
-    cp -r App/lib $out/lib
-    runHook postInstall
-  '';
-
-  postInstall = ''
-    substituteInPlace $out/share/applications/xppentablet.desktop \
-      --replace "/usr/lib/pentablet/PenTablet.sh" "PenTablet" \
-      --replace "/usr/share/icons/hicolor/256x256/apps/xppentablet.png" "xppentablet"
+  extraBuildCommands = ''
+    mkdir -p $out/var/lib/pentablet
   '';
 
-  meta = with lib; {
-    description = "XPPen driver";
-    homepage = "https://www.xp-pen.com/";
-    downloadPage = "https://www.xp-pen.com/download/";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ nasrally ];
-    mainProgram = "PenTablet";
-    platforms = platforms.linux;
-  };
+  meta = xppen-unwrapped.meta;
 }

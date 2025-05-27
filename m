From: "Emily Strunz" <estrunz5@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cider-2: support for aarch64-darwin and x86_64-darwin
Date: Tue, 27 May 2025 22:01:41 +0000
Message-ID: <411545.patch.59c12556dfa8@nixpkgs.nixlore.dev>
In-Reply-To: <411545@nixpkgs.nixlore.dev>
References: <411545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411545/commits/59c12556dfa87d16a0da54a4675598a7c2631cfe
X-GitHub-Login: ejstrunz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cider-2/package.nix | 74 +++++++++++++++++++++--------
 1 file changed, 53 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ci/cider-2/package.nix b/pkgs/by-name/ci/cider-2/package.nix
index 98684bf55bda..542c0f0c7102 100644
--- a/pkgs/by-name/ci/cider-2/package.nix
+++ b/pkgs/by-name/ci/cider-2/package.nix
@@ -1,21 +1,34 @@
-{
-  appimageTools,
-  lib,
-  requireFile,
-  makeWrapper,
+{ appimageTools
+, lib
+, stdenv
+, stdenvNoCC
+, requireFile
+, makeWrapper
+, undmg
 }:
-
-appimageTools.wrapType2 rec {
+let
+  arch = if stdenv.hostPlatform.isAarch64 then "arm64" else "x64";
+  platform = if stdenv.hostPlatform.isDarwin then "macos" else "linux";
+  ext = if stdenv.hostPlatform.isDarwin then "dmg" else "AppImage";
+  mkCider = if stdenv.hostPlatform.isDarwin then stdenv.mkDerivation else appimageTools.wrapType2;
+in
+mkCider rec {
   pname = "cider-2";
   version = "3.0.2";
 
   src = requireFile {
-    name = "cider-linux-x64.AppImage";
-    url = "https://cidercollective.itch.io/cider";
-    sha256 = "1rfraf1r1zmp163kn8qg833qxrxmx1m1hycw8q9hc94d0hr62l2x";
+    name = "cider-v${version}-${platform}-${arch}.${ext}";
+    sha256 = {
+      aarch64-darwin = "0mg593wc49hng6r3c24ydws9k7ysg8zp1hiwzrckqx1c516cw0d0";
+      x86_64-darwin = "1d559zwzv1f6xlq1v3f2ss7g3vshks837ianh81cl0w35q1hyy97";
+      x86_64-linux = "1rfraf1r1zmp163kn8qg833qxrxmx1m1hycw8q9hc94d0hr62l2x";
+    }.${stdenv.hostPlatform.system};
+
+    url = "https://taproom.cider.sh/downloads";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  sourceRoot = lib.optionalString stdenv.hostPlatform.isDarwin "Cider.app";
+  nativeBuildInputs = if stdenv.hostPlatform.isDarwin then [ undmg ] else [ makeWrapper ];
 
   extraInstallCommands =
     let
@@ -25,16 +38,35 @@ appimageTools.wrapType2 rec {
         pname = "Cider";
       };
     in
-    ''
+    lib.optionalDrvAttr (!stdenv.hostPlatform.isDarwin) ''
       wrapProgram $out/bin/${pname} \
-         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
-         --add-flags "--no-sandbox --disable-gpu-sandbox" # Cider 2 does not start up properly without these from my preliminary testing
-
-      install -m 444 -D ${contents}/Cider.desktop $out/share/applications/${pname}.desktop
-      substituteInPlace $out/share/applications/${pname}.desktop \
-        --replace-warn 'Exec=Cider' 'Exec=${pname}'
-      install -Dm444 ${contents}/usr/share/icons/hicolor/256x256/cider.png \
-                     $out/share/icons/hicolor/256x256/apps/cider.png
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+        --add-flags "--no-sandbox --disable-gpu-sandbox" # Cider 2 does not start up properly without these from my preliminary testing
+
+        install -Dm444 ${contents}/Cider.desktop $out/share/applications/${pname}.desktop
+        substituteInPlace $out/share/applications/${pname}.desktop \
+          --replace-warn 'Exec=Cider' 'Exec=${pname}'
+        install -Dm444 ${contents}/usr/share/icons/hicolor/256x256/cider.png \
+                      $out/share/icons/hicolor/256x256/apps/cider.png
+    '';
+
+  installPhase =
+    let
+      appPath = "$out/Applications/Cider.app";
+    in
+    lib.optionalDrvAttr stdenv.hostPlatform.isDarwin ''
+      runHook preInstall
+
+      mkdir -p $out/bin ${appPath}
+      cp -r Contents ${appPath}/
+
+      cat > $out/bin/${pname} << EOF
+      #!${stdenvNoCC.shell}
+      open -na ${appPath} --args "\$@"
+      EOF
+      chmod +x $out/bin/${pname}
+
+      runHook postInstall
     '';
 
   meta = {
@@ -47,6 +79,6 @@ appimageTools.wrapType2 rec {
       l0r3v
       ejstrunz
     ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
   };
 }

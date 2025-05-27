From: "Emily Strunz" <estrunz5@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] cider-2: rename package to cider-3
Date: Tue, 27 May 2025 22:01:42 +0000
Message-ID: <411545.patch.9712c7c18fa5@nixpkgs.nixlore.dev>
In-Reply-To: <411545@nixpkgs.nixlore.dev>
References: <411545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411545/commits/9712c7c18fa50a8be8761907891d4c537bf89409
X-GitHub-Login: ejstrunz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cider-2/package.nix | 84 -----------------------------
 pkgs/by-name/ci/cider-3/package.nix | 84 +++++++++++++++++++++++++++++
 2 files changed, 84 insertions(+), 84 deletions(-)
 delete mode 100644 pkgs/by-name/ci/cider-2/package.nix
 create mode 100644 pkgs/by-name/ci/cider-3/package.nix

diff --git a/pkgs/by-name/ci/cider-2/package.nix b/pkgs/by-name/ci/cider-2/package.nix
deleted file mode 100644
index 542c0f0c7102..000000000000
--- a/pkgs/by-name/ci/cider-2/package.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{ appimageTools
-, lib
-, stdenv
-, stdenvNoCC
-, requireFile
-, makeWrapper
-, undmg
-}:
-let
-  arch = if stdenv.hostPlatform.isAarch64 then "arm64" else "x64";
-  platform = if stdenv.hostPlatform.isDarwin then "macos" else "linux";
-  ext = if stdenv.hostPlatform.isDarwin then "dmg" else "AppImage";
-  mkCider = if stdenv.hostPlatform.isDarwin then stdenv.mkDerivation else appimageTools.wrapType2;
-in
-mkCider rec {
-  pname = "cider-2";
-  version = "3.0.2";
-
-  src = requireFile {
-    name = "cider-v${version}-${platform}-${arch}.${ext}";
-    sha256 = {
-      aarch64-darwin = "0mg593wc49hng6r3c24ydws9k7ysg8zp1hiwzrckqx1c516cw0d0";
-      x86_64-darwin = "1d559zwzv1f6xlq1v3f2ss7g3vshks837ianh81cl0w35q1hyy97";
-      x86_64-linux = "1rfraf1r1zmp163kn8qg833qxrxmx1m1hycw8q9hc94d0hr62l2x";
-    }.${stdenv.hostPlatform.system};
-
-    url = "https://taproom.cider.sh/downloads";
-  };
-
-  sourceRoot = lib.optionalString stdenv.hostPlatform.isDarwin "Cider.app";
-  nativeBuildInputs = if stdenv.hostPlatform.isDarwin then [ undmg ] else [ makeWrapper ];
-
-  extraInstallCommands =
-    let
-      contents = appimageTools.extract {
-        inherit version src;
-        # HACK: this looks for a ${pname}.desktop, where `cider-2.desktop` doesn't exist
-        pname = "Cider";
-      };
-    in
-    lib.optionalDrvAttr (!stdenv.hostPlatform.isDarwin) ''
-      wrapProgram $out/bin/${pname} \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
-        --add-flags "--no-sandbox --disable-gpu-sandbox" # Cider 2 does not start up properly without these from my preliminary testing
-
-        install -Dm444 ${contents}/Cider.desktop $out/share/applications/${pname}.desktop
-        substituteInPlace $out/share/applications/${pname}.desktop \
-          --replace-warn 'Exec=Cider' 'Exec=${pname}'
-        install -Dm444 ${contents}/usr/share/icons/hicolor/256x256/cider.png \
-                      $out/share/icons/hicolor/256x256/apps/cider.png
-    '';
-
-  installPhase =
-    let
-      appPath = "$out/Applications/Cider.app";
-    in
-    lib.optionalDrvAttr stdenv.hostPlatform.isDarwin ''
-      runHook preInstall
-
-      mkdir -p $out/bin ${appPath}
-      cp -r Contents ${appPath}/
-
-      cat > $out/bin/${pname} << EOF
-      #!${stdenvNoCC.shell}
-      open -na ${appPath} --args "\$@"
-      EOF
-      chmod +x $out/bin/${pname}
-
-      runHook postInstall
-    '';
-
-  meta = {
-    description = "Powerful music player that allows you listen to your favorite tracks with style";
-    homepage = "https://cider.sh";
-    license = lib.licenses.unfree;
-    mainProgram = "cider-2";
-    maintainers = with lib.maintainers; [
-      itsvic-dev
-      l0r3v
-      ejstrunz
-    ];
-    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
-  };
-}
diff --git a/pkgs/by-name/ci/cider-3/package.nix b/pkgs/by-name/ci/cider-3/package.nix
new file mode 100644
index 000000000000..44765acea04e
--- /dev/null
+++ b/pkgs/by-name/ci/cider-3/package.nix
@@ -0,0 +1,84 @@
+{ appimageTools
+, lib
+, stdenv
+, stdenvNoCC
+, requireFile
+, makeWrapper
+, undmg
+}:
+let
+  arch = if stdenv.hostPlatform.isAarch64 then "arm64" else "x64";
+  platform = if stdenv.hostPlatform.isDarwin then "macos" else "linux";
+  ext = if stdenv.hostPlatform.isDarwin then "dmg" else "AppImage";
+  mkCider = if stdenv.hostPlatform.isDarwin then stdenv.mkDerivation else appimageTools.wrapType2;
+in
+mkCider rec {
+  pname = "cider-3";
+  version = "3.0.2";
+
+  src = requireFile {
+    name = "cider-v${version}-${platform}-${arch}.${ext}";
+    sha256 = {
+      aarch64-darwin = "0mg593wc49hng6r3c24ydws9k7ysg8zp1hiwzrckqx1c516cw0d0";
+      x86_64-darwin = "1d559zwzv1f6xlq1v3f2ss7g3vshks837ianh81cl0w35q1hyy97";
+      x86_64-linux = "1rfraf1r1zmp163kn8qg833qxrxmx1m1hycw8q9hc94d0hr62l2x";
+    }.${stdenv.hostPlatform.system};
+
+    url = "https://taproom.cider.sh/downloads";
+  };
+
+  sourceRoot = lib.optionalString stdenv.hostPlatform.isDarwin "Cider.app";
+  nativeBuildInputs = if stdenv.hostPlatform.isDarwin then [ undmg ] else [ makeWrapper ];
+
+  extraInstallCommands =
+    let
+      contents = appimageTools.extract {
+        inherit version src;
+        # HACK: this looks for a ${pname}.desktop, where `cider-3.desktop` doesn't exist
+        pname = "Cider";
+      };
+    in
+    lib.optionalDrvAttr (!stdenv.hostPlatform.isDarwin) ''
+      wrapProgram $out/bin/${pname} \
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
+    '';
+
+  meta = {
+    description = "Powerful music player that allows you listen to your favorite tracks with style";
+    homepage = "https://cider.sh";
+    license = lib.licenses.unfree;
+    mainProgram = "cider-3";
+    maintainers = with lib.maintainers; [
+      itsvic-dev
+      l0r3v
+      ejstrunz
+    ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
+  };
+}

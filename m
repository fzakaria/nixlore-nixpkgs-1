From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kylin-virtual-keyboard: init at 2.0.4.0
Date: Mon, 23 Oct 2023 05:30:56 +0000
Message-ID: <262860.patch.7ea7be4366cb@nixpkgs.nixlore.dev>
In-Reply-To: <262860@nixpkgs.nixlore.dev>
References: <262860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262860/commits/7ea7be4366cb4355970351bd6d9a2fdb761ceb3e
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ky/kylin-virtual-keyboard/package.nix     | 70 +++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/ky/kylin-virtual-keyboard/package.nix

diff --git a/pkgs/by-name/ky/kylin-virtual-keyboard/package.nix b/pkgs/by-name/ky/kylin-virtual-keyboard/package.nix
new file mode 100644
index 000000000000..18135c62ec05
--- /dev/null
+++ b/pkgs/by-name/ky/kylin-virtual-keyboard/package.nix
@@ -0,0 +1,70 @@
+{ lib
+, stdenv
+, fetchgit
+, pkg-config
+, libsForQt5
+, wrapGAppsHook
+, gsettings-qt
+, glib
+}:
+let
+  inherit (libsForQt5) qmake qttools qtwayland qtquickcontrols2 qtdeclarative qtgraphicaleffects wrapQtAppsHook fcitx5-qt kwindowsystem;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kylin-virtual-keyboard";
+  version = "2.0.4.0-0ok5";
+
+  src = fetchgit {
+    url = "https://gitee.com/openkylin/kylin-virtual-keyboard";
+    rev = "build/${finalAttrs.version}";
+    hash = "sha256-KtXsa6ZC5GlxpjjQQB6OoHgZn7SEhybD5gRDtw5MbSY=";
+  };
+
+  postPatch = ''
+    substituteInPlace kylin-virtual-keyboard.pro \
+     data/org.fcitx.Fcitx5.VirtualKeyboard.service \
+     debian/{kylin-virtual-keyboard.desktop,kylin-virtual-keyboard-xwayland} \
+      --replace /usr $out
+  '';
+
+  nativeBuildInputs = [
+    qmake
+    qttools
+    pkg-config
+    wrapQtAppsHook
+    wrapGAppsHook
+    glib # for gsettings-schemas
+  ];
+
+  dontWrapGApps = true;
+
+  buildInputs = [
+    gsettings-qt
+    kwindowsystem
+    fcitx5-qt
+    qtwayland
+    qtquickcontrols2
+    qtdeclarative
+    qtgraphicaleffects
+  ];
+
+  postInstall = ''
+    install -D data/org.fcitx.Fcitx5.VirtualKeyboard.service -t $out/share/dbus-1/services/
+    install -D debian/kylin-virtual-keyboard.desktop -t $out/etc/xdg/autostart/
+    install -D debian/kylin-virtual-keyboard-xwayland -t $out/bin/
+  '';
+
+  preFixup = ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+    glib-compile-schemas ${glib.makeSchemaPath "$out" "${finalAttrs.pname}-${finalAttrs.version}"}
+  '';
+
+  meta = {
+    description = "Virtual keyboard based on fcitx5 InputMethod Framework";
+    homepage = "https://gitee.com/openkylin/kylin-virtual-keyboard";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ rewine ];
+    platforms = lib.platforms.linux;
+    mainProgram = "kylin-virtual-keyboard";
+  };
+})

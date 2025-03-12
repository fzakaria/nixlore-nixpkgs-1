From: "joyanhui" <joyanhui@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] another-redis-desktop-manager: init at 1.7.1
Date: Wed, 12 Mar 2025 01:09:42 +0000
Message-ID: <389131.patch.3ebb9622ee8d@nixpkgs.nixlore.dev>
In-Reply-To: <389131@nixpkgs.nixlore.dev>
References: <389131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389131/commits/3ebb9622ee8dfe2a48b82a671bca5cb170d3d64c
X-GitHub-Login: joyanhui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../another-redis-desktop-manager/package.nix | 68 +++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/an/another-redis-desktop-manager/package.nix

diff --git a/pkgs/by-name/an/another-redis-desktop-manager/package.nix b/pkgs/by-name/an/another-redis-desktop-manager/package.nix
new file mode 100644
index 000000000000..28c4fe7f9fdb
--- /dev/null
+++ b/pkgs/by-name/an/another-redis-desktop-manager/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  appimageTools,
+  libxshmfence,
+}:
+let
+  pname = "another-redis-desktop-manager";
+  version = "1.7.1";
+  src =
+    fetchurl
+      {
+        x86_64-linux = {
+          url = "https://github.com/qishibo/AnotherRedisDesktopManager/releases/download/v${version}/Another-Redis-Desktop-Manager-linux-${version}-x86_64.AppImage";
+          hash = "sha256-XuS4jsbhUproYUE2tncT43R6ErYB9WTg6d7s16OOxFQ=";
+        };
+        aarch64-linux = {
+          url = "https://github.com/qishibo/AnotherRedisDesktopManager/releases/download/v${version}/Another-Redis-Desktop-Manager-linux-${version}-arm64.AppImage";
+          hash = "sha256-0WXWl0UAQBqJlvt2MNpNHuqmEAlIlvY0FfHXu4LKkcY=";
+        };
+      }
+      .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.system}");
+  meta = {
+    description = "Faster, better and more stable redis desktop manager";
+    longDescription = ''
+      Faster, better, more stable Redis Desktop (GUI) management client, compatible with Windows, Mac, Linux, superior performance, easy to load massive key values.
+      Supports Sentinel, clustering, ssh channels, ssl authentication, stream, subscribe, tree view, command line, and dark mode; A variety of formatting methods, and even the ability to customize formatting scripts,
+    '';
+    homepage = "https://github.com/qishibo/AnotherRedisDesktopManager";
+    changelog = "https://github.com/qishibo/AnotherRedisDesktopManager?tab=readme-ov-file#feature-log";
+    license = lib.licenses.mit;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [
+      joyanhui
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "another-redis-desktop-manager";
+  };
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit
+    pname
+    version
+    src
+    meta
+    ;
+  extraPkgs = pkgs: [
+    libxshmfence
+  ];
+  extraInstallCommands = ''
+    mkdir -p $out/share/applications
+    install -Dm644 ${appimageContents}/usr/share/icons/hicolor/0x0/apps/another-redis-desktop-manager.png $out/share/icons/hicolor/0x0/apps/another-redis-desktop-manager.png
+    cat > $out/share/applications/another-redis-desktop-manager.desktop  << EOF
+    [Desktop Entry]
+    Name=Another Redis Desktop Manager
+    Exec=another-redis-desktop-manager
+    Terminal=false
+    Type=Application
+    Icon=$out/share/icons/hicolor/0x0/apps/another-redis-desktop-manager.png
+    StartupWMClass=Another Redis Desktop Manager
+    X-AppImage-Version=${version}
+    Comment=A faster, better and more stable redis desktop manager.
+    Categories=Utility;
+    EOF
+  '';
+}

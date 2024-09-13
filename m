From: =?utf-8?q?Stanislav_Ochotnick=C3=BD?= <stanislav@ochotnicky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] winbox4: init at 4.0beta6
Date: Fri, 13 Sep 2024 19:39:41 +0000
Message-ID: <341651.patch.b5fd27c9d984@nixpkgs.nixlore.dev>
In-Reply-To: <341651@nixpkgs.nixlore.dev>
References: <341651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341651/commits/b5fd27c9d984222e69adca4ef6b482403bdb7e92
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a new version of Winbox4 which adds nativee Linux support and
does not require Wine anymore
---
 pkgs/by-name/wi/winbox4/package.nix | 87 +++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/wi/winbox4/package.nix

diff --git a/pkgs/by-name/wi/winbox4/package.nix b/pkgs/by-name/wi/winbox4/package.nix
new file mode 100644
index 000000000000..ca70f644c219
--- /dev/null
+++ b/pkgs/by-name/wi/winbox4/package.nix
@@ -0,0 +1,87 @@
+{
+  stdenv,
+  lib,
+  fetchzip,
+  autoPatchelfHook,
+  makeDesktopItem,
+  copyDesktopItems,
+  udev,
+  libglvnd,
+  libGL,
+  zlib,
+  freetype,
+  fontconfig,
+  libxkbcommon,
+  xorg,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "winbox4";
+  version = "4.0beta6";
+
+  src = fetchzip {
+    stripRoot = false;
+    url = "https://download.mikrotik.com/routeros/winbox/${version}/WinBox_Linux.zip";
+    hash = "sha256-kG18xkGRgApYObhmMKRfV33KOfOz9nMqX1GoE+zOT6w=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+  ];
+
+  buildInputs =
+    [
+      udev
+      libglvnd
+      libGL
+      zlib
+      freetype
+      fontconfig
+      libxkbcommon
+    ]
+    ++ (with xorg; [
+      libX11
+      libXcursor
+      libXrandr
+      libxcb
+      xcbutilwm
+      xcbutilimage
+      xcbutilkeysyms
+      xcbutilrenderutil
+    ]);
+
+  postInstall = ''
+    mkdir -p $out/bin
+    cp WinBox $out/bin/winbox4
+
+    dimensions='512x512'
+    mkdir -p $out/share/icons/hicolor/$dimensions/apps
+    cp assets/img/winbox.png $out/share/icons/hicolor/$dimensions/apps/${meta.mainProgram}.png
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = meta.mainProgram;
+      exec = meta.mainProgram;
+      icon = meta.mainProgram;
+      desktopName = "Winbox4";
+      genericName = "Winbox4";
+      comment = meta.description;
+      type = "Application";
+      categories = [ "Utility" ];
+    })
+  ];
+
+  meta = with lib; {
+    mainProgram = "winbox4";
+    description = "Graphical configuration utility for RouterOS-based devices";
+    changelog = "https://download.mikrotik.com/routeros/winbox/${version}/CHANGELOG";
+    homepage = "https://mikrotik.com";
+    downloadPage = "https://mikrotik.com/download";
+    platforms = platforms.linux;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    maintainers = with maintainers; [ sochotnicky ];
+  };
+}

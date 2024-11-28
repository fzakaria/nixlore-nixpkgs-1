From: "redyf" <mateusalvespereira7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] capacities: init at 1.48.7
Date: Thu, 28 Nov 2024 22:59:34 +0000
Message-ID: <360002.patch.fb45fb279970@nixpkgs.nixlore.dev>
In-Reply-To: <360002@nixpkgs.nixlore.dev>
References: <360002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360002/commits/fb45fb2799706ad5d9ac252c9402418781cd3f4c
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR aims to add [capacities](https://capacities.io/) support for
x86_64-linux.
---
 pkgs/by-name/ca/capacities/package.nix | 66 ++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/ca/capacities/package.nix

diff --git a/pkgs/by-name/ca/capacities/package.nix b/pkgs/by-name/ca/capacities/package.nix
new file mode 100644
index 000000000000..9d5244c11a01
--- /dev/null
+++ b/pkgs/by-name/ca/capacities/package.nix
@@ -0,0 +1,66 @@
+{
+  fetchurl,
+  appimageTools,
+  makeWrapper,
+  imagemagick,
+  lib,
+}:
+let
+  pname = "capacities";
+  version = "1.48.7";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "https://web.archive.org/web/20250519011655/https://capacities-desktop-app.fra1.cdn.digitaloceanspaces.com/capacities-${version}.AppImage";
+    hash = "sha256-fa1Wk3w+f467n0JtRz+Zjw9QKDKKnhS23biEtNqO17Y=";
+  };
+
+  appimageContents = appimageTools.extractType2 {
+    inherit
+      pname
+      src
+      version
+      ;
+  };
+in
+appimageTools.wrapType2 {
+  inherit
+    pname
+    src
+    version
+    ;
+
+  extraInstallCommands = ''
+    source "${makeWrapper}/nix-support/setup-hook"
+    wrapProgram $out/bin/capacities \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
+
+    # Check for required desktop file
+    if [ ! -f ${appimageContents}/capacities.desktop ]; then
+      echo "Error: Missing .desktop file in ${appimageContents}"
+      exit 1
+    else
+      # Install and modify the desktop file
+      install -m 444 -D ${appimageContents}/capacities.desktop $out/share/applications/capacities.desktop
+    fi
+
+    # Check for required icon file
+    if [ ! -f ${appimageContents}/capacities.png ]; then
+      echo "Error: Missing icon file in ${appimageContents}"
+      exit 1
+    else
+      # Resize and install the icon
+      ${lib.getExe imagemagick} ${appimageContents}/capacities.png -resize 512x512 capacities_512.png
+      install -m 444 -D capacities_512.png $out/share/icons/hicolor/512x512/apps/capacities.png
+    fi
+  '';
+
+  meta = {
+    description = "Calm place to make sense of the world and create amazing things";
+    homepage = "https://capacities.io/";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    license = lib.licenses.unfree;
+    mainProgram = "capacities";
+  };
+}

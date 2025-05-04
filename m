From: "redyf" <mateusalvespereira7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] scalar: init at 0.1.186-250430dcq2u8o35
Date: Sun, 04 May 2025 23:25:15 +0000
Message-ID: <404242.patch.ddaa76e38222@nixpkgs.nixlore.dev>
In-Reply-To: <404242@nixpkgs.nixlore.dev>
References: <404242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404242/commits/ddaa76e382228b38f28f7f8134adefbc6a178bd6
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scalar/package.nix | 67 ++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/sc/scalar/package.nix

diff --git a/pkgs/by-name/sc/scalar/package.nix b/pkgs/by-name/sc/scalar/package.nix
new file mode 100644
index 000000000000..53fc8f15e610
--- /dev/null
+++ b/pkgs/by-name/sc/scalar/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  makeDesktopItem,
+  copyDesktopItems,
+  electron,
+  dpkg,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "scalar";
+  version = "unstable-2025-05-04";
+
+  src = fetchurl {
+    url = "https://download.scalar.com/linux/deb/x64";
+    hash = "sha256:05qixx9lqvw69wl1vmvfnnd3yv0hzpvsvy8h5g0i7rxcav95p2f1";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  unpackPhase = ''
+    dpkg-deb -x $src .
+  '';
+
+  installPhase = ''
+    mkdir -p $out/lib/${pname} $out/bin
+
+    cp -r opt/Scalar/* $out/lib/${pname}/
+
+    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
+    --add-flags "$out/lib/${pname}/resources/app.asar --no-startup-window"  # Prevent startup window
+
+    # Install all icons in their specific resolutions
+    mkdir -p $out/share/icons/hicolor
+    cp -r usr/share/icons/hicolor/* $out/share/icons/hicolor/
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      exec = pname;
+      icon = pname;
+      desktopName = "Scalar";
+      genericName = "API Platform";
+      categories = [
+        "Development"
+        "Utility"
+      ];
+      comment = "Modern API platform with a beautiful UI";
+    })
+  ];
+
+  meta = {
+    description = "Scalar - An open-source API platform: Modern Rest API Client, Beautiful API References, and 1st-Class OpenAPI/Swagger Support";
+    homepage = "https://scalar.com";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = pname;
+    maintainers = with lib.maintainers; [ redyf ];
+  };
+}

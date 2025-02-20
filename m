From: "Jerry Hou" <jerry8137@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] feat(foxglove-studio): pack foxglove studio deb package
Date: Thu, 20 Feb 2025 15:25:43 +0000
Message-ID: <383673.patch.a623ba004d51@nixpkgs.nixlore.dev>
In-Reply-To: <383673@nixpkgs.nixlore.dev>
References: <383673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383673/commits/a623ba004d5181458a6b62eb98bde6ee98901b77
X-GitHub-Login: jerry8137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foxglove-studio/package.nix | 129 ++++++++++++++++++++
 1 file changed, 129 insertions(+)
 create mode 100644 pkgs/by-name/fo/foxglove-studio/package.nix

diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
new file mode 100644
index 000000000000..e9358551d3b5
--- /dev/null
+++ b/pkgs/by-name/fo/foxglove-studio/package.nix
@@ -0,0 +1,129 @@
+{ stdenv
+, lib
+, fetchurl
+, dpkg
+, glibc
+, gcc-unwrapped
+, autoPatchelfHook
+, makeDesktopItem
+, copyDesktopItems
+, x11basic
+, gtk3
+, pango
+, cairo
+, libX11
+, libXcomposite
+, libXdamage
+, libXext
+, libXfixes
+, libXrandr
+, expat
+, libxcb
+, libxkbcommon
+, udev
+, alsa-lib
+, at-spi2-atk
+, at-spi2-core
+, dbus
+, atk
+, cups
+, libdrm
+, nspr
+, nss
+, mesa
+}:
+let
+
+  version = "2.22.0";
+
+  src = fetchurl {
+    url = "https://get.foxglove.dev/desktop/latest/foxglove-studio-2.22.0-linux-amd64.deb";
+    hash = "sha256-5atLi9oXHoo0q1b/NHMC4bciFTQPWvD2xJkYEW8374w=";
+  };
+
+in
+stdenv.mkDerivation {
+  name = "foxglove-${version}";
+
+  system = "x86_64-linux";
+
+  inherit src;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    copyDesktopItems
+  ];
+
+  # Required at running time
+  buildInputs = [
+    glibc
+    gcc-unwrapped
+    x11basic
+    gtk3
+    pango
+    cairo
+    libX11
+    libXcomposite
+    libXdamage
+    libXext
+    libXfixes
+    libXrandr
+    expat
+    libxcb
+    libxkbcommon
+    udev
+    alsa-lib
+    at-spi2-atk
+    at-spi2-core
+    dbus
+    atk
+    cups
+    libdrm
+    nspr
+    nss
+    mesa
+  ];
+
+  unpackPhase = "dpkg-deb -x $src .";
+
+  installPhase = ''
+    runHook preInstall
+
+    # Create necessary directories
+    mkdir -p $out/{bin,opt,share}
+
+    # Copy main application files - handle space in directory name
+    cp -r "opt/Foxglove Studio" "$out/opt/"
+
+    # Copy desktop integration files
+    cp -r usr/share/applications $out/share/
+    cp -r usr/share/icons $out/share/
+    cp -r usr/share/mime $out/share/
+    cp -r usr/share/doc $out/share/
+
+    # Create symlink in bin directory
+    ln -s "$out/opt/Foxglove Studio/foxglove-studio" $out/bin/foxglove-studio
+
+    runHook postInstall
+  '';
+
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "foxglove-studio";
+      exec = "foxglove-studio";
+      icon = "foxglove-studio";
+      genericName = "Foxglove Studio";
+      desktopName = "Foxglove Studio";
+    })
+  ];
+
+  meta = with lib; {
+    description = "Foxglove studio";
+    homepage = "https://foxglove.dev/";
+    license = licenses.mpl20;
+    maintainers = with lib.maintainers; [ "Chun-Yu Hou" ];
+    platforms = [ "x86_64-linux" ];
+  };
+}

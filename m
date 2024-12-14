From: "Keith Dietz" <keith.dietz@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Add default.nix for nemodex-usb-flasher
Date: Sat, 14 Dec 2024 06:29:03 +0000
Message-ID: <365124.patch.627c5553be33@nixpkgs.nixlore.dev>
In-Reply-To: <365124@nixpkgs.nixlore.dev>
References: <365124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365124/commits/627c5553be33b3aa050762ef1faca9340de9a8e3
X-GitHub-Login: Echo1429
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/nemodex-usb-flasher/default.nix      | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/applications/misc/nemodex-usb-flasher/default.nix

diff --git a/pkgs/applications/misc/nemodex-usb-flasher/default.nix b/pkgs/applications/misc/nemodex-usb-flasher/default.nix
new file mode 100644
index 000000000000..74737af2df8f
--- /dev/null
+++ b/pkgs/applications/misc/nemodex-usb-flasher/default.nix
@@ -0,0 +1,55 @@
+{ pkgs ? import (builtins.fetchTarball {
+  url = "https://nixos.org/channels/nixos-24.05/nixexprs.tar.xz";
+  sha256 = "06g8b0ga935dnziyzhxznwcx1vb2clc84hcxwrcqb26lgjgwsgbf";
+}) {} }:
+
+pkgs.stdenv.mkDerivation {
+  pname = "nemodex-usb-flasher";
+  version = "1.0";
+
+  src = ./.;
+
+  nativeBuildInputs = [
+    pkgs.python3
+    pkgs.makeWrapper
+  ];
+
+  buildInputs = [
+    pkgs.python3Packages.tkinter
+    pkgs.python3Packages.psutil
+    pkgs.libglvnd
+    pkgs.qt5.qtbase
+    pkgs.qt5.qtx11extras
+    pkgs.xorg.libxcb
+    pkgs.xorg.libX11
+    pkgs.xorg.libXrender
+    pkgs.xorg.libXi
+    pkgs.xorg.libXtst
+  ];
+
+  dontWrapQtApps = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp $src/flasher.py $out/bin/
+    cp $src/nemodex-usb-flasher.sh $out/bin/
+    chmod +x $out/bin/flasher.py
+    chmod +x $out/bin/nemodex-usb-flasher.sh
+    ln -s $out/bin/nemodex-usb-flasher.sh $out/bin/nemodex-usb-flasher
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/nemodex-usb-flasher \
+      --prefix PYTHONPATH : ${pkgs.python3Packages.tkinter}/lib/python3.11/site-packages \
+      --set QT_QPA_PLATFORM_PLUGIN_PATH ${pkgs.qt5.qtbase}/lib/qt-5.15/plugins \
+      --set QT_PLUGIN_PATH ${pkgs.qt5.qtbase}/lib/qt-5.15/plugins \
+      --set QT_QPA_PLATFORM xcb \
+      --set LD_LIBRARY_PATH ${pkgs.qt5.qtbase}/lib:${pkgs.xorg.libxcb}/lib:${pkgs.libglvnd}/lib:$LD_LIBRARY_PATH
+  '';
+
+  meta = with pkgs.lib; {
+    description = "Nemodex USB Flasher";
+    license = licenses.mit;
+    maintainers = with maintainers; [ maintainers.nemodex ];
+  };
+}

From: "Keith Dietz" <keith.dietz@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Add nemodex-usb-flasher package to nixpkgs/pkgs and top-level/all-packages.nix; correct errors in default.nix and required executables
Date: Sat, 14 Dec 2024 06:29:05 +0000
Message-ID: <365124.patch.7021da4afe8a@nixpkgs.nixlore.dev>
In-Reply-To: <365124@nixpkgs.nixlore.dev>
References: <365124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365124/commits/7021da4afe8abdf41969a43b0be6a61ef4f36b1f
X-GitHub-Login: Echo1429
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/nemodex-usb-flasher/default.nix          | 60 +++++++++++++++++++
 .../nemodex-usb-flasher.sh                    | 28 +++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 90 insertions(+)
 create mode 100644 pkgs/nemodex-usb-flasher/default.nix
 create mode 100755 pkgs/nemodex-usb-flasher/nemodex-usb-flasher.sh

diff --git a/pkgs/nemodex-usb-flasher/default.nix b/pkgs/nemodex-usb-flasher/default.nix
new file mode 100644
index 000000000000..2eb1cfb2826d
--- /dev/null
+++ b/pkgs/nemodex-usb-flasher/default.nix
@@ -0,0 +1,60 @@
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
+  shellHook = ''
+    # Run the flasher script when entering the shell
+    $out/bin/nemodex-usb-flasher
+  '';
+
+  meta = with pkgs.lib; {
+    description = "Nemodex USB Flasher";
+    license = licenses.mit;
+    maintainers = with maintainers; [ maintainers.nemodex ];
+  };
+}
diff --git a/pkgs/nemodex-usb-flasher/nemodex-usb-flasher.sh b/pkgs/nemodex-usb-flasher/nemodex-usb-flasher.sh
new file mode 100755
index 000000000000..10827ac6c214
--- /dev/null
+++ b/pkgs/nemodex-usb-flasher/nemodex-usb-flasher.sh
@@ -0,0 +1,28 @@
+#!/run/current-system/sw/bin/bash
+
+# Source the profile to ensure environment variables are correctly set
+source /etc/profile
+
+# Debugging information
+echo "Running in $(pwd)"
+echo "Current shell: $SHELL"
+echo "User: $USER"
+echo "Home directory: $HOME"
+echo "Hostname: $(hostname)"
+echo "Date: $(date)"
+echo "Script directory: $(dirname "$(realpath "$0")")"
+echo "Files in script directory: $(ls -l $(dirname "$(realpath "$0")"))"
+echo "Environment variables:"
+env
+
+# Get the directory of the current script
+SCRIPT_DIR=$(dirname "$(realpath "$0")")
+
+# Check if the Python script exists
+if [ ! -f "$SCRIPT_DIR/flasher.py" ]; then
+  echo "Error: Python script not found at $SCRIPT_DIR/flasher.py"
+  exit 1
+fi
+
+# Ensure `tkinter` and `lsblk` are available in the Nix environment and run the script
+nix-shell --pure -p bash python3 python3Packages.tkinter util-linux --run "bash -c 'which lsblk; python3 $SCRIPT_DIR/flasher.py'"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fce1de226f70..d883d79e061e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10359,6 +10359,8 @@ with pkgs;
     };
 
   ndi = callPackage ../development/libraries/ndi { };
+  
+  nemodex-usb-flasher = callPackage ../pkgs/nemodex-usb-flasher {};
 
   nettle = import ../development/libraries/nettle { inherit callPackage fetchurl; };
 

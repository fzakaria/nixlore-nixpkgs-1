From: "eymeric" <eymericdechelette@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] satochip-utils: init at 0.4.0-beta
Date: Mon, 28 Apr 2025 20:04:13 +0000
Message-ID: <402608.patch.d9b65240445b@nixpkgs.nixlore.dev>
In-Reply-To: <402608@nixpkgs.nixlore.dev>
References: <402608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402608/commits/d9b65240445b96125d9b07e3bf383d30cc47c24f
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/satochip-utils/package.nix | 88 ++++++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/sa/satochip-utils/package.nix

diff --git a/pkgs/by-name/sa/satochip-utils/package.nix b/pkgs/by-name/sa/satochip-utils/package.nix
new file mode 100644
index 000000000000..cc8407702553
--- /dev/null
+++ b/pkgs/by-name/sa/satochip-utils/package.nix
@@ -0,0 +1,88 @@
+{
+  copyDesktopItems,
+  fetchFromGitHub,
+  imagemagick,
+  lib,
+  makeDesktopItem,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "satochip-utils";
+  version = "0.4.0-beta";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Toporin";
+    repo = "Satochip-Utils";
+    tag = "v${version}";
+    hash = "sha256-QOnW06sfSPN7tgsAfJYySpY4/+53x1hmxFJK/9s9Jhc=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = with python3Packages; [
+    tkinter
+    customtkinter
+    pillow
+    mnemonic
+    pysatochip
+    pillow
+    pyscard
+    pyqrcode
+    pycryptotools
+    cbor2
+  ];
+
+  pythonRelaxDeps = [
+    "pillow"
+    "pysatochip"
+    "pyscard"
+    "pycryptotools"
+    "mnemonic"
+    "pyperclip"
+  ];
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    imagemagick
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "satochip-utils";
+      desktopName = "Satochip Utils";
+      comment = "GUI tool to configure your Satochip/Satodime/Seedkeeper card";
+      exec = "satochip-utils";
+      icon = "satochip-utils";
+      categories = [ "Utility" ];
+      terminal = false;
+    })
+  ];
+
+  postInstall = ''
+    mkdir -p $out/lib/satochip-utils
+    cp -r * $out/lib/satochip-utils/
+
+    mkdir -p $out/bin
+    makeWrapper ${python3Packages.python.interpreter} $out/bin/satochip-utils \
+      --set PYTHONPATH "$out/lib/satochip-utils:$PYTHONPATH" \
+      --add-flags "-m satochip_utils"
+
+    for size in 16 32 48 64 128 256; do
+      dir=$out/share/icons/hicolor/''${size}x''${size}/apps
+      mkdir -p $dir
+      convert satochip_utils.png -resize ''${size}x''${size} $dir/satochip-utils.png
+    done
+  '';
+
+  meta = {
+    description = "GUI tool to configure your Satochip/Satodime/Seedkeeper card";
+    homepage = "https://github.com/Toporin/Satochip-Utils";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.eymeric ];
+  };
+}

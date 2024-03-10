From: "FabianRig" <88741530+FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dymoprint: init at 2.4.0
Date: Sun, 10 Mar 2024 22:32:51 +0000
Message-ID: <294845.patch.ebf1b7978aa5@nixpkgs.nixlore.dev>
In-Reply-To: <294845@nixpkgs.nixlore.dev>
References: <294845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294845/commits/ebf1b7978aa566eeb3dbdd321c1c25b57303c565
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dy/dymoprint/package.nix | 59 +++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/dy/dymoprint/package.nix

diff --git a/pkgs/by-name/dy/dymoprint/package.nix b/pkgs/by-name/dy/dymoprint/package.nix
new file mode 100644
index 000000000000..07f4536f968e
--- /dev/null
+++ b/pkgs/by-name/dy/dymoprint/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  qt6,
+  makeDesktopItem,
+  copyDesktopItems,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "dymoprint";
+  version = "2.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "computerlyrik";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-/nNZ/+fxoCC9EF7v7/yY2wNXbPMGZmeKgpnETNCIDvY=";
+    name = "${pname}-${version}";
+  };
+
+  postPatch = ''
+    sed -i 's/hatch-vcs >=0.3.0,<0.4/hatch-vcs >=0.3.0/' pyproject.toml
+  '';
+
+  buildInputs = [ qt6.qtwayland ];
+
+  nativeBuildInputs = [
+    qt6.wrapQtAppsHook
+    python3Packages.hatchling
+    python3Packages.hatch-vcs
+    copyDesktopItems
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    appdirs
+    pillow
+    pyqrcode
+    pyqt6
+    python-barcode
+    pyusb
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "dymoprint GUI";
+      exec = "dymoprint_gui";
+      desktopName = "dymoprint GUI";
+    })
+  ];
+
+  meta = {
+    changelog = "https://github.com/computerlyrik/dymoprint/releases/tag/v${version}";
+    description = "Software to print with LabelManager PnP from Dymo";
+    homepage = "https://github.com/computerlyrik/dymoprint";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fabianrig ];
+  };
+}

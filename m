From: "David Wronek" <david@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] extract-dtb: init at 1.2.3
Date: Wed, 09 Jul 2025 11:37:57 +0000
Message-ID: <423755.patch.69ddebb5c7cc@nixpkgs.nixlore.dev>
In-Reply-To: <423755@nixpkgs.nixlore.dev>
References: <423755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423755/commits/69ddebb5c7cc2aca6bb7acc74ca1dfd64f86beaa
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/extract-dtb/package.nix | 30 +++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ex/extract-dtb/package.nix

diff --git a/pkgs/by-name/ex/extract-dtb/package.nix b/pkgs/by-name/ex/extract-dtb/package.nix
new file mode 100644
index 000000000000..7ad5f6eaf399
--- /dev/null
+++ b/pkgs/by-name/ex/extract-dtb/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchPypi,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "extract-dtb";
+  version = "1.2.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-g8Dadd0YwE5c/z6Bh/hIGtHsbmoGsgvAQjE/Hfl2+ag=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  meta = {
+    description = "Extract device tree blobs (dtb) from kernel images";
+    homepage = "https://github.com/PabloCastellano/extract-dtb";
+    changelog = "https://github.com/PabloCastellano/extract-dtb/releases/tag/${version}";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+    mainProgram = "extract-dtb";
+  };
+}

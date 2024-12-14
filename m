From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/26] inflate64: init at 1.0.0
Date: Sat, 14 Dec 2024 05:03:25 +0000
Message-ID: <365111.patch.9871b10d7808@nixpkgs.nixlore.dev>
In-Reply-To: <365111@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111/commits/9871b10d78080d1de05aff2a0a97f68f0c069ea3
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/inflate64/default.nix      | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/inflate64/default.nix

diff --git a/pkgs/development/python-modules/inflate64/default.nix b/pkgs/development/python-modules/inflate64/default.nix
new file mode 100644
index 000000000000..0012b0719e49
--- /dev/null
+++ b/pkgs/development/python-modules/inflate64/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+
+, setuptools
+, setuptools-scm
+}:
+
+buildPythonPackage rec {
+  pname = "inflate64";
+  version = "1.0.0";
+
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+
+    hash = "sha256-MniCe4A88Aah3yUfPhM3TH0m23eeWjMynMEXibgEvC0=";
+  };
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  pythonImportsCheck = [ "inflate64" ];
+
+  meta = with lib; {
+    homepage = "https://codeberg.org/miurahr/inflate64";
+    description = "Compress and decompress with Enhanced Deflate compression algorithm";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ ByteSudoer ];
+  };
+
+}

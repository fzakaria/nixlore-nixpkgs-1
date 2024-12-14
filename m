From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/26] pybcj: init at 1.0.2
Date: Sat, 14 Dec 2024 05:03:27 +0000
Message-ID: <365111.patch.54163510642a@nixpkgs.nixlore.dev>
In-Reply-To: <365111@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111/commits/54163510642a1812fd0e1cec0b0e6d1100b8738c
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pybcj/default.nix          | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/pybcj/default.nix

diff --git a/pkgs/development/python-modules/pybcj/default.nix b/pkgs/development/python-modules/pybcj/default.nix
new file mode 100644
index 000000000000..c28c02847e81
--- /dev/null
+++ b/pkgs/development/python-modules/pybcj/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, setuptools-scm
+
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "pybcj";
+  version = "1.0.2";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-x/W+9/R3I8U0ION3vGTSVThDvui8rF8K0HarFSR4ABg=";
+  };
+
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+
+  pythonImportsCheck = [ "bcj" "lzma" ];
+
+  meta = with lib; {
+    homepage = "https://codeberg.org/miurahr/pybcj";
+    description = "BCJ(Branch-Call-Jump) filter for python";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ ByteSudoer ];
+  };
+}

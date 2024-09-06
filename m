From: "Philipp Middendorf" <philipp.middendorf@desy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] silx: init at 2.1.1
Date: Fri, 06 Sep 2024 06:39:05 +0000
Message-ID: <340000.patch.5b88237651f4@nixpkgs.nixlore.dev>
In-Reply-To: <340000@nixpkgs.nixlore.dev>
References: <340000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340000/commits/5b88237651f4222ecf0d0c07865b050823c28fa8
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/silx/package.nix | 42 ++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/si/silx/package.nix

diff --git a/pkgs/by-name/si/silx/package.nix b/pkgs/by-name/si/silx/package.nix
new file mode 100644
index 000000000000..3fa944d5ae53
--- /dev/null
+++ b/pkgs/by-name/si/silx/package.nix
@@ -0,0 +1,42 @@
+{
+  python3Packages,
+  fetchPypi,
+  lib,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "silx";
+  version = "2.1.1";
+
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-LfCRWkUrqQb7zxiFTPhy/g9FWhNMXTRbhEgek4tZb5I=";
+  };
+
+  build-system = with python3Packages; [
+    cython
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    h5py
+    numpy
+    matplotlib
+    pyopengl
+    python-dateutil
+    pyside6
+    fabio
+  ];
+
+  meta = {
+    changelog = "https://github.com/silx-kit/silx/blob/main/CHANGELOG.rst";
+    description = "Software to support data assessment, reduction and analysis at synchrotron radiation facilities";
+    homepage = "https://github.com/silx-kit/silx";
+    license = [ lib.licenses.mit ];
+    maintainers = [ lib.maintainers.pmiddend ];
+    mainProgram = "silx";
+  };
+
+}

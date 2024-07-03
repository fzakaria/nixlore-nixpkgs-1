From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pyppmd: init at 1.1.0
Date: Wed, 03 Jul 2024 10:49:23 +0000
Message-ID: <324293.patch.68888a7be317@nixpkgs.nixlore.dev>
In-Reply-To: <324293@nixpkgs.nixlore.dev>
References: <324293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324293/commits/68888a7be317f378fb83aa9094b2bbddd03cb103
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyppmd/default.nix         | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyppmd/default.nix

diff --git a/pkgs/development/python-modules/pyppmd/default.nix b/pkgs/development/python-modules/pyppmd/default.nix
new file mode 100644
index 000000000000..e802173140d5
--- /dev/null
+++ b/pkgs/development/python-modules/pyppmd/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+
+, setuptools
+, setuptools-scm
+}:
+
+buildPythonPackage rec{
+  pname = "pyppmd";
+  version = "1.1.0";
+
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-HTjOLkt+uEtTvIpSOAuU9mumw5MouIALMMK1vzFpOXM=";
+  };
+
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+
+  pythonImportsCheck = [ "pyppmd" ];
+
+  meta = with lib; {
+    homepage = "https://codeberg.org/miurahr/pyppmd";
+    description = "PPMd compression/decompression library";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ ByteSudoer ];
+  };
+
+}

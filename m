From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python313Packages.zlib-wrapper: init at 0.1.3
Date: Sun, 06 Apr 2025 08:43:51 +0000
Message-ID: <396514.patch.f8dfc0ff8a48@nixpkgs.nixlore.dev>
In-Reply-To: <396514@nixpkgs.nixlore.dev>
References: <396514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396514/commits/f8dfc0ff8a4856ab00012d0f179853689750d5a2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrapper around zlib with custom header crc32

https://pypi.org/project/zlib_wrapper/
---
 .../python-modules/zlib-wrapper/default.nix   | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/zlib-wrapper/default.nix

diff --git a/pkgs/development/python-modules/zlib-wrapper/default.nix b/pkgs/development/python-modules/zlib-wrapper/default.nix
new file mode 100644
index 000000000000..187055381846
--- /dev/null
+++ b/pkgs/development/python-modules/zlib-wrapper/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "zlib-wrapper";
+  version = "0.1.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "zlib_wrapper";
+    inherit version;
+    hash = "sha256-Yxqc7fSDdnAPlGLzTbgcEQxiTKJDSJmPgm0eV62JiGQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "zlib_wrapper" ];
+
+  meta = {
+    description = "Wrapper around zlib with custom header crc32";
+    homepage = "https://pypi.org/project/zlib_wrapper/";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}

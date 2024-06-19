From: "yihuang" <yi.codeplayer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add python module kr8s
Date: Wed, 19 Jun 2024 09:27:10 +0000
Message-ID: <320980.patch.ece247c8e4fe@nixpkgs.nixlore.dev>
In-Reply-To: <320980@nixpkgs.nixlore.dev>
References: <320980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320980/commits/ece247c8e4fe1ea3897df39d821ca18bb8856b22
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asyncache/default.nix      | 35 ++++++++++++
 .../python-modules/kr8s/default.nix           | 55 +++++++++++++++++++
 .../python-jsonpath/default.nix               | 33 +++++++++++
 3 files changed, 123 insertions(+)
 create mode 100644 pkgs/development/python-modules/asyncache/default.nix
 create mode 100644 pkgs/development/python-modules/kr8s/default.nix
 create mode 100644 pkgs/development/python-modules/python-jsonpath/default.nix

diff --git a/pkgs/development/python-modules/asyncache/default.nix b/pkgs/development/python-modules/asyncache/default.nix
new file mode 100644
index 000000000000..0c158ae07b23
--- /dev/null
+++ b/pkgs/development/python-modules/asyncache/default.nix
@@ -0,0 +1,35 @@
+{ buildPythonPackage
+, fetchPypi
+, pythonOlder
+, poetry-core
+, lib
+, cachetools
+}:
+
+
+buildPythonPackage rec {
+  pname = "asyncache";
+  version = "0.3.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-mh5gp1Zo55RldIm96mVA7n4yWcSDUXuTRnDbdgC/UDU=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    cachetools
+  ];
+
+  meta = with lib; {
+    description = "Helpers to use cachetools with async code";
+    homepage = "https://pypi.org/project/asyncache/";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/development/python-modules/kr8s/default.nix b/pkgs/development/python-modules/kr8s/default.nix
new file mode 100644
index 000000000000..a54e6d5e4304
--- /dev/null
+++ b/pkgs/development/python-modules/kr8s/default.nix
@@ -0,0 +1,55 @@
+{ buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, lib
+, hatch-vcs
+, hatchling
+, anyio
+, cryptography
+, exceptiongroup
+, httpx-ws
+, httpx
+, python-box
+, python-jsonpath
+, pyyaml
+, asyncache
+}:
+
+buildPythonPackage rec {
+  pname = "kubernetes";
+  version = "0.16.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "kr8s-org";
+    repo = "kr8s";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-jI5qAYhBpY6XFFBlIuGNY6/oBYClCbiSzuJY3METmjg=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
+    anyio
+    cryptography
+    exceptiongroup
+    httpx-ws
+    httpx
+    python-box
+    python-jsonpath
+    pyyaml
+    asyncache
+  ];
+
+  meta = with lib;
+    {
+      description = "A batteries-included Python client library for Kubernetes that feels familiar for folks who already know how to use kubectl";
+      homepage = "https://github.com/kr8s-org/kr8s";
+      license = licenses.bsd3;
+    };
+}
diff --git a/pkgs/development/python-modules/python-jsonpath/default.nix b/pkgs/development/python-modules/python-jsonpath/default.nix
new file mode 100644
index 000000000000..ddf69b8d7a7d
--- /dev/null
+++ b/pkgs/development/python-modules/python-jsonpath/default.nix
@@ -0,0 +1,33 @@
+{ buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, hatchling
+, lib
+}:
+
+
+buildPythonPackage rec {
+  pname = "python-jsonpath";
+  version = "1.1.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "jg-rp";
+    repo = "python-jsonpath";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-DaxBs/Bljmj8L2SIqHfBnuhdaNLLTRdytRn3oWPl30I=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  meta = with lib; {
+    description = "A flexible JSONPath engine for Python with JSON Pointer and JSON Patch";
+    homepage = "https://github.com/jg-rp/python-jsonpath";
+    license = licenses.mit;
+  };
+}
+

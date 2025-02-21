From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pyghmi: init at 1.5.76
Date: Fri, 21 Feb 2025 08:49:05 +0000
Message-ID: <383866.patch.ae18b1cf28b4@nixpkgs.nixlore.dev>
In-Reply-To: <383866@nixpkgs.nixlore.dev>
References: <383866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383866/commits/ae18b1cf28b4d85ab05cb3ec504702927ff160de
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyghmi/default.nix         | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyghmi/default.nix

diff --git a/pkgs/development/python-modules/pyghmi/default.nix b/pkgs/development/python-modules/pyghmi/default.nix
new file mode 100644
index 000000000000..e70e665f56ab
--- /dev/null
+++ b/pkgs/development/python-modules/pyghmi/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  wheel,
+  cryptography,
+  python-dateutil,
+  six,
+  pbr,
+  coverage,
+  oslotest,
+  stestr,
+}:
+
+buildPythonPackage rec {
+  pname = "pyghmi";
+  version = "1.5.76";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-nJEL9x/+fZT/vpAKL5qVLXYVPcMvUXT9WSEvHzOrGZU=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [ wheel ];
+
+  nativeCheckInputs = [
+    coverage
+    oslotest
+    stestr
+  ];
+
+  dependencies = [
+    cryptography
+    python-dateutil
+    six
+    pbr
+  ];
+
+  pythonImportsCheck = [ "pyghmi" ];
+
+  checkPhase = ''
+    runHook preCheck
+    stestr run
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Pure Python (mostly IPMI) server management library";
+    homepage = "https://opendev.org/x/pyghmi/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ codgician ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f1d6ddb041a0..ae3ccafe3112 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12225,6 +12225,8 @@ self: super: with self; {
 
   pygetwindow = callPackage ../development/python-modules/pygetwindow { };
 
+  pyghmi = callPackage ../development/python-modules/pyghmi { };
+
   pygit2 = callPackage ../development/python-modules/pygit2 { };
 
   pygitguardian = callPackage ../development/python-modules/pygitguardian { };

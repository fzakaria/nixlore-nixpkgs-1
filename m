From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cxxheaderparser: init at 1.3.3
Date: Fri, 09 Aug 2024 17:00:33 +0000
Message-ID: <333499.patch.c69834549099@nixpkgs.nixlore.dev>
In-Reply-To: <333499@nixpkgs.nixlore.dev>
References: <333499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333499/commits/c69834549099973e96a54cc7ded844fcdad8209f
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cxxheaderparser/default.nix               | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/cxxheaderparser/default.nix

diff --git a/pkgs/development/python-modules/cxxheaderparser/default.nix b/pkgs/development/python-modules/cxxheaderparser/default.nix
new file mode 100644
index 000000000000..b35cc118359c
--- /dev/null
+++ b/pkgs/development/python-modules/cxxheaderparser/default.nix
@@ -0,0 +1,39 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pcpp,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "cxxheaderparser";
+  version = "1.3.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "robotpy";
+    repo = "cxxheaderparser";
+    rev = version;
+    hash = "sha256-dc+MsSJFeRho6DG21QQZSAq4PmRZl7OlWhIQNisicZo=";
+  };
+
+  postPatch = ''
+    # version.py is generated based on latest git tag
+    echo "__version__ = '${version}'" > cxxheaderparser/version.py
+  '';
+
+  build-system = [ setuptools ];
+
+  checkInputs = [ pcpp ];
+  nativeCheckInputs = [ pytestCheckHook ];
+  pythonImportsCheck = [ "cxxheaderparser" ];
+
+  meta = {
+    description = "Modern pure python C++ header parser";
+    homepage = "https://github.com/robotpy/cxxheaderparser";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2db166c95e91..ca6049a095d3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2733,6 +2733,8 @@ self: super: with self; {
 
   cxxfilt = callPackage ../development/python-modules/cxxfilt { };
 
+  cxxheaderparser = callPackage ../development/python-modules/cxxheaderparser { };
+
   cycler = callPackage ../development/python-modules/cycler { };
 
   cyclonedx-python-lib = callPackage ../development/python-modules/cyclonedx-python-lib { };

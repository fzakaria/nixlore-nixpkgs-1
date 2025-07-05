From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pybbox: init at 0.0.5-alpha
Date: Sat, 05 Jul 2025 01:40:58 +0000
Message-ID: <422578.patch.1bae32136124@nixpkgs.nixlore.dev>
In-Reply-To: <422578@nixpkgs.nixlore.dev>
References: <422578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422578/commits/1bae321361245bb794e727bf6e13b27bbdc7d712
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pybbox/default.nix         | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/pybbox/default.nix

diff --git a/pkgs/development/python-modules/pybbox/default.nix b/pkgs/development/python-modules/pybbox/default.nix
new file mode 100644
index 000000000000..265d8abc7ccc
--- /dev/null
+++ b/pkgs/development/python-modules/pybbox/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  netaddr,
+  requests,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "pybbox";
+  version = "0.0.5-alpha";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "HydrelioxGitHub";
+    repo = "pybbox";
+    rev = version;
+    hash = "sha256-xealTlH/rMlqEnENZXq0/EVDlF8lc/B8qeUmQPM6fUc=";
+  };
+
+  propagatedBuildInputs = [
+    netaddr
+    requests
+  ];
+
+  # Tests are incomplete and contain failing tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "pybbox" ];
+
+  meta = {
+    description = "Python library for the Bouygues BBox Routeur API";
+    homepage = "https://github.com/HydrelioxGitHub/pybbox";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cc0a20cbed23..0b03fcdb76a0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12297,6 +12297,8 @@ self: super: with self; {
 
   pybase64 = callPackage ../development/python-modules/pybase64 { };
 
+  pybbox = callPackage ../development/python-modules/pybbox { };
+
   pybcj = callPackage ../development/python-modules/pybcj { };
 
   pybids = callPackage ../development/python-modules/pybids { };

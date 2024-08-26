From: "hellwolf" <hellwolf@freehell.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.pyunormalize: init at 15.1.0
Date: Mon, 26 Aug 2024 20:01:24 +0000
Message-ID: <337542.patch.472414727c9a@nixpkgs.nixlore.dev>
In-Reply-To: <337542@nixpkgs.nixlore.dev>
References: <337542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337542/commits/472414727c9a40c79e644cb019d3a3cb1450088d
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyunormalize/default.nix   | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyunormalize/default.nix

diff --git a/pkgs/development/python-modules/pyunormalize/default.nix b/pkgs/development/python-modules/pyunormalize/default.nix
new file mode 100644
index 000000000000..311780acd5a4
--- /dev/null
+++ b/pkgs/development/python-modules/pyunormalize/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  pythonPackages,
+  buildPythonPackage,
+  setuptools,
+  fetchPypi,
+}:
+
+buildPythonPackage rec {
+  pname = "pyunormalize";
+  version = "15.1.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-z0qHRRoPHLdpEaqX9DL0V54fVkovDITOSIxzpzkBtsE=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [ pythonPackages.pytestCheckHook ];
+
+  pythonImportsCheck = [ "pyunormalize" ];
+
+  meta = with lib; {
+    description = "Unicode normalization forms (NFC, NFKC, NFD, NFKD)";
+    homepage = "https://github.com/mlodewijck/pyunormalize/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hellwolf ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1014eaf703ac..6b9fe76e975d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10334,6 +10334,8 @@ self: super: with self; {
 
   pyunpack = callPackage ../development/python-modules/pyunpack { };
 
+  pyunormalize = callPackage ../development/python-modules/pyunormalize { };
+
   pyutil = callPackage ../development/python-modules/pyutil { };
 
   pyzbar = callPackage ../development/python-modules/pyzbar { };

From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] pyluach: init at 2.2.0
Date: Thu, 14 Dec 2023 04:30:15 +0000
Message-ID: <274139.patch.3b9f4a7820c0@nixpkgs.nixlore.dev>
In-Reply-To: <274139@nixpkgs.nixlore.dev>
References: <274139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274139/commits/3b9f4a7820c00fd9949c4e5fe71ef814f934cee0
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyluach/default.nix        | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyluach/default.nix

diff --git a/pkgs/development/python-modules/pyluach/default.nix b/pkgs/development/python-modules/pyluach/default.nix
new file mode 100644
index 000000000000..77721990be3a
--- /dev/null
+++ b/pkgs/development/python-modules/pyluach/default.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, buildPythonPackage, pythonOlder, fetchPypi, pytestCheckHook
+, flit-core }:
+
+buildPythonPackage rec {
+  pname = "pyluach";
+  version = "2.2.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-kGOiU4fNdiQnb9BlZQi62giqim8i6Ns1KETNhY5pASs=";
+  };
+
+  nativeBuildInputs = [ flit-core ];
+
+  propagatedBuildInputs = [ ];
+
+  nativeCheckinputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pyluach" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/simlist/pyluach/releases/tag/${version}";
+    description =
+      "A Python package for manipulating Hebrew (Jewish) calendar dates and Hebrew-Gregorian conversion.";
+    homepage = "https://github.com/simlist/pyluach";
+    license = licenses.mit;
+    maintainers = with maintainers; [ techknowlogick ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f1397369fe6a..27a7f2e576ad 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8440,6 +8440,8 @@ self: super: with self; {
 
   ccxt = callPackage ../development/python-modules/ccxt { };
 
+  pyluach = callPackage ../development/python-modules/pyluach { };
+
   nwdiag = callPackage ../development/python-modules/nwdiag { };
 
   oasatelematics = callPackage ../development/python-modules/oasatelematics { };

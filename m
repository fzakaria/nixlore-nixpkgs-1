From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] detecta: init at 0.0.5
Date: Thu, 14 Dec 2023 04:30:19 +0000
Message-ID: <274139.patch.c09169931092@nixpkgs.nixlore.dev>
In-Reply-To: <274139@nixpkgs.nixlore.dev>
References: <274139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274139/commits/c091699310924cfc84cf3fcb818e3961ba96cde5
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/detecta/default.nix        | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/detecta/default.nix

diff --git a/pkgs/development/python-modules/detecta/default.nix b/pkgs/development/python-modules/detecta/default.nix
new file mode 100644
index 000000000000..1eaab4072c16
--- /dev/null
+++ b/pkgs/development/python-modules/detecta/default.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, buildPythonPackage, pythonOlder, fetchPypi, setuptools
+, pytestCheckHook, poetry-core, numpy }:
+
+buildPythonPackage rec {
+  pname = "detecta";
+  version = "0.0.5";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-0up9E9+7yZTWzjhaf43AqF/mdaio5xKmTsVuVMQGA+0=";
+  };
+
+  nativeBuildInputs = [ setuptools poetry-core ];
+
+  propagatedBuildInputs = [ numpy ];
+
+  nativeCheckinputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "detecta" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/demotu/detecta/releases/tag/${version}";
+    description = "A Python module to detect events in data";
+    homepage = "https://github.com/demotu/detecta";
+    license = licenses.mit;
+    maintainers = with maintainers; [ techknowlogick ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 264f5e522e2a..0fe88ed9a9af 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8446,6 +8446,8 @@ self: super: with self; {
 
   intrinio_sdk = callPackage ../development/python-modules/intrinio_sdk { };
 
+  detecta = callPackage ../development/python-modules/detecta { };
+
   pyluach = callPackage ../development/python-modules/pyluach { };
 
   nwdiag = callPackage ../development/python-modules/nwdiag { };

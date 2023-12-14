From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] intrinio-sdk: init at 6.26.3
Date: Thu, 14 Dec 2023 04:30:18 +0000
Message-ID: <274139.patch.ecf0254594b2@nixpkgs.nixlore.dev>
In-Reply-To: <274139@nixpkgs.nixlore.dev>
References: <274139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274139/commits/ecf0254594b2d96cbe0663459a09694ead38c059
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/intrinio_sdk/default.nix   | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/intrinio_sdk/default.nix

diff --git a/pkgs/development/python-modules/intrinio_sdk/default.nix b/pkgs/development/python-modules/intrinio_sdk/default.nix
new file mode 100644
index 000000000000..0dd45eee2305
--- /dev/null
+++ b/pkgs/development/python-modules/intrinio_sdk/default.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, buildPythonPackage, pythonOlder, fetchPypi, setuptools
+, pytestCheckHook, poetry-core, retrying, urllib3, certifi, alpha-vantage }:
+
+buildPythonPackage rec {
+  pname = "intrinio-sdk";
+  version = "6.26.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-HhAQDelKi3wD4JreanP7BQw7siOGV3i6vEPg9KD3r+U=";
+  };
+
+  nativeBuildInputs = [ setuptools poetry-core ];
+
+  propagatedBuildInputs = [ retrying urllib3 certifi alpha-vantage ];
+
+  nativeCheckinputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "intrinio_sdk" ];
+
+  meta = with lib; {
+    changelog =
+      "https://github.com/intrinio/python-sdk/releases/tag/${version}";
+    description = "The Official Intrinio API Python SDK";
+    homepage = "https://github.com/intrinio/python-sdk";
+    license = licenses.mit;
+    maintainers = with maintainers; [ techknowlogick ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 30af5dbe67b0..264f5e522e2a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8444,6 +8444,8 @@ self: super: with self; {
 
   pycoingecko = callPackage ../development/python-modules/pycoingecko { };
 
+  intrinio_sdk = callPackage ../development/python-modules/intrinio_sdk { };
+
   pyluach = callPackage ../development/python-modules/pyluach { };
 
   nwdiag = callPackage ../development/python-modules/nwdiag { };

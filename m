From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python311Packages.unstructured-client: init at 0.22.0
Date: Sun, 31 Mar 2024 13:31:50 +0000
Message-ID: <300476.patch.112e7f4b0ab7@nixpkgs.nixlore.dev>
In-Reply-To: <300476@nixpkgs.nixlore.dev>
References: <300476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300476/commits/112e7f4b0ab7550de30f71b11ed23fdf4e2931ea
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unstructured-client: fix dateutil ref
---
 .../unstructured-client/default.nix           | 69 +++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/unstructured-client/default.nix

diff --git a/pkgs/development/python-modules/unstructured-client/default.nix b/pkgs/development/python-modules/unstructured-client/default.nix
new file mode 100644
index 000000000000..e31f751b49b8
--- /dev/null
+++ b/pkgs/development/python-modules/unstructured-client/default.nix
@@ -0,0 +1,69 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, setuptools
+, wheel
+, certifi
+, charset-normalizer
+, dataclasses-json
+, deepdiff
+, idna
+, jsonpath-python
+, marshmallow
+, mypy-extensions
+, packaging
+, pypdf
+, python-dateutil
+, requests
+, six
+, typing-inspect
+, typing-extensions
+, urllib3
+}:
+
+buildPythonPackage rec {
+  pname = "unstructured-python-client";
+  version = "0.22.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Unstructured-IO";
+    repo = "unstructured-python-client";
+    rev = "v${version}";
+    hash = "sha256-C3kpDD+EA1jJurZpGV0nVFqcwEOz4Daem8p2HKDR9gA=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
+  propagatedBuildInputs = [
+    certifi
+    charset-normalizer
+    dataclasses-json
+    deepdiff
+    idna
+    jsonpath-python
+    marshmallow
+    mypy-extensions
+    packaging
+    pypdf
+    python-dateutil
+    requests
+    six
+    typing-inspect
+    typing-extensions
+    urllib3
+  ];
+
+  pythonImportsCheck = [ "unstructured_client" ];
+
+  meta = with lib; {
+    description = "A Python client for the Unstructured hosted API";
+    homepage = "https://github.com/Unstructured-IO/unstructured-python-client";
+    changelog = "https://github.com/Unstructured-IO/unstructured-python-client/blob/${src.rev}/RELEASES.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ happysalada ];
+  };
+}

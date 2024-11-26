From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pypalazzetti: init at 0.1.14
Date: Tue, 26 Nov 2024 23:03:49 +0000
Message-ID: <359453.patch.be61bb842578@nixpkgs.nixlore.dev>
In-Reply-To: <359453@nixpkgs.nixlore.dev>
References: <359453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359453/commits/be61bb842578981b0b7ea41dab58dc961815c4e9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Library to access and control a Palazzetti stove through a Connection Box

https://github.com/dotvav/py-palazzetti-api
---
 .../python-modules/pypalazzetti/default.nix   | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/pypalazzetti/default.nix

diff --git a/pkgs/development/python-modules/pypalazzetti/default.nix b/pkgs/development/python-modules/pypalazzetti/default.nix
new file mode 100644
index 000000000000..5c92889982e8
--- /dev/null
+++ b/pkgs/development/python-modules/pypalazzetti/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pypalazzetti";
+  version = "0.1.14";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "dotvav";
+    repo = "py-palazzetti-api";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-TDD3/UghNtsSAWV0k1I4MOjTFZB+sBqGgpKwy1p9Gx4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pypalazzetti" ];
+
+  meta = {
+    description = "Library to access and control a Palazzetti stove through a Connection Box";
+    homepage = "https://github.com/dotvav/py-palazzetti-api";
+    changelog = "https://github.com/dotvav/py-palazzetti-api/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62a1df04f4d3..797a548db46c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12095,6 +12095,8 @@ self: super: with self; {
     inherit python;
   });
 
+  pypalazzetti = callPackage ../development/python-modules/pypalazzetti { };
+
   pypandoc = callPackage ../development/python-modules/pypandoc { };
 
   pyparser = callPackage ../development/python-modules/pyparser { };

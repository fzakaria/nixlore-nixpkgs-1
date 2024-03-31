From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python311Packages.python-iso639: init at 2024.2.7
Date: Sun, 31 Mar 2024 13:53:51 +0000
Message-ID: <300481.patch.d8520aa990c1@nixpkgs.nixlore.dev>
In-Reply-To: <300481@nixpkgs.nixlore.dev>
References: <300481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300481/commits/d8520aa990c1841c0efec3cbe9fe8f156aee3bbc
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python-iso639: fixes

python-iso639: fixes
---
 .../python-modules/python-iso639/default.nix  | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-iso639/default.nix

diff --git a/pkgs/development/python-modules/python-iso639/default.nix b/pkgs/development/python-modules/python-iso639/default.nix
new file mode 100644
index 000000000000..1d3408d8c21f
--- /dev/null
+++ b/pkgs/development/python-modules/python-iso639/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, setuptools
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "iso639";
+  version = "2024.2.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jacksonllee";
+    repo = "iso639";
+    rev = "v${version}";
+    hash = "sha256-ANZV/Q+2V5m5/7/1qkw2gRCaimRMlvXhOrewe5wmP1s=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [ "iso639" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "ISO 639 language codes";
+    homepage = "https://github.com/jacksonllee/iso639";
+    changelog = "https://github.com/jacksonllee/iso639/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ happysalada ];
+  };
+}

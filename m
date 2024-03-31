From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python311Packages.python-iso639: init at 2024.2.7
Date: Sun, 31 Mar 2024 13:31:52 +0000
Message-ID: <300476.patch.f2f8d3b65282@nixpkgs.nixlore.dev>
In-Reply-To: <300476@nixpkgs.nixlore.dev>
References: <300476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300476/commits/f2f8d3b65282a7acb8141e545064c2d1dadaa223
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python-iso639: fixes
---
 .../python-modules/python-iso639/default.nix  | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-iso639/default.nix

diff --git a/pkgs/development/python-modules/python-iso639/default.nix b/pkgs/development/python-modules/python-iso639/default.nix
new file mode 100644
index 000000000000..5b4990ff15a3
--- /dev/null
+++ b/pkgs/development/python-modules/python-iso639/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, setuptools
+, wheel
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

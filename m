From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python311Packages.python-iso639: init at 2024.2.7
Date: Sat, 23 Mar 2024 23:21:16 +0000
Message-ID: <298486.patch.963529278d05@nixpkgs.nixlore.dev>
In-Reply-To: <298486@nixpkgs.nixlore.dev>
References: <298486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298486/commits/963529278d0577b2a209cf23ea87be000d26b1c5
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

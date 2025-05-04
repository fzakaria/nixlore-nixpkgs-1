From: "Evan Hatch" <44220750+evanlhatch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] markitdown: add magika dependency
Date: Sun, 04 May 2025 22:53:00 +0000
Message-ID: <404236.patch.01fcdd664c89@nixpkgs.nixlore.dev>
In-Reply-To: <404236@nixpkgs.nixlore.dev>
References: <404236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404236/commits/01fcdd664c89325aa3e89fbe36c7b8f14cf35d9b
X-GitHub-Login: evanlhatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/markitdown/magika.nix | 45 +++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/tools/text/markitdown/magika.nix

diff --git a/pkgs/tools/text/markitdown/magika.nix b/pkgs/tools/text/markitdown/magika.nix
new file mode 100644
index 000000000000..90c73774efe5
--- /dev/null
+++ b/pkgs/tools/text/markitdown/magika.nix
@@ -0,0 +1,45 @@
+{ lib
+, python
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+}:
+buildPythonPackage rec {
+  pname = "magika";
+  version = "0.6.1";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-490ixzk2Ywsc150PQS1tmlPcmbpeNwmxrFP1a8mY5jU=";
+  };
+
+  nativeBuildInputs = with python.pkgs; [
+    hatchling
+  ];
+
+  propagatedBuildInputs = with python.pkgs; [
+    onnxruntime
+    numpy
+    typing-extensions
+    coloredlogs
+    click
+    python-dotenv
+  ];
+
+  nativeCheckInputs = with python.pkgs; [
+    pytest-xdist
+    pytest
+  ];
+
+  pythonImportsCheck = [ "magika" ];
+
+  meta = with lib; {
+    description = "Detect file content types with deep learning";
+    homepage = "https://github.com/google/magika";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ];
+  };
+}
\ No newline at end of file

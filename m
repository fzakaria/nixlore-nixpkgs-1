From: "Jannic" <37243923+jmholzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Create default.nix for ultralytics_thop
Date: Tue, 24 Sep 2024 22:55:21 +0000
Message-ID: <344322.patch.15ac7325ab8a@nixpkgs.nixlore.dev>
In-Reply-To: <344322@nixpkgs.nixlore.dev>
References: <344322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344322/commits/15ac7325ab8aa5e8998a2472e9078589438ef86b
X-GitHub-Login: jmholzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ultralytics_thop/default.nix              | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/ultralytics_thop/default.nix

diff --git a/pkgs/development/python-modules/ultralytics_thop/default.nix b/pkgs/development/python-modules/ultralytics_thop/default.nix
new file mode 100644
index 000000000000..03852d781379
--- /dev/null
+++ b/pkgs/development/python-modules/ultralytics_thop/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, numpy
+, torch
+, pythonOlder
+, setuptools
+, wheel
+}:
+
+buildPythonPackage rec {
+  pname = "ultralytics_thop";
+  version = "2.0.8";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "fd098468a5a50609c28906c557240c0d1603175c5420843de5ebefd7c83376ab";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
+  propagatedBuildInputs = [
+    numpy
+    torch
+  ];
+
+  pythonImportsCheck = [ "thop" ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Profile PyTorch models for FLOPs and parameters.";
+    homepage = "https://github.com/ultralytics/thop";
+    licenses = with licenses; [ agpl3 ];
+    maintainers = with maintainers; [ ];
+    platforms = platforms.all;
+  };
+}

From: "ferres" <justferres@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onnxslim: init at 0.1.51
Date: Sun, 04 May 2025 21:36:18 +0000
Message-ID: <404222.patch.357aa51d79ef@nixpkgs.nixlore.dev>
In-Reply-To: <404222@nixpkgs.nixlore.dev>
References: <404222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404222/commits/357aa51d79efe5907318959e4f32448ebdc3575a
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/onnxslim/default.nix       | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/onnxslim/default.nix

diff --git a/pkgs/development/python-modules/onnxslim/default.nix b/pkgs/development/python-modules/onnxslim/default.nix
new file mode 100644
index 000000000000..b115fc4d1c93
--- /dev/null
+++ b/pkgs/development/python-modules/onnxslim/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  wheel,
+  onnx,
+  packaging,
+  sympy,
+}:
+
+buildPythonPackage rec {
+  pname = "onnxslim";
+  version = "0.1.51";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-RH0UnMRJvs+lT/YblJcSE1TflAosJLB3XwD8XhqSdsw=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    onnx
+    packaging
+    sympy
+  ];
+
+  pythonImportsCheck = [
+    "onnxslim"
+  ];
+
+  meta = {
+    description = "A Toolkit to Help Optimize Onnx Model";
+    homepage = "https://pypi.org/project/onnxslim/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ferrine ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index abbdf0421c2f..b1c32069b4fe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10259,6 +10259,8 @@ self: super: with self; {
 
   onnxruntime-tools = callPackage ../development/python-modules/onnxruntime-tools { };
 
+  onnxslim = callPackage ../development/python-modules/onnxslim { };
+
   onvif-zeep = callPackage ../development/python-modules/onvif-zeep { };
 
   onvif-zeep-async = callPackage ../development/python-modules/onvif-zeep-async { };

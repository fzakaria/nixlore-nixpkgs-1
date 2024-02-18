From: "Christian Bourjau" <christian.bourjau@quantco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Spox: init at 0.10.2
Date: Sun, 18 Feb 2024 23:27:26 +0000
Message-ID: <289864.patch.e49ff5b782c9@nixpkgs.nixlore.dev>
In-Reply-To: <289864@nixpkgs.nixlore.dev>
References: <289864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289864/commits/e49ff5b782c9ba4a9af9bdca29c5e6daa53cce64
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release note of this release:
https://github.com/Quantco/spox/releases/tag/0.10.2

Spox is a pythonic framework for building ONNX graphs.
---
 .../python-modules/spox/default.nix           | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/spox/default.nix

diff --git a/pkgs/development/python-modules/spox/default.nix b/pkgs/development/python-modules/spox/default.nix
new file mode 100644
index 000000000000..9b787fc2d683
--- /dev/null
+++ b/pkgs/development/python-modules/spox/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildPythonPackage
+, python3Packages
+, fetchPypi
+ }:
+
+buildPythonPackage rec {
+  pname = "spox";
+  version = "0.10.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-VfxyIRN8nNNEda7zPPRbYKfC7fXV6K45eYsT6vngmWk=";
+  };
+
+  nativeBuildInputs = with python3Packages; [
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    numpy
+    onnx
+    packaging
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    onnxruntime
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/Quantco/spox/releases/tag/${version}";
+    description = "Pythonic framework for building ONNX graphs";
+    homepage = "https://github.com/Quantco/spox";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ cbourjau ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6a610e36779a..95b53f9de45a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13910,6 +13910,8 @@ self: super: with self; {
 
   spotipy = callPackage ../development/python-modules/spotipy { };
 
+  spox = callPackage ../development/python-modules/spox { };
+
   spsdk = callPackage ../development/python-modules/spsdk { };
 
   spur = callPackage ../development/python-modules/spur { };

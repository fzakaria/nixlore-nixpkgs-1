From: "Simon Hollingshead" <me@simonhollingshead.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ddddocr: init at 1.5.6
Date: Wed, 21 May 2025 02:30:18 +0000
Message-ID: <409264.patch.554f4383d90e@nixpkgs.nixlore.dev>
In-Reply-To: <409264@nixpkgs.nixlore.dev>
References: <409264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409264/commits/554f4383d90e5307410e38d4e6ad808502cc6aea
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ddddocr/default.nix        | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/ddddocr/default.nix

diff --git a/pkgs/development/python-modules/ddddocr/default.nix b/pkgs/development/python-modules/ddddocr/default.nix
new file mode 100644
index 000000000000..d33f8c4dff38
--- /dev/null
+++ b/pkgs/development/python-modules/ddddocr/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  numpy,
+  onnxruntime,
+  pillow,
+  opencv-python-headless,
+}:
+
+buildPythonPackage rec {
+  pname = "ddddocr";
+  version = "1.5.6";
+  pyproject = true;
+
+  # The maintainers do not track versions as tags or releases in GitHub, only
+  # in PyPI - so it's preferable to use fetchPypi.
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-KDmpQL+r4C4yhO8/nSoDcpKqn2QfNVtDqbcL7Onhtz0=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    numpy
+    onnxruntime
+    pillow
+    opencv-python-headless
+  ];
+
+  # https://github.com/microsoft/onnxruntime/issues/10038 - in the restricted
+  # build environment, ARM64 cannot import ddddocr (but it can normally).
+  pythonImportsCheck = lib.optionals (!stdenv.isAarch64) [ "ddddocr" ];
+
+  meta = {
+    description = "OCR library trained against simple CAPTCHAs for Latin and Chinese characters";
+    homepage = "https://github.com/sml2h3/ddddocr";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ simonhollingshead ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 16b2f3110776..cefeaecb8a60 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3307,6 +3307,8 @@ self: super: with self; {
 
   dctorch = callPackage ../development/python-modules/dctorch { };
 
+  ddddocr = callPackage ../development/python-modules/ddddocr { };
+
   ddt = callPackage ../development/python-modules/ddt { };
 
   deal = callPackage ../development/python-modules/deal { };

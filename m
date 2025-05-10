From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/59] python3Packages.swcgeom: init at 0.19.3
Date: Sat, 10 May 2025 08:37:14 +0000
Message-ID: <405825.patch.dab405553079@nixpkgs.nixlore.dev>
In-Reply-To: <405825@nixpkgs.nixlore.dev>
References: <405825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405825/commits/dab4055530793b8753e3990a109138839c5c4b09
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/swcgeom/default.nix        | 90 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 92 insertions(+)
 create mode 100644 pkgs/development/python-modules/swcgeom/default.nix

diff --git a/pkgs/development/python-modules/swcgeom/default.nix b/pkgs/development/python-modules/swcgeom/default.nix
new file mode 100644
index 000000000000..7de34846241a
--- /dev/null
+++ b/pkgs/development/python-modules/swcgeom/default.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cython,
+  numpy,
+  setuptools,
+  wheel,
+  imagecodecs,
+  matplotlib,
+  pandas,
+  pynrrd,
+  scipy,
+  sdflit,
+  seaborn,
+  tifffile,
+  tqdm,
+  typing-extensions,
+  beautifulsoup4,
+  certifi,
+  chardet,
+  lmdb,
+  requests,
+  urllib3,
+  pytest,
+}:
+
+let
+  version = "0.19.3";
+in
+buildPythonPackage {
+  pname = "swcgeom";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "yzx9";
+    repo = "swcgeom";
+    tag = "v${version}";
+    hash = "sha256-mpp8Dw0XcU59fYt7vjswAnXCmrRP3mhbgTDG+J4UwzI=";
+  };
+
+  build-system = [
+    cython
+    numpy
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    imagecodecs
+    matplotlib
+    numpy
+    pandas
+    pynrrd
+    scipy
+    sdflit
+    seaborn
+    tifffile
+    tqdm
+    typing-extensions
+  ];
+
+  optional-dependencies = {
+    all = [
+      beautifulsoup4
+      certifi
+      chardet
+      lmdb
+      requests
+      urllib3
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytest
+  ];
+
+  pythonImportsCheck = [
+    "swcgeom"
+  ];
+
+  meta = {
+    description = "Neuron geometry library for swc format";
+    homepage = "https://github.com/yzx9/swcgeom";
+    changelog = "https://github.com/yzx9/swcgeom/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ yzx9 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f2d7e44aa04f..873534a5a8bc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16765,6 +16765,8 @@ self: super: with self; {
 
   swagger-ui-bundle = callPackage ../development/python-modules/swagger-ui-bundle { };
 
+  swcgeom = callPackage ../development/python-modules/swcgeom { };
+
   swh-auth = callPackage ../development/python-modules/swh-auth { };
 
   swh-core = callPackage ../development/python-modules/swh-core { };

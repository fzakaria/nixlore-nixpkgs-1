From: "Roland Rodriguez" <roland@govcraft.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] autogluon: init at version 1.1.1
Date: Sat, 07 Sep 2024 19:49:52 +0000
Message-ID: <340365.patch.78a71fc6deb8@nixpkgs.nixlore.dev>
In-Reply-To: <340365@nixpkgs.nixlore.dev>
References: <340365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340365/commits/78a71fc6deb813bf6f1d7e85d2eb6ae68c18dd68
X-GitHub-Login: rrrodzilla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autogluon/package.nix | 95 +++++++++++++++++++++++++++
 1 file changed, 95 insertions(+)
 create mode 100644 pkgs/by-name/au/autogluon/package.nix

diff --git a/pkgs/by-name/au/autogluon/package.nix b/pkgs/by-name/au/autogluon/package.nix
new file mode 100644
index 000000000000..96f76ca82b10
--- /dev/null
+++ b/pkgs/by-name/au/autogluon/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  makeWrapper,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "autogluon";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "autogluon";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-vM1XSACXzhIEZPXB+QnvN1nBDqQwzNCsZXhSwsHWXuU=";
+  };
+
+  nativeBuildInputs = with python3Packages; [
+    makeWrapper
+    setuptools
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    numpy
+    pandas
+    scipy
+    scikit-learn
+    tqdm
+    pytz
+    requests
+    boto3
+    pyyaml
+    psutil
+    matplotlib
+    pillow
+    networkx
+  ];
+
+  # Developer note: Tests are disabled because they're not used in the main full_install.sh file
+  # used by autogluon during normal installs which this package aims to replicate.
+  doCheck = false;
+
+  # Create a custom setup.py file before building
+  # Autogluon uses a script file to run the setup.py files in each subdir
+  # so this creates a setup.py file in the root to do the same thing
+  preBuild = ''
+        cat > setup.py << EOF
+    from setuptools import setup, find_namespace_packages
+    setup(
+        name="${pname}",
+        version="${version}",
+        packages=find_namespace_packages(include=['autogluon*']),
+        package_data={"": ["*.txt", "*.md", "*.rst", "*.yml", "*.yaml"]},
+        include_package_data=True,
+        install_requires=[
+            'numpy',
+            'pandas',
+            'scipy',
+            'scikit-learn',
+            'tqdm',
+            'pytz',
+            'requests',
+            'boto3',
+            'pyyaml',
+            'psutil<6,>=5.7.3',
+            'matplotlib',
+            'pillow',
+            'networkx',
+        ],
+    )
+    EOF
+  '';
+
+  postInstall = ''
+    for subpackage in core common features tabular multimodal timeseries eda; do
+      if [ -d "$subpackage" ]; then
+        pushd $subpackage
+        ${python3Packages.python.interpreter} setup.py install --prefix=$out --single-version-externally-managed --root=/
+        popd
+      fi
+    done
+  '';
+
+  # No postFixup needed as this is a Python library package with no executables in $out/bin
+
+  pythonImportsCheck = [ "autogluon" ];
+
+  meta = {
+    description = "AutoML toolkit for deep learning";
+    homepage = "https://github.com/autogluon/autogluon";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ rrrodzilla ];
+  };
+}

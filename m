From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] nanoemoji: move to python-modules
Date: Sat, 10 Aug 2024 15:25:18 +0000
Message-ID: <333709.patch.9c17b9b05f57@nixpkgs.nixlore.dev>
In-Reply-To: <333709@nixpkgs.nixlore.dev>
References: <333709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333709/commits/9c17b9b05f575a9f45d72426c39433a75b830512
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nanoemoji/default.nix      | 101 ++++++++++++++++++
 .../python-modules/nanoemoji/fix-test.patch   |  24 +++++
 .../nanoemoji/test-pythonpath.patch           |  14 +++
 pkgs/tools/misc/nanoemoji/default.nix         |  71 ------------
 pkgs/tools/misc/nanoemoji/fix-test.patch      |  24 -----
 .../misc/nanoemoji/test-pythonpath.patch      |  14 ---
 pkgs/top-level/all-packages.nix               |   2 +-
 pkgs/top-level/python-packages.nix            |   2 +
 8 files changed, 142 insertions(+), 110 deletions(-)
 create mode 100644 pkgs/development/python-modules/nanoemoji/default.nix
 create mode 100644 pkgs/development/python-modules/nanoemoji/fix-test.patch
 create mode 100644 pkgs/development/python-modules/nanoemoji/test-pythonpath.patch
 delete mode 100644 pkgs/tools/misc/nanoemoji/default.nix
 delete mode 100644 pkgs/tools/misc/nanoemoji/fix-test.patch
 delete mode 100644 pkgs/tools/misc/nanoemoji/test-pythonpath.patch

diff --git a/pkgs/development/python-modules/nanoemoji/default.nix b/pkgs/development/python-modules/nanoemoji/default.nix
new file mode 100644
index 000000000000..9d2dfffcaf9f
--- /dev/null
+++ b/pkgs/development/python-modules/nanoemoji/default.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  pytestCheckHook,
+  setuptools,
+  setuptools-scm,
+  resvg,
+  pngquant,
+  absl-py,
+  fonttools,
+  lxml,
+  ninja,
+  picosvg,
+  pillow,
+  regex,
+  toml,
+  tomlkit,
+  ufo2ft,
+  ufolib2,
+  zopfli,
+}:
+
+buildPythonPackage rec {
+  pname = "nanoemoji";
+  version = "0.15.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "googlefonts";
+    repo = "nanoemoji";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-P/lT0PnjTdYzyttICzszu4OL5kj+X8GHZ8doL3tpXQM=";
+  };
+
+  patches = [
+    # this is necessary because the tests clear PATH/PYTHONPATH otherwise
+    ./test-pythonpath.patch
+    # minor difference in the test output, most likely due to different dependency versions
+    ./fix-test.patch
+  ];
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeBuildInputs = [
+    pngquant
+    resvg
+  ];
+
+  # these two packages are just prebuilt wheels containing the respective binaries
+  pythonRemoveDeps = [
+    "pngquant-cli"
+    "resvg-cli"
+  ];
+
+  dependencies = [
+    absl-py
+    fonttools
+    lxml
+    ninja
+    picosvg
+    pillow
+    regex
+    toml
+    tomlkit
+    ufo2ft
+    ufolib2
+    zopfli
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    ninja
+    picosvg
+  ];
+
+  makeWrapperArgs = [
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        pngquant
+        resvg
+      ]
+    }"
+  ];
+
+  preCheck = ''
+    # make sure the built binaries (nanoemoji/maximum_color) can be found by the test
+    export PATH="$out/bin:$PATH"
+  '';
+
+  meta = with lib; {
+    description = "Wee tool to build color fonts";
+    homepage = "https://github.com/googlefonts/nanoemoji";
+    changelog = "https://github.com/googlefonts/nanoemoji/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ _999eagle ];
+  };
+}
diff --git a/pkgs/development/python-modules/nanoemoji/fix-test.patch b/pkgs/development/python-modules/nanoemoji/fix-test.patch
new file mode 100644
index 000000000000..4582df9ea5b8
--- /dev/null
+++ b/pkgs/development/python-modules/nanoemoji/fix-test.patch
@@ -0,0 +1,24 @@
+--- a/tests/proportional_cbdt.ttx
++++ b/tests/proportional_cbdt.ttx
+@@ -13,7 +13,7 @@
+     <mtx name=".notdef" width="0" lsb="5"/>
+     <mtx name=".space" width="0" lsb="0"/>
+     <mtx name="e000" width="110" lsb="0"/>
+-    <mtx name="e001" width="73" lsb="0"/>
++    <mtx name="e001" width="74" lsb="0"/>
+   </hmtx>
+ 
+   <cmap>
+@@ -79,10 +79,10 @@
+       <cbdt_bitmap_format_17 name="e001">
+         <SmallGlyphMetrics>
+           <height value="128"/>
+-          <width value="85"/>
++          <width value="86"/>
+           <BearingX value="0"/>
+           <BearingY value="104"/>
+-          <Advance value="85"/>
++          <Advance value="86"/>
+         </SmallGlyphMetrics>
+         <extfileimagedata value="e001.png"/>
+       </cbdt_bitmap_format_17>
diff --git a/pkgs/development/python-modules/nanoemoji/test-pythonpath.patch b/pkgs/development/python-modules/nanoemoji/test-pythonpath.patch
new file mode 100644
index 000000000000..12733224560c
--- /dev/null
+++ b/pkgs/development/python-modules/nanoemoji/test-pythonpath.patch
@@ -0,0 +1,14 @@
+--- a/tests/test_helper.py
++++ b/tests/test_helper.py
+@@ -269,9 +269,9 @@
+     print("subprocess:", " ".join(cmd))  # very useful on failure
+     env = {
+         # We may need to find nanoemoji and other pip-installed cli tools
+-        "PATH": str(Path(shutil.which("nanoemoji")).parent),
++        "PATH": str(Path(shutil.which("nanoemoji")).parent) + ":" + os.environ["PATH"],
+         # We may need to find test modules
+-        "PYTHONPATH": os.pathsep.join((str(Path(__file__).parent),)),
++        "PYTHONPATH": os.pathsep.join((str(Path(__file__).parent),)) + ":" + os.environ["PYTHONPATH"],
+     }
+     # Needed for windows CI to function; ref https://github.com/appveyor/ci/issues/1995
+     if "SYSTEMROOT" in os.environ:
diff --git a/pkgs/tools/misc/nanoemoji/default.nix b/pkgs/tools/misc/nanoemoji/default.nix
deleted file mode 100644
index 88b1cad12234..000000000000
--- a/pkgs/tools/misc/nanoemoji/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{ lib
-, python3
-, fetchFromGitHub
-, resvg
-, pngquant
-}:
-python3.pkgs.buildPythonApplication rec {
-  pname = "nanoemoji";
-  version = "0.15.1";
-
-  src = fetchFromGitHub {
-    owner = "googlefonts";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-P/lT0PnjTdYzyttICzszu4OL5kj+X8GHZ8doL3tpXQM=";
-  };
-  patches = [
-    # this is necessary because the tests clear PATH/PYTHONPATH otherwise
-    ./test-pythonpath.patch
-    # minor difference in the test output, most likely due to different dependency versions
-    ./fix-test.patch
-  ];
-
-  nativeBuildInputs = with python3.pkgs; [
-    setuptools-scm
-
-    pngquant
-    resvg
-  ];
-
-  # these two packages are just prebuilt wheels containing the respective binaries
-  pythonRemoveDeps = [ "pngquant-cli" "resvg-cli" ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    absl-py
-    fonttools
-    lxml
-    ninja
-    picosvg
-    pillow
-    regex
-    toml
-    tomlkit
-    ufo2ft
-    ufolib2
-    zopfli
-  ];
-
-  nativeCheckInputs = with python3.pkgs; [
-    pytestCheckHook
-
-    ninja
-    picosvg
-  ];
-
-  makeWrapperArgs = [
-    "--prefix PATH : ${lib.makeBinPath [ pngquant resvg ]}"
-  ];
-
-  preCheck = ''
-    # make sure the built binaries (nanoemoji/maximum_color) can be found by the test
-    export PATH="$out/bin:$PATH"
-  '';
-
-  meta = with lib; {
-    description = "Wee tool to build color fonts";
-    homepage = "https://github.com/googlefonts/nanoemoji";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ _999eagle ];
-  };
-}
diff --git a/pkgs/tools/misc/nanoemoji/fix-test.patch b/pkgs/tools/misc/nanoemoji/fix-test.patch
deleted file mode 100644
index 4582df9ea5b8..000000000000
--- a/pkgs/tools/misc/nanoemoji/fix-test.patch
+++ /dev/null
@@ -1,24 +0,0 @@
---- a/tests/proportional_cbdt.ttx
-+++ b/tests/proportional_cbdt.ttx
-@@ -13,7 +13,7 @@
-     <mtx name=".notdef" width="0" lsb="5"/>
-     <mtx name=".space" width="0" lsb="0"/>
-     <mtx name="e000" width="110" lsb="0"/>
--    <mtx name="e001" width="73" lsb="0"/>
-+    <mtx name="e001" width="74" lsb="0"/>
-   </hmtx>
- 
-   <cmap>
-@@ -79,10 +79,10 @@
-       <cbdt_bitmap_format_17 name="e001">
-         <SmallGlyphMetrics>
-           <height value="128"/>
--          <width value="85"/>
-+          <width value="86"/>
-           <BearingX value="0"/>
-           <BearingY value="104"/>
--          <Advance value="85"/>
-+          <Advance value="86"/>
-         </SmallGlyphMetrics>
-         <extfileimagedata value="e001.png"/>
-       </cbdt_bitmap_format_17>
diff --git a/pkgs/tools/misc/nanoemoji/test-pythonpath.patch b/pkgs/tools/misc/nanoemoji/test-pythonpath.patch
deleted file mode 100644
index 12733224560c..000000000000
--- a/pkgs/tools/misc/nanoemoji/test-pythonpath.patch
+++ /dev/null
@@ -1,14 +0,0 @@
---- a/tests/test_helper.py
-+++ b/tests/test_helper.py
-@@ -269,9 +269,9 @@
-     print("subprocess:", " ".join(cmd))  # very useful on failure
-     env = {
-         # We may need to find nanoemoji and other pip-installed cli tools
--        "PATH": str(Path(shutil.which("nanoemoji")).parent),
-+        "PATH": str(Path(shutil.which("nanoemoji")).parent) + ":" + os.environ["PATH"],
-         # We may need to find test modules
--        "PYTHONPATH": os.pathsep.join((str(Path(__file__).parent),)),
-+        "PYTHONPATH": os.pathsep.join((str(Path(__file__).parent),)) + ":" + os.environ["PYTHONPATH"],
-     }
-     # Needed for windows CI to function; ref https://github.com/appveyor/ci/issues/1995
-     if "SYSTEMROOT" in os.environ:
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index de766359e319..590c4ced10bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9676,7 +9676,7 @@ with pkgs;
     pythonPackages = python3Packages;
   };
 
-  nanoemoji = python3Packages.callPackage ../tools/misc/nanoemoji { };
+  nanoemoji = with python3Packages; toPythonApplication nanoemoji;
 
   nagelfar = callPackage ../development/tools/nagelfar { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fd6b7e342a8d..394520d66ac1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8976,6 +8976,8 @@ self: super: with self; {
 
   nanobind = callPackage ../development/python-modules/nanobind { };
 
+  nanoemoji = callPackage ../development/python-modules/nanoemoji { };
+
   nanoid = callPackage ../development/python-modules/nanoid { };
 
   nanoleaf = callPackage ../development/python-modules/nanoleaf { };

From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] bikeshed: migrate to by-name
Date: Fri, 04 Jul 2025 11:52:28 +0000
Message-ID: <422394.patch.b10a16e6f594@nixpkgs.nixlore.dev>
In-Reply-To: <422394@nixpkgs.nixlore.dev>
References: <422394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422394/commits/b10a16e6f59427c3211b814fb1be9d93c897e0c5
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
(cherry picked from commit aeadb01a59bd572e87954bce26b1e178f8ce67d5)
---
 pkgs/applications/misc/bikeshed/default.nix | 112 --------------------
 pkgs/by-name/bi/bikeshed/package.nix        |  79 ++++++++++++++
 pkgs/top-level/all-packages.nix             |   2 -
 3 files changed, 79 insertions(+), 114 deletions(-)
 delete mode 100644 pkgs/applications/misc/bikeshed/default.nix
 create mode 100644 pkgs/by-name/bi/bikeshed/package.nix

diff --git a/pkgs/applications/misc/bikeshed/default.nix b/pkgs/applications/misc/bikeshed/default.nix
deleted file mode 100644
index f73b02f01968..000000000000
--- a/pkgs/applications/misc/bikeshed/default.nix
+++ /dev/null
@@ -1,112 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchPypi,
-  # build inputs
-  about-time,
-  aiofiles,
-  aiohttp,
-  aiosignal,
-  alive-progress,
-  async-timeout,
-  attrs,
-  cddlparser,
-  certifi,
-  charset-normalizer,
-  cssselect,
-  frozenlist,
-  html5lib,
-  idna,
-  isodate,
-  json-home-client,
-  kdl-py,
-  lxml,
-  multidict,
-  pillow,
-  pygments,
-  requests,
-  result,
-  setuptools,
-  six,
-  tenacity,
-  typing-extensions,
-  uri-template,
-  urllib3,
-  webencodings,
-  widlparser,
-  yarl,
-}:
-
-buildPythonApplication rec {
-  pname = "bikeshed";
-  version = "5.2.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-HUPkLEpwLRnrffUMN62WPqsZX2UsGqPfjEa91UMbUMM=";
-  };
-
-  build-system = [ setuptools ];
-
-  pythonRelaxDeps = true;
-
-  dependencies = [
-    about-time
-    aiofiles
-    aiohttp
-    aiosignal
-    alive-progress
-    async-timeout
-    attrs
-    cddlparser
-    certifi
-    charset-normalizer
-    cssselect
-    frozenlist
-    html5lib
-    idna
-    isodate
-    json-home-client
-    kdl-py
-    lxml
-    multidict
-    pillow
-    pygments
-    requests
-    result
-    setuptools
-    six
-    tenacity
-    typing-extensions
-    uri-template
-    urllib3
-    webencodings
-    widlparser
-    yarl
-  ];
-
-  checkPhase = ''
-    $out/bin/bikeshed test
-  '';
-
-  pythonImportsCheck = [ "bikeshed" ];
-
-  meta = with lib; {
-    description = "Preprocessor for anyone writing specifications that converts source files into actual specs";
-    mainProgram = "bikeshed";
-    longDescription = ''
-      Bikeshed is a pre-processor for spec documents, turning a source document
-      (containing only the actual spec content, plus several shorthands for linking
-      to terms and other things) into a final spec document, with appropriate boilerplate,
-      bibliography, indexes, etc all filled in. It's used on specs for CSS
-      and many other W3C working groups, WHATWG, the C++ standards committee, and elsewhere!
-    '';
-    homepage = "https://tabatkins.github.io/bikeshed/";
-    license = licenses.cc0;
-    maintainers = with lib.maintainers; [
-      matthiasbeyer
-      hemera
-    ];
-  };
-}
diff --git a/pkgs/by-name/bi/bikeshed/package.nix b/pkgs/by-name/bi/bikeshed/package.nix
new file mode 100644
index 000000000000..41e9b1ffaaa6
--- /dev/null
+++ b/pkgs/by-name/bi/bikeshed/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  fetchPypi,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "bikeshed";
+  version = "5.2.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-HUPkLEpwLRnrffUMN62WPqsZX2UsGqPfjEa91UMbUMM=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  pythonRelaxDeps = true;
+
+  dependencies = with python3Packages; [
+    about-time
+    aiofiles
+    aiohttp
+    aiosignal
+    alive-progress
+    async-timeout
+    attrs
+    cddlparser
+    certifi
+    charset-normalizer
+    cssselect
+    frozenlist
+    html5lib
+    idna
+    isodate
+    json-home-client
+    kdl-py
+    lxml
+    multidict
+    pillow
+    pygments
+    requests
+    result
+    setuptools
+    six
+    tenacity
+    typing-extensions
+    uri-template
+    urllib3
+    webencodings
+    widlparser
+    yarl
+  ];
+
+  checkPhase = ''
+    $out/bin/bikeshed test
+  '';
+
+  pythonImportsCheck = [ "bikeshed" ];
+
+  meta = with lib; {
+    description = "Preprocessor for anyone writing specifications that converts source files into actual specs";
+    mainProgram = "bikeshed";
+    longDescription = ''
+      Bikeshed is a pre-processor for spec documents, turning a source document
+      (containing only the actual spec content, plus several shorthands for linking
+      to terms and other things) into a final spec document, with appropriate boilerplate,
+      bibliography, indexes, etc all filled in. It's used on specs for CSS
+      and many other W3C working groups, WHATWG, the C++ standards committee, and elsewhere!
+    '';
+    homepage = "https://tabatkins.github.io/bikeshed/";
+    license = licenses.cc0;
+    maintainers = with lib.maintainers; [
+      matthiasbeyer
+      hemera
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab4e819c42bf..8f8741c9bdf9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1075,8 +1075,6 @@ with pkgs;
 
   auditwheel = with python3Packages; toPythonApplication auditwheel;
 
-  bikeshed = python3Packages.callPackage ../applications/misc/bikeshed { };
-
   davinci-resolve-studio = callPackage ../by-name/da/davinci-resolve/package.nix {
     studioVariant = true;
   };

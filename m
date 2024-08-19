From: "tochiaha" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.sphinxcontrib-jinjadomain: init at 0.5.1
Date: Mon, 19 Aug 2024 13:59:38 +0000
Message-ID: <335822.patch.08ffc80b0b2d@nixpkgs.nixlore.dev>
In-Reply-To: <335822@nixpkgs.nixlore.dev>
References: <335822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335822/commits/08ffc80b0b2dd94db780f2b85ae4385ac7ce6f64
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinxcontrib-jinjadomain/default.nix     | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinxcontrib-jinjadomain/default.nix

diff --git a/pkgs/development/python-modules/sphinxcontrib-jinjadomain/default.nix b/pkgs/development/python-modules/sphinxcontrib-jinjadomain/default.nix
new file mode 100644
index 000000000000..172230d2306d
--- /dev/null
+++ b/pkgs/development/python-modules/sphinxcontrib-jinjadomain/default.nix
@@ -0,0 +1,38 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  pytestCheckHook,
+  setuptools,
+  sphinx,
+}:
+
+buildPythonPackage rec {
+  pname = "sphinxcontrib-jinjadomain";
+  version = "0.5.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-frzcrUnJna8wmKbsC7wduazLSZ8lzOKOCf75Smk675E=";
+  };
+
+  prePatch = ''
+    substituteInPlace sphinxcontrib/jinjadomain.py \
+      --replace-fail "content.sort(key=lambda (k, v): k)" "content.sort(key=lambda kv: kv[0])"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [ sphinx ];
+
+  pythonImportsCheck = [ "sphinxcontrib.jinjadomain" ];
+
+  meta = {
+    description = "Sphinx domain for describing jinja templates";
+    homepage = "https://github.com/offlinehacker/sphinxcontrib.jinjadomain";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ tochiaha ];
+    mainProgram = "sphinxcontrib-jinjadomain";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5134f53d3b4c..5b304d382522 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14852,6 +14852,8 @@ self: super: with self; {
 
   sphinxcontrib-httpdomain = callPackage ../development/python-modules/sphinxcontrib-httpdomain { };
 
+  sphinxcontrib-jinjadomain = callPackage ../development/python-modules/sphinxcontrib-jinjadomain { };
+
   sphinxcontrib-jquery = callPackage ../development/python-modules/sphinxcontrib-jquery { };
 
   sphinxcontrib-jsmath = callPackage ../development/python-modules/sphinxcontrib-jsmath { };

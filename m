From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pdfquery: init at 0.4.3
Date: Wed, 25 Jun 2025 00:52:13 +0000
Message-ID: <419739.patch.a4133153f18a@nixpkgs.nixlore.dev>
In-Reply-To: <419739@nixpkgs.nixlore.dev>
References: <419739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419739/commits/a4133153f18a921a2b0920629b81ff81217ccd81
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pdfquery/default.nix       | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/pdfquery/default.nix

diff --git a/pkgs/development/python-modules/pdfquery/default.nix b/pkgs/development/python-modules/pdfquery/default.nix
new file mode 100644
index 000000000000..6c71aef892ba
--- /dev/null
+++ b/pkgs/development/python-modules/pdfquery/default.nix
@@ -0,0 +1,60 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  cssselect,
+  chardet,
+  lxml,
+  pdfminer-six,
+  pyquery,
+  roman,
+  six,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pdfquery";
+  version = "0.4.3";
+  pyproject = true;
+
+  # The latest version is on PyPI but not tagged on GitHub
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-oqKXTLMS/aT1aa3I1jN30l1cY2ckC0p7+xZTksc+Hc4=";
+  };
+
+  dependencies = [
+    cssselect
+    chardet
+    lxml
+    pdfminer-six
+    pyquery
+    roman
+
+    # Not explicitly listed in setup.py; found through trial and error
+    six
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  # Although this package has tests, they aren't runnable with
+  # `unittestCheckHook` or `pytestCheckHook` because you're meant
+  # to run the tests with `python setup.py test`, but that's deprecated
+  # and doesn't work anymore. So there are no runnable tests.
+  doCheck = false;
+
+  # This runs as a different phase than checkPhase, so still runs
+  # despite `doCheck = false`
+  pythonImportsCheck = [
+    "pdfquery"
+  ];
+
+  meta = {
+    description = "Concise, friendly PDF scraping using JQuery or XPath syntax";
+    homepage = "https://github.com/jcushman/pdfquery";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.samasaur ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2797bb768dd8..1fd25c4e20a8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11185,6 +11185,8 @@ self: super: with self; {
 
   pdfplumber = callPackage ../development/python-modules/pdfplumber { };
 
+  pdfquery = callPackage ../development/python-modules/pdfquery { };
+
   pdfrw = callPackage ../development/python-modules/pdfrw { };
 
   pdfrw2 = callPackage ../development/python-modules/pdfrw2 { };

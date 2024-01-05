From: "esthromeris" <esthromeris@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] pywikibot: init at 8.6.0
Date: Fri, 05 Jan 2024 10:17:42 +0000
Message-ID: <278911.patch.33313df44ee7@nixpkgs.nixlore.dev>
In-Reply-To: <278911@nixpkgs.nixlore.dev>
References: <278911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278911/commits/33313df44ee7024e242bbbb95726621126e0e94b
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pywikibot/default.nix      | 103 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 107 insertions(+)
 create mode 100644 pkgs/development/python-modules/pywikibot/default.nix

diff --git a/pkgs/development/python-modules/pywikibot/default.nix b/pkgs/development/python-modules/pywikibot/default.nix
new file mode 100644
index 000000000000..b099a737d02a
--- /dev/null
+++ b/pkgs/development/python-modules/pywikibot/default.nix
@@ -0,0 +1,103 @@
+{ lib
+, python3
+, fetchPypi
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "pywikibot";
+  version = "8.6.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-OARU5rblOnT0kl0a+u2bSFMl+mL41HXrOTGluDoeABU=";
+  };
+
+  nativeBuildInputs = [
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    mwparserfromhell
+    requests
+    setuptools
+  ];
+
+  passthru.optional-dependencies = with python3.pkgs; {
+    create_isbn_edition.py = [
+      isbnlib
+      unidecode
+    ];
+    eventstreams = [
+      sseclient
+    ];
+    flake8 = [
+      darglint
+      flake8
+      flake8-bugbear
+      flake8-coding
+      flake8-comprehensions
+      flake8-docstrings
+      flake8-mock-x2
+      flake8-no-u-prefixed-strings
+      flake8-print
+      flake8-quotes
+      flake8-string-format
+      flake8-tuple
+      pep8-naming
+      pydocstyle
+    ];
+    google = [
+      google
+    ];
+    graphviz = [
+      pydot
+    ];
+    hacking = [
+      hacking
+    ];
+    html = [
+      beautifulsoup4
+    ];
+    http = [
+      fake-useragent
+    ];
+    isbn = [
+      python-stdnum
+    ];
+    memento = [
+      memento-client
+    ];
+    mwoauth = [
+      mwoauth
+    ];
+    mysql = [
+      pymysql
+    ];
+    scripts = [
+      isbnlib
+      memento-client
+      unidecode
+    ];
+    tkinter = [
+      pillow
+    ];
+    weblinkchecker.py = [
+      memento-client
+    ];
+    wikitextparser = [
+      wikitextparser
+    ];
+  };
+
+  pythonImportsCheck = [ "pywikibot" ];
+
+  meta = with lib; {
+    description = "Python MediaWiki Bot Framework";
+    homepage = "https://pypi.org/project/pywikibot";
+    license = licenses.mit;
+    maintainers = with maintainers; [ TheBrainScrambler ];
+    mainProgram = "pwb";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7a4474b608f..b00328b96395 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12423,6 +12423,8 @@ with pkgs;
 
   pywal = with python3Packages; toPythonApplication pywal;
 
+  pywikibot = with python3Packages; toPythonApplication pywikibot;
+
   pystring = callPackage ../development/libraries/pystring { };
 
   raysession = python3Packages.callPackage ../applications/audio/raysession {};
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7360f1fe5fe8..961bd87c2fda 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12104,6 +12104,8 @@ self: super: with self; {
 
   pywfa = callPackage ../development/python-modules/pywfa { };
 
+  pywikibot = callPackage ../development/python-modules/pywikibot { };
+
   pywilight = callPackage ../development/python-modules/pywilight { };
 
   pywinrm = callPackage ../development/python-modules/pywinrm { };

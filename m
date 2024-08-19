From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python312Packages.winbox: init at 0.7
Date: Mon, 19 Aug 2024 17:43:41 +0000
Message-ID: <335869.patch.d45e32544ae7@nixpkgs.nixlore.dev>
In-Reply-To: <335869@nixpkgs.nixlore.dev>
References: <335869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335869/commits/d45e32544ae74efc92f9592feb08118ee865f942
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pywinbox/default.nix       | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/pywinbox/default.nix

diff --git a/pkgs/development/python-modules/pywinbox/default.nix b/pkgs/development/python-modules/pywinbox/default.nix
new file mode 100644
index 000000000000..6d857e11fa22
--- /dev/null
+++ b/pkgs/development/python-modules/pywinbox/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+
+  ewmhlib,
+  xlib,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "pywinbox";
+  version = "0.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Kalmat";
+    repo = "PyWinBox";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Z/gedrIFNpQvzRWqGxMEl5MoEIo9znZz/FZLMVl0Eb4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    ewmhlib
+    xlib
+    typing-extensions
+  ];
+
+  # requires x session (use ewmhlib)
+  pythonImportsCheck = [ ];
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/Kalmat/PyWinBox";
+    license = lib.licenses.bsd3;
+    description = "Cross-Platform and multi-monitor toolkit to handle rectangular areas and windows box";
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b676914d4f70..dd069c84fedf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13854,6 +13854,8 @@ self: super: with self; {
 
   pywilight = callPackage ../development/python-modules/pywilight { };
 
+  pywinbox = callPackage ../development/python-modules/pywinbox { };
+
   pywinrm = callPackage ../development/python-modules/pywinrm { };
 
   pywizlight = callPackage ../development/python-modules/pywizlight { };

From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python312Packages.winctl: init at 0.4
Date: Mon, 19 Aug 2024 17:43:42 +0000
Message-ID: <335869.patch.35840986b6f9@nixpkgs.nixlore.dev>
In-Reply-To: <335869@nixpkgs.nixlore.dev>
References: <335869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335869/commits/35840986b6f993313d0b6df1ccae58fa7bbf5511
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pywinctl
---
 .../python-modules/pywinctl/default.nix       | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/pywinctl/default.nix

diff --git a/pkgs/development/python-modules/pywinctl/default.nix b/pkgs/development/python-modules/pywinctl/default.nix
new file mode 100644
index 000000000000..e5e1726e5522
--- /dev/null
+++ b/pkgs/development/python-modules/pywinctl/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  ewmhlib,
+  pymonctl,
+  pywinbox,
+  xlib,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  version = "0.4";
+  pname = "pywinctl";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Kalmat";
+    repo = "pywinctl";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-n7P12+8e1pPnJQrsYnRiYlzsKJTIYPH+iF1FuRx8A7M=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    ewmhlib
+    pymonctl
+    pywinbox
+    xlib
+    typing-extensions
+  ];
+
+  # requires x session (use ewmhlib)
+  pythonImportsCheck = [ ];
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/Kalmat/PyWinCtl";
+    license = lib.licenses.bsd3;
+    description = "Cross-Platform module to get info on and control windows on screen";
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd069c84fedf..360abccf4b7e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13856,6 +13856,8 @@ self: super: with self; {
 
   pywinbox = callPackage ../development/python-modules/pywinbox { };
 
+  pywinctl = callPackage ../development/python-modules/pywinctl { };
+
   pywinrm = callPackage ../development/python-modules/pywinrm { };
 
   pywizlight = callPackage ../development/python-modules/pywizlight { };

From: "Petr Hodina" <phodina@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pixutils: init at 0-unstable-2025-05-01
Date: Sun, 18 May 2025 18:12:48 +0000
Message-ID: <408455.patch.75cf1ea81a96@nixpkgs.nixlore.dev>
In-Reply-To: <408455@nixpkgs.nixlore.dev>
References: <408455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408455/commits/75cf1ea81a96446314f590181b7c31202c2c5b05
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pixutils/default.nix       | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/pixutils/default.nix

diff --git a/pkgs/development/python-modules/pixutils/default.nix b/pkgs/development/python-modules/pixutils/default.nix
new file mode 100644
index 000000000000..a2e86e6c6e11
--- /dev/null
+++ b/pkgs/development/python-modules/pixutils/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildPythonPackage,
+  python,
+  numpy,
+  wheel,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pixutils";
+  version = "0-unstable-2025-05-01";
+
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "tomba";
+    repo = "pixutils";
+    rev = "ca8b18be34d43d75199d4636a638173165a47af4";
+    sha256 = "sha256-l1bSi+HTEZPMcwh6/GoLWvc8vbh/9z2pk9IJC+3BsYI=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
+  propagatedBuildInputs = [ numpy ];
+
+  pythonImportsCheck = [ "pixutils" ];
+
+  meta = with lib; {
+    description = "Python image processing and pixel utilities";
+    homepage = "https://github.com/tomba/pixutils";
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ phodina ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 465ee9772932..3a22dd06efb7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11803,6 +11803,8 @@ self: super: with self; {
 
   pixel-ring = callPackage ../development/python-modules/pixel-ring { };
 
+  pixutils = callPackage ../development/python-modules/pixutils { };
+
   pizzapi = callPackage ../development/python-modules/pizzapi { };
 
   pjsua2 =

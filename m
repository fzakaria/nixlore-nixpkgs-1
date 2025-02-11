From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.textual-serve: init at 1.1.1
Date: Tue, 11 Feb 2025 00:42:29 +0000
Message-ID: <381030.patch.0ed070d2a850@nixpkgs.nixlore.dev>
In-Reply-To: <381030@nixpkgs.nixlore.dev>
References: <381030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381030/commits/0ed070d2a850178e1e06025c7774ad259baf7096
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/textual-serve/default.nix  | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/textual-serve/default.nix

diff --git a/pkgs/development/python-modules/textual-serve/default.nix b/pkgs/development/python-modules/textual-serve/default.nix
new file mode 100644
index 000000000000..b518e4e4e5b1
--- /dev/null
+++ b/pkgs/development/python-modules/textual-serve/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  aiohttp,
+  aiohttp-jinja2,
+  jinja2,
+  rich,
+  textual,
+}:
+
+buildPythonPackage rec {
+  pname = "textual-serve";
+  version = "1.1.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "textual_serve";
+    inherit version;
+    hash = "sha256-ccZiRyxGLl42je/GYO5ujq47/aiMpAwFDFVHRobrDFQ=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    aiohttp
+    aiohttp-jinja2
+    jinja2
+    rich
+    textual
+  ];
+
+  meta = {
+    description = "Serve Textual apps locally";
+    homepage = "https://github.com/Textualize/textual-serve";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      gepbird
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 013e7f91fb05..467cd133ae36 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16239,6 +16239,8 @@ self: super: with self; {
 
   textual-dev = callPackage ../development/python-modules/textual-dev { };
 
+  textual-serve = callPackage ../development/python-modules/textual-serve { };
+
   textual-fastdatatable = callPackage ../development/python-modules/textual-fastdatatable { };
 
   textual-slider = callPackage ../development/python-modules/textual-slider { };

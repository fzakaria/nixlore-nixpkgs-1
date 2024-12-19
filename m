From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pickpack: init at 2.0.0
Date: Thu, 19 Dec 2024 22:24:00 +0000
Message-ID: <366647.patch.697c667818b2@nixpkgs.nixlore.dev>
In-Reply-To: <366647@nixpkgs.nixlore.dev>
References: <366647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366647/commits/697c667818b26f76b9013730f6a1ba96d54f0eea
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pickpack/default.nix       | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/pickpack/default.nix

diff --git a/pkgs/development/python-modules/pickpack/default.nix b/pkgs/development/python-modules/pickpack/default.nix
new file mode 100644
index 000000000000..98a96749f592
--- /dev/null
+++ b/pkgs/development/python-modules/pickpack/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  anytree,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pickpack";
+  version = "2.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "anafvana";
+    repo = "pickpack";
+    rev = "v${version}";
+    hash = "sha256-IUIs+Cgl2fvjSougyVSzhmY2SeEYL2T2ODrBWBg3zZM=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    anytree
+  ];
+
+  pythonImportsCheck = [
+    "pickpack"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Curses-based (and pick-based) interactive picker for the terminal. Now covering trees also";
+    homepage = "https://github.com/anafvana/pickpack";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02b18c2abbbf..63e671a4e106 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10293,6 +10293,8 @@ self: super: with self; {
 
   pick = callPackage ../development/python-modules/pick { };
 
+  pickpack = callPackage ../development/python-modules/pickpack { };
+
   pickleshare = callPackage ../development/python-modules/pickleshare { };
 
   picobox = callPackage ../development/python-modules/picobox { };

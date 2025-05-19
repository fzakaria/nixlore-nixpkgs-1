From: "iofq" <cjriddz@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python312Packages.kivymd: init at 1.1.1
Date: Mon, 19 May 2025 04:16:18 +0000
Message-ID: <408590.patch.140e2f3cd372@nixpkgs.nixlore.dev>
In-Reply-To: <408590@nixpkgs.nixlore.dev>
References: <408590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408590/commits/140e2f3cd37297e082fa0b6f4c4044c0894bda2f
X-GitHub-Login: iofq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kivymd/default.nix         | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/kivymd/default.nix

diff --git a/pkgs/development/python-modules/kivymd/default.nix b/pkgs/development/python-modules/kivymd/default.nix
new file mode 100644
index 000000000000..672579b10cb3
--- /dev/null
+++ b/pkgs/development/python-modules/kivymd/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+  setuptools,
+  kivy,
+  pillow,
+  materialyoucolor,
+  asynckivy,
+}:
+buildPythonPackage rec {
+  pname = "kivymd";
+  version = "1.1.1";
+  pyproject = true;
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "kivymd";
+    repo = "KivyMD";
+    rev = version;
+    hash = "sha256-svCBtdqGTW9aIG/MEZEsZ/w6nRiL/uP4Wh6TUlmj+do=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    kivy
+    pillow
+    materialyoucolor
+    asynckivy
+  ];
+
+  # Ensure kivy does not try to create files on disk when imported during check
+  KIVY_NO_CONFIG = 1;
+  KIVY_NO_FILELOG = 1;
+  pythonImportsCheck = [ "kivymd" ];
+
+  meta = with lib; {
+    description = "A collection of Material Design compliant widgets for use with Kivy, a framework for cross-platform, touch-enabled graphical applications.";
+    homepage = "https://kivymd.readthedocs.io/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ iofq ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 235c6c2028bd..c7117b9f6981 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8186,6 +8186,8 @@ self: super: with self; {
 
   kivy-garden = callPackage ../development/python-modules/kivy-garden { };
 
+  kivymd = callPackage ../development/python-modules/kivymd { };
+
   kiwiki-client = callPackage ../development/python-modules/kiwiki-client { };
 
   kiwisolver = callPackage ../development/python-modules/kiwisolver { };

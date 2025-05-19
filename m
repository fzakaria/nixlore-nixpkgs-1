From: "iofq" <cjriddz@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python312Packages.asyncgui: init at 0.9.3
Date: Mon, 19 May 2025 04:16:16 +0000
Message-ID: <408590.patch.d72236ec1915@nixpkgs.nixlore.dev>
In-Reply-To: <408590@nixpkgs.nixlore.dev>
References: <408590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408590/commits/d72236ec1915e45274d184b442256f5f8e02c800
X-GitHub-Login: iofq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asyncgui/default.nix       | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/asyncgui/default.nix

diff --git a/pkgs/development/python-modules/asyncgui/default.nix b/pkgs/development/python-modules/asyncgui/default.nix
new file mode 100644
index 000000000000..954b1d48ce63
--- /dev/null
+++ b/pkgs/development/python-modules/asyncgui/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+  poetry-core,
+  exceptiongroup,
+  pytestCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "asyncgui";
+  version = "0.9.3";
+  pyproject = true;
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "asyncgui";
+    repo = "asyncgui";
+    rev = version;
+    hash = "sha256-WeB7E9p3fVeMeuPsc20SFNDyo8oojZ6KcrXTQmOyFIU=";
+  };
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  dependencies = [
+    exceptiongroup
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+  pythonImportsCheck = [ "asyncgui" ];
+
+  meta = with lib; {
+    description = "A minimalistic async library that focuses on fast responsiveness";
+    homepage = "https://asyncgui.github.io/asyncgui";
+    license = licenses.mit;
+    maintainers = with maintainers; [ iofq ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c58d9cc3cd8c..801d8e0531b5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1104,6 +1104,8 @@ self: super: with self; {
 
   asyncer = callPackage ../development/python-modules/asyncer { };
 
+  asyncgui = callPackage ../development/python-modules/asyncgui { };
+
   asyncinotify = callPackage ../development/python-modules/asyncinotify { };
 
   asyncio-dgram = callPackage ../development/python-modules/asyncio-dgram { };

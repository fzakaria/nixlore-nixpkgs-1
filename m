From: "gjhenrique" <me@gjhenrique.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.onelogin: init at 3.1.15
Date: Fri, 11 Apr 2025 14:00:24 +0000
Message-ID: <397946.patch.67ce8f8157cb@nixpkgs.nixlore.dev>
In-Reply-To: <397946@nixpkgs.nixlore.dev>
References: <397946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397946/commits/67ce8f8157cbb6671dbf333968ef9d918f8472f3
X-GitHub-Login: gjhenrique
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/onelogin/default.nix       | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/onelogin/default.nix

diff --git a/pkgs/development/python-modules/onelogin/default.nix b/pkgs/development/python-modules/onelogin/default.nix
new file mode 100644
index 000000000000..2804103347e0
--- /dev/null
+++ b/pkgs/development/python-modules/onelogin/default.nix
@@ -0,0 +1,50 @@
+{
+  aenum,
+  buildPythonPackage,
+  fetchFromGitHub,
+  frozendict,
+  lib,
+  pydantic_1,
+  pytestCheckHook,
+  python-dateutil,
+  setuptools,
+  urllib3,
+}:
+
+buildPythonPackage rec {
+  pname = "onelogin";
+  version = "3.1.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "onelogin";
+    repo = "onelogin-python-sdk";
+    rev = version;
+    hash = "sha256-4REMLFMVDTEu0BpxhlF8nfXGLW8/UwoejXVT4P7jTuo=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    aenum
+    frozendict
+    python-dateutil
+    pydantic_1
+    urllib3
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "onelogin" ];
+
+  meta = with lib; {
+    description = "OpenAPI Specification for OneLogin";
+    homepage = "https://github.com/onelogin/onelogin-python-sdk";
+    license = licenses.mit;
+    maintainers = with maintainers; [ gjhenrique ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e3098c7fc424..8cd403ed99c1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10145,6 +10145,8 @@ self: super: with self; {
 
   onedrive-personal-sdk = callPackage ../development/python-modules/onedrive-personal-sdk { };
 
+  onelogin = callPackage ../development/python-modules/onelogin { };
+
   onetimepad = callPackage ../development/python-modules/onetimepad { };
 
   onetimepass = callPackage ../development/python-modules/onetimepass { };

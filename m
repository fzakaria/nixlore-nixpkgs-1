From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.mslex: init at 1.3.0
Date: Sat, 10 May 2025 06:50:24 +0000
Message-ID: <405804.patch.0770a4b33212@nixpkgs.nixlore.dev>
In-Reply-To: <405804@nixpkgs.nixlore.dev>
References: <405804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405804/commits/0770a4b332129874cbe960d36c0388a5f656ef78
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mslex/default.nix          | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/mslex/default.nix

diff --git a/pkgs/development/python-modules/mslex/default.nix b/pkgs/development/python-modules/mslex/default.nix
new file mode 100644
index 000000000000..e9cd5d10bda7
--- /dev/null
+++ b/pkgs/development/python-modules/mslex/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytest,
+}:
+
+buildPythonPackage rec {
+  pname = "mslex";
+  version = "1.3.0";
+  pyproject = true; # fallback to setup.py if pyproject.toml is not present
+
+  src = fetchFromGitHub {
+    owner = "smoofra";
+    repo = "mslex";
+    tag = "v${version}";
+    hash = "sha256-vr36OTCTJFZRXlkeGgN4UOlH+6uAkMvqTEO9qL8X98w=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "mslex"
+  ];
+
+  nativeCheckInputs = [
+    pytest
+  ];
+
+  meta = {
+    description = "Like shlex, but for windows";
+    homepage = "https://github.com/smoofra/mslex";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ yzx9 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d983296bd8a6..e714a1944221 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9189,6 +9189,8 @@ self: super: with self; {
 
   msldap = callPackage ../development/python-modules/msldap { };
 
+  mslex = callPackage ../development/python-modules/mslex { };
+
   msmart-ng = callPackage ../development/python-modules/msmart-ng { };
 
   msoffcrypto-tool = callPackage ../development/python-modules/msoffcrypto-tool { };

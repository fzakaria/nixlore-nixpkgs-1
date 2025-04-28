From: "eymeric" <eymericdechelette@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pycryptotools: init at 0.3.2
Date: Mon, 28 Apr 2025 20:04:12 +0000
Message-ID: <402608.patch.fed53c1e4d69@nixpkgs.nixlore.dev>
In-Reply-To: <402608@nixpkgs.nixlore.dev>
References: <402608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402608/commits/fed53c1e4d698e76edecb4bb698b5c5cd2220236
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycryptotools/default.nix  | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycryptotools/default.nix

diff --git a/pkgs/development/python-modules/pycryptotools/default.nix b/pkgs/development/python-modules/pycryptotools/default.nix
new file mode 100644
index 000000000000..5e843187a5fc
--- /dev/null
+++ b/pkgs/development/python-modules/pycryptotools/default.nix
@@ -0,0 +1,45 @@
+{
+  base58,
+  buildPythonPackage,
+  cashaddress,
+  fetchPypi,
+  lib,
+  pbkdf2,
+  pyperclip,
+  pythonRelaxDepsHook,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pycryptotools";
+  version = "0.3.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-zfXHvEaSlDXAeKnmymytRt5Z6fBG/RH5R7j5ieg3rAU=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [ pythonRelaxDepsHook ];
+  pythonRelaxDeps = [ "requests" ]; # pycryptotools request requests~=2.32.3 which is older than the one in nixpkgs
+
+  dependencies = [
+    pbkdf2
+    requests
+    cashaddress
+    pyperclip
+    base58
+  ];
+
+  pythonImportsCheck = [ "pycryptotools" ];
+
+  meta = {
+    description = "Python library for Crypto coins signatures and transactions";
+    homepage = "https://pypi.org/project/pycryptotools/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ eymeric ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f76c7daa4263..2e121bb09650 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14606,6 +14606,8 @@ self: super: with self; {
 
   pycryptodomex = callPackage ../development/python-modules/pycryptodomex { };
 
+  pycryptotools = callPackage ../development/python-modules/pycryptotools { };
+
   pycsdr = callPackage ../development/python-modules/pycsdr { };
 
   pycsspeechtts = callPackage ../development/python-modules/pycsspeechtts { };

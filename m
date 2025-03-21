From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.pydantic-argparse-extensible: init at 1.3.6
Date: Fri, 21 Mar 2025 20:23:03 +0000
Message-ID: <391938.patch.63e421982cd9@nixpkgs.nixlore.dev>
In-Reply-To: <391938@nixpkgs.nixlore.dev>
References: <391938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391938/commits/63e421982cd938db79f73b9882bc6500190bdad5
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pydantic-argparse-extensible/default.nix  | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydantic-argparse-extensible/default.nix

diff --git a/pkgs/development/python-modules/pydantic-argparse-extensible/default.nix b/pkgs/development/python-modules/pydantic-argparse-extensible/default.nix
new file mode 100644
index 000000000000..61c89576fc45
--- /dev/null
+++ b/pkgs/development/python-modules/pydantic-argparse-extensible/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  pydantic,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "pydantic-argparse-extensible";
+  version = "1.3.6";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "pydantic_argparse_extensible";
+    inherit version;
+    hash = "sha256-DLE2eFrofCDcEPrn5g/mZlxNidVXThUumWV+u+yyvOI=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    pydantic
+  ];
+
+  pythonImportsCheck = [
+    "pydantic_argparse_extensible"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A typed wrapper around argparse using pydantic models";
+    homepage = "https://pypi.org/project/pydantic-argparse-extensible";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers._9999years ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a2fbf6befdc7..8f75aceb5a6f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11906,6 +11906,8 @@ self: super: with self; {
 
   pydantic_1 = callPackage ../development/python-modules/pydantic/1.nix { };
 
+  pydantic-argparse-extensible = callPackage ../development/python-modules/pydantic-argparse-extensible { };
+
   pydantic-compat = callPackage ../development/python-modules/pydantic-compat { };
 
   pydantic-core = callPackage ../development/python-modules/pydantic-core { };

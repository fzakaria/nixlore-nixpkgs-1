From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.scim2-tester: init at 0.1.13
Date: Fri, 03 Jan 2025 13:39:11 +0000
Message-ID: <370603.patch.41b0fcac67e0@nixpkgs.nixlore.dev>
In-Reply-To: <370603@nixpkgs.nixlore.dev>
References: <370603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370603/commits/41b0fcac67e0379e18da01f0794e6d3c118434b9
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scim2-tester/default.nix   | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/scim2-tester/default.nix

diff --git a/pkgs/development/python-modules/scim2-tester/default.nix b/pkgs/development/python-modules/scim2-tester/default.nix
new file mode 100644
index 000000000000..2125a7706e86
--- /dev/null
+++ b/pkgs/development/python-modules/scim2-tester/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchPypi,
+  hatchling,
+  scim2-client,
+  pytestCheckHook,
+  werkzeug,
+  scim2-server,
+  pytest-httpserver,
+}:
+
+buildPythonPackage rec {
+  pname = "scim2-tester";
+  version = "0.1.13";
+
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "scim2_tester";
+    hash = "sha256-Jpfxyok46fRCW3aAOFb0BTEI++Ou5lob/0RsoXgzkxk=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ scim2-client ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    werkzeug
+    scim2-server
+    pytest-httpserver
+  ] ++ optional-dependencies.httpx;
+
+  pythonImportsCheck = [ "scim2_tester" ];
+
+  optional-dependencies.httpx = scim2-client.optional-dependencies.httpx;
+
+  meta = with lib; {
+    description = "SCIM RFCs server compliance checker";
+    homepage = "https://scim2-tester.readthedocs.io/";
+    changelog = "https://github.com/python-scim/scim2-tester/releases/tag/${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ erictapen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c40d5c1e3538..20ce29d1c3a5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14443,6 +14443,8 @@ self: super: with self; {
 
   scim2-server = callPackage ../development/python-modules/scim2-server { };
 
+  scim2-tester = callPackage ../development/python-modules/scim2-tester { };
+
   scikit-bio = callPackage ../development/python-modules/scikit-bio { };
 
   scikit-build = callPackage ../development/python-modules/scikit-build { };

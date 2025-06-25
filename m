From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.zammad-py: init at 3.2.0
Date: Wed, 25 Jun 2025 16:24:58 +0000
Message-ID: <419952.patch.3b6fca1a7663@nixpkgs.nixlore.dev>
In-Reply-To: <419952@nixpkgs.nixlore.dev>
References: <419952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419952/commits/3b6fca1a7663a63d24615f97d889703b1b2e7093
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python API client for the Zammad REST API.
---
 .../python-modules/zammad-py/default.nix      | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/zammad-py/default.nix

diff --git a/pkgs/development/python-modules/zammad-py/default.nix b/pkgs/development/python-modules/zammad-py/default.nix
new file mode 100644
index 000000000000..656c153ac682
--- /dev/null
+++ b/pkgs/development/python-modules/zammad-py/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  requests,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "zammad-py";
+  version = "3.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "joeirimpan";
+    repo = "zammad_py";
+    tag = "v${version}";
+    hash = "sha256-gU5OA5m8X03GM7ImXZZVLkEyoAXRCoFskfop8oXJFH0=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    requests
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # requires a local zammad instance
+    "test_users"
+    "test_tickets"
+    "test_groups"
+    "test_pagination"
+  ];
+
+  pythonImportsCheck = [
+    "zammad_py"
+  ];
+
+  meta = {
+    changelog = "https://github.com/joeirimpan/zammad_py/blob/${src.tag}/HISTORY.rst";
+    description = "Python API client for accessing zammad REST API";
+    homepage = "https://github.com/joeirimpan/zammad_py";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e7f64b2eaa2b..68a80e0a1055 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19741,6 +19741,8 @@ self: super: with self; {
 
   zamg = callPackage ../development/python-modules/zamg { };
 
+  zammad-py = callPackage ../development/python-modules/zammad-py { };
+
   zarr = callPackage ../development/python-modules/zarr { };
 
   zc-buildout = callPackage ../development/python-modules/zc-buildout { };

From: "Jairo Llopis" <yajo.sk8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.odoorpc: init at 0.10.1
Date: Tue, 21 Jan 2025 11:30:26 +0000
Message-ID: <375506.patch.8e79614af67e@nixpkgs.nixlore.dev>
In-Reply-To: <375506@nixpkgs.nixlore.dev>
References: <375506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375506/commits/8e79614af67e4cd56126c917e8b03ca6ee533334
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/odoorpc/default.nix        | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/odoorpc/default.nix

diff --git a/pkgs/development/python-modules/odoorpc/default.nix b/pkgs/development/python-modules/odoorpc/default.nix
new file mode 100644
index 000000000000..94a6102b4a59
--- /dev/null
+++ b/pkgs/development/python-modules/odoorpc/default.nix
@@ -0,0 +1,30 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "odoorpc";
+  version = "0.10.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "OCA";
+    repo = "odoorpc";
+    tag = "v${version}";
+    hash = "sha256-59txgRhZ6CWCamv3BVSGDDZ5Q1RDW7wC1TEsen/OD6M=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "odoorpc" ];
+
+  meta = {
+    description = "OdooRPC is a Python library to interact with Odoo servers using the JSON-RPC protocol.";
+    homepage = "https://github.com/OCA/odoorpc";
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ yajo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 38a9d405f8cc..6e2ee909ba17 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10600,6 +10600,8 @@ self: super: with self; {
 
   odfpy = callPackage ../development/python-modules/odfpy { };
 
+  odoorpc = callPackage ../development/python-modules/odoorpc { };
+
   odp-amsterdam = callPackage ../development/python-modules/odp-amsterdam { };
 
   oelint-data = callPackage ../development/python-modules/oelint-data { };

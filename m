From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.eris: init at 1.0.0
Date: Tue, 07 Jan 2025 06:43:03 +0000
Message-ID: <371703.patch.f68a80ae1e00@nixpkgs.nixlore.dev>
In-Reply-To: <371703@nixpkgs.nixlore.dev>
References: <371703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371703/commits/f68a80ae1e00bf6050a2c82b233dd4bad5ec3353
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/eris/default.nix           | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/eris/default.nix

diff --git a/pkgs/development/python-modules/eris/default.nix b/pkgs/development/python-modules/eris/default.nix
new file mode 100644
index 000000000000..62317ae759f9
--- /dev/null
+++ b/pkgs/development/python-modules/eris/default.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  aiocoap,
+  pycryptodome,
+}:
+
+buildPythonPackage rec {
+  pname = "eris";
+  version = "1.0.0";
+  pyproject = true;
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-aiPmf759Cd3SeKfQtqgszcKkhZPM4dNY2x9YxJFPRh0=";
+  };
+  build-system = [ setuptools ];
+  dependencies = [
+    aiocoap
+    pycryptodome
+  ];
+  meta = {
+    description = "Python implementation of the Encoding for Robust Immutable Storage (ERIS)";
+    homepage = "https://eris.codeberg.page/python-eris/";
+    license = [ lib.licenses.agpl3Plus ];
+    maintainers = with lib.maintainers; [ ehmry ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b75afca63448..900d7a6eabfd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4210,6 +4210,8 @@ self: super: with self; {
 
   eradicate = callPackage ../development/python-modules/eradicate { };
 
+  eris = callPackage ../development/python-modules/eris { };
+
   es-client = callPackage ../development/python-modules/es-client { };
 
   esig = callPackage ../development/python-modules/esig { };

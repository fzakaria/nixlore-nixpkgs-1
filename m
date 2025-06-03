From: "Alexander Reynolds" <alex@theory.shop>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.nominal-api-protos: init at 0.708.0
Date: Tue, 03 Jun 2025 23:20:25 +0000
Message-ID: <413747.patch.1b951d5f0ba0@nixpkgs.nixlore.dev>
In-Reply-To: <413747@nixpkgs.nixlore.dev>
References: <413747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413747/commits/1b951d5f0ba020e9849053447a434b94d8b05115
X-GitHub-Login: alkasm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nominal-api-protos/default.nix            | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/nominal-api-protos/default.nix

diff --git a/pkgs/development/python-modules/nominal-api-protos/default.nix b/pkgs/development/python-modules/nominal-api-protos/default.nix
new file mode 100644
index 000000000000..59d978720958
--- /dev/null
+++ b/pkgs/development/python-modules/nominal-api-protos/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  protobuf,
+}:
+
+buildPythonPackage rec {
+  pname = "nominal-api-protos";
+  version = "0.708.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "nominal_api_protos";
+    hash = "sha256-EYyBRmmCq4OA6xgf4JpajUtlJClkxxPn48Wmmy2mqN4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ protobuf ];
+
+  pythonImportsCheck = [ "nominal_api_protos" ];
+
+  meta = {
+    description = "Generated protobuf client for the Nominal API";
+    homepage = "https://pypi.org/project/nominal-api-protos/";
+    maintainers = with lib.maintainers; [ alkasm ];
+    license = lib.licenses.unfree;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a4ff04e15e93..1b7934b26cc2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10185,6 +10185,8 @@ self: super: with self; {
 
   nominal-api = callPackage ../development/python-modules/nominal-api { };
 
+  nominal-api-protos = callPackage ../development/python-modules/nominal-api-protos { };
+
   nonbloat-db = callPackage ../development/python-modules/nonbloat-db { };
 
   noneprompt = callPackage ../development/python-modules/noneprompt { };

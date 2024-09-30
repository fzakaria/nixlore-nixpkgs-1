From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.inference-gym: init at 0.0.4
Date: Mon, 30 Sep 2024 07:48:14 +0000
Message-ID: <345450.patch.9458ae0ef18b@nixpkgs.nixlore.dev>
In-Reply-To: <345450@nixpkgs.nixlore.dev>
References: <345450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345450/commits/9458ae0ef18b4a3cde32ced49b8331b3cccd31df
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/inference-gym/default.nix  | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/inference-gym/default.nix

diff --git a/pkgs/development/python-modules/inference-gym/default.nix b/pkgs/development/python-modules/inference-gym/default.nix
new file mode 100644
index 000000000000..dd1a854b92c9
--- /dev/null
+++ b/pkgs/development/python-modules/inference-gym/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+}:
+
+buildPythonPackage rec {
+  pname = "inference-gym";
+  version = "0.0.4";
+  format = "wheel";
+
+  src = fetchPypi {
+    inherit format version;
+    pname = "inference_gym";
+    dist = "py3";
+    python = "py3";
+    hash = "sha256-bpi/IB8PuLPIKoTjmBeVl/4XGvE/yyG8WYxNqNcruvE=";
+  };
+
+  pythonImportsCheck = [ "inference_gym" ];
+
+  # The package does not ship any test.
+  doCheck = false;
+
+  meta = {
+    description = "Place to exercise inference methods to help make them faster, leaner and more robust";
+    homepage = "https://github.com/tensorflow/probability/tree/main/spinoffs/inference_gym";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0938e8a34301..00a7d3b83f51 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6071,6 +6071,8 @@ self: super: with self; {
 
   inequality = callPackage ../development/python-modules/inequality { };
 
+  inference-gym = callPackage ../development/python-modules/inference-gym { };
+
   infinity = callPackage ../development/python-modules/infinity { };
 
   inflect = callPackage ../development/python-modules/inflect { };

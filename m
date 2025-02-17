From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python312Packages.groovy: init at 0.1.2
Date: Mon, 17 Feb 2025 23:21:17 +0000
Message-ID: <382974.patch.bc0e5c9d9a8d@nixpkgs.nixlore.dev>
In-Reply-To: <382974@nixpkgs.nixlore.dev>
References: <382974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382974/commits/bc0e5c9d9a8dab7ec897493557cd039a3f836095
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/groovy/default.nix         | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/groovy/default.nix

diff --git a/pkgs/development/python-modules/groovy/default.nix b/pkgs/development/python-modules/groovy/default.nix
new file mode 100644
index 000000000000..6a616a754e6e
--- /dev/null
+++ b/pkgs/development/python-modules/groovy/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  gradio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "groovy";
+  version = "0.1.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-JcHcCbP51+KSRYqnYsa+uW6gNwcb9ekX/IH7eNIjEIM=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  pythonImportsCheck = [ "groovy" ];
+
+  nativeCheckInputs = [
+    gradio
+    pytestCheckHook
+  ];
+
+  # Attempts to load a cert file
+  # FileNotFoundError: [Errno 2] No such file or directory
+  doCheck = false;
+
+  meta = {
+    description = "Small Python library created to help developers protect their applications from Server Side Request Forgery (SSRF) attacks";
+    homepage = "https://pypi.org/project/groovy";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ccc3fb12e80c..b427816903d0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5724,6 +5724,8 @@ self: super: with self; {
 
   groestlcoin-hash = callPackage ../development/python-modules/groestlcoin-hash { };
 
+  groovy = callPackage ../development/python-modules/groovy { };
+
   grpc-google-iam-v1 = callPackage ../development/python-modules/grpc-google-iam-v1 { };
 
   grpc-interceptor = callPackage ../development/python-modules/grpc-interceptor { };

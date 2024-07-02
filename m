From: "shivaraj-bh" <sbh69840@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-local: init at 0.18.2
Date: Tue, 02 Jul 2024 09:10:00 +0000
Message-ID: <323981.patch.5c16ff3fe65a@nixpkgs.nixlore.dev>
In-Reply-To: <323981@nixpkgs.nixlore.dev>
References: <323981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323981/commits/5c16ff3fe65ade1cd04ca5969596e62efe081f71
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraform-local/package.nix | 36 +++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/te/terraform-local/package.nix

diff --git a/pkgs/by-name/te/terraform-local/package.nix b/pkgs/by-name/te/terraform-local/package.nix
new file mode 100644
index 000000000000..7b1d91e2c6ca
--- /dev/null
+++ b/pkgs/by-name/te/terraform-local/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "terraform_local";
+  version = "0.18.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-8opiMd6ZxgWRJIDa0vhZJh5bmsO/CaHgGJ4sdEdxZLc=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    python-hcl2
+    packaging
+    localstack-client
+  ];
+
+  # Can’t run `pytestCheckHook` because the tests are integration tests and expect localstack to be present, which in turn expects docker to be running.
+  doCheck = false;
+
+  # There is no `pythonImportsCheck` because the package only outputs a binary: tflocal
+  dontUsePythonImportsCheck = true;
+
+  meta = with lib; {
+    description = "Terraform CLI wrapper to deploy your Terraform applications directly to LocalStack";
+    homepage = "https://github.com/localstack/terraform-local";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ shivaraj-bh ];
+  };
+}

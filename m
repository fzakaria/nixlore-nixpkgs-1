From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.brevo-python: init at 1.1.2
Date: Tue, 22 Apr 2025 11:25:14 +0000
Message-ID: <400817.patch.a61e175c6d42@nixpkgs.nixlore.dev>
In-Reply-To: <400817@nixpkgs.nixlore.dev>
References: <400817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400817/commits/a61e175c6d420af23c5a096e91b11215d28a6125
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/brevo-python/default.nix   | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/brevo-python/default.nix

diff --git a/pkgs/development/python-modules/brevo-python/default.nix b/pkgs/development/python-modules/brevo-python/default.nix
new file mode 100644
index 000000000000..965fcdfee708
--- /dev/null
+++ b/pkgs/development/python-modules/brevo-python/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  certifi,
+  python-dateutil,
+  six,
+  urllib3,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "brevo-python";
+  version = "1.1.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "getbrevo";
+    repo = "brevo-python";
+    tag = "v${version}";
+    hash = "sha256-XOUFyUrqVlI7Qr4uzeXr6GJuQ+QTVhsueT1xxVQMm14=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    certifi
+    python-dateutil
+    six
+    urllib3
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "brevo_python" ];
+
+  meta = {
+    description = "Fully-featured Python API client to interact with Brevo";
+    homepage = "https://github.com/getbrevo/brevo-python";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ soyouzpanda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2a86891b0e65..f3c50e4202c0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2041,6 +2041,8 @@ self: super: with self; {
 
   brelpy = callPackage ../development/python-modules/brelpy { };
 
+  brevo-python = callPackage ../development/python-modules/brevo-python { };
+
   brian2 = callPackage ../development/python-modules/brian2 { };
 
   bring-api = callPackage ../development/python-modules/bring-api { };

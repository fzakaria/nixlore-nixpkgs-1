From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.safehttpx: init at 0.1.6
Date: Mon, 06 Jan 2025 12:55:58 +0000
Message-ID: <371430.patch.5a9982cc2905@nixpkgs.nixlore.dev>
In-Reply-To: <371430@nixpkgs.nixlore.dev>
References: <371430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371430/commits/5a9982cc2905d58edc905649ef99752d7cb1e6f9
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/safehttpx/default.nix      | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/safehttpx/default.nix

diff --git a/pkgs/development/python-modules/safehttpx/default.nix b/pkgs/development/python-modules/safehttpx/default.nix
new file mode 100644
index 000000000000..d7a9fd27b514
--- /dev/null
+++ b/pkgs/development/python-modules/safehttpx/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  httpx,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "safehttpx";
+  version = "0.1.6";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-s1a/yCzuOiTDlblKLb6rvtYK/xql+jtf6XxPJFbrzkI=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    httpx
+  ];
+
+  pythonImportsCheck = [ "safehttpx" ];
+
+  doCheck = false; # require network access
+
+  meta = {
+    description = "SSRF-safe wrapper around httpx";
+    homepage = "https://github.com/gradio-app/safehttpx";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fliegendewurst ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index abac140b6209..68171aa555df 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14359,6 +14359,8 @@ self: super: with self; {
 
   safe-pysha3 = callPackage ../development/python-modules/safe-pysha3 { };
 
+  safehttpx = callPackage ../development/python-modules/safehttpx { };
+
   safeio = callPackage ../development/python-modules/safeio { };
 
   safetensors = callPackage ../development/python-modules/safetensors { };

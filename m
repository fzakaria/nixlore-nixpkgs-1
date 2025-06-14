From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.e2b-core-interpreter: init
Date: Sat, 14 Jun 2025 19:08:00 +0000
Message-ID: <416767.patch.99377b053ab2@nixpkgs.nixlore.dev>
In-Reply-To: <416767@nixpkgs.nixlore.dev>
References: <416767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416767/commits/99377b053ab2ea1240caac193b4880362b5410a4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../e2b-code-interpreter/default.nix          | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/e2b-code-interpreter/default.nix

diff --git a/pkgs/development/python-modules/e2b-code-interpreter/default.nix b/pkgs/development/python-modules/e2b-code-interpreter/default.nix
new file mode 100644
index 000000000000..2e0f21bcf779
--- /dev/null
+++ b/pkgs/development/python-modules/e2b-code-interpreter/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  attrs,
+  e2b,
+  httpx,
+}:
+
+buildPythonPackage rec {
+  pname = "e2b-code-interpreter";
+  inherit (e2b) version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "e2b-dev";
+    repo = "code-interpreter";
+    tag = "@e2b/code-interpreter-python@${version}";
+    hash = "sha256-a2rc7BtV+qwtqlB+JtLCs0BKN15yfwmG3XWWO8we2LA=";
+  };
+
+  sourceRoot = "${src.name}/python";
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    attrs
+    e2b
+    httpx
+  ];
+
+  pythonImportsCheck = [ "e2b_code_interpreter" ];
+
+  # Tests require an API key
+  # e2b.exceptions.AuthenticationException: API key is required, please visit the Team tab at https://e2b.dev/dashboard to get your API key.
+  doCheck = false;
+
+  meta = {
+    description = "E2B Code Interpreter - Stateful code execution";
+    homepage = "https://github.com/e2b-dev/code-interpreter/tree/main/python";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62f3e05007a0..8dccb4ec940e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4381,6 +4381,8 @@ self: super: with self; {
 
   e2b = callPackage ../development/python-modules/e2b { };
 
+  e2b-code-interpreter = callPackage ../development/python-modules/e2b-code-interpreter { };
+
   e3-core = callPackage ../development/python-modules/e3-core { };
 
   e3-testsuite = callPackage ../development/python-modules/e3-testsuite { };

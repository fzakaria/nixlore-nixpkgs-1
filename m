From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.epicstore-api: init at 0.1.8
Date: Fri, 23 Aug 2024 19:52:02 +0000
Message-ID: <336852.patch.017aa7d34e52@nixpkgs.nixlore.dev>
In-Reply-To: <336852@nixpkgs.nixlore.dev>
References: <336852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336852/commits/017aa7d34e52ffb8d4a97160d4f91669a999f0d1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/epicstore-api/default.nix  | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/epicstore-api/default.nix

diff --git a/pkgs/development/python-modules/epicstore-api/default.nix b/pkgs/development/python-modules/epicstore-api/default.nix
new file mode 100644
index 000000000000..43d6faec34d9
--- /dev/null
+++ b/pkgs/development/python-modules/epicstore-api/default.nix
@@ -0,0 +1,40 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pytestCheckHook,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "epicstore-api";
+  version = "0.1.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "SD4RK";
+    repo = "epicstore_api";
+    rev = "refs/tags/v_${version}";
+    hash = "sha256-AF2yNb06GShdaMS74pGFdHeM4U6ULdMCPzCyh8gSck0=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
+
+  pythonImportsCheck = [ "epicstore_api" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # tests directory exists but contains no test cases
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/SD4RK/epicstore_api/releases/tag/v_${version}";
+    description = "Epic Games Store Web API Wrapper written in Python";
+    homepage = "https://github.com/SD4RK/epicstore_api";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8581a44ace36..1feb92427f0f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3996,6 +3996,8 @@ self: super: with self; {
 
   ephemeral-port-reserve = callPackage ../development/python-modules/ephemeral-port-reserve { };
 
+  epicstore-api = callPackage ../development/python-modules/epicstore-api { };
+
   epion = callPackage ../development/python-modules/epion { };
 
   epitran = callPackage ../development/python-modules/epitran { };

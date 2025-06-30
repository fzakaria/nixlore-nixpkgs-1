From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.json-flatten: init at 0.3.1
Date: Mon, 30 Jun 2025 17:12:49 +0000
Message-ID: <421298.patch.dfdbb66ccae4@nixpkgs.nixlore.dev>
In-Reply-To: <421298@nixpkgs.nixlore.dev>
References: <421298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421298/commits/dfdbb66ccae411c5bc9aefa2b2b5e985159cd19f
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/json-flatten/default.nix   | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/json-flatten/default.nix

diff --git a/pkgs/development/python-modules/json-flatten/default.nix b/pkgs/development/python-modules/json-flatten/default.nix
new file mode 100644
index 000000000000..6a75d872560a
--- /dev/null
+++ b/pkgs/development/python-modules/json-flatten/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "json-flatten";
+  version = "0.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "simonw";
+    repo = "json-flatten";
+    tag = version;
+    hash = "sha256-zAaunWuFAokC16FwHRHgyvq27pNUEGXJfSqTQ1wvXE8=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "json_flatten"
+  ];
+
+  meta = {
+    description = "Functions for flattening a JSON object to a single dictionary of pairs";
+    license = lib.licenses.asl20;
+    homepage = "https://github.com/simonw/json-flatten";
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    changelog = "https://github.com/simonw/json-flatten/releases/tag/${version}";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b5ee91d70e2b..ced7ec904600 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7308,6 +7308,8 @@ self: super: with self; {
 
   json-api-doc = callPackage ../development/python-modules/json-api-doc { };
 
+  json-flatten = callPackage ../development/python-modules/json-flatten { };
+
   json-home-client = callPackage ../development/python-modules/json-home-client { };
 
   json-logging = callPackage ../development/python-modules/json-logging { };

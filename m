From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.weheat: init at 2024.09.10
Date: Sat, 14 Sep 2024 10:38:10 +0000
Message-ID: <341799.patch.00130888b32e@nixpkgs.nixlore.dev>
In-Reply-To: <341799@nixpkgs.nixlore.dev>
References: <341799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341799/commits/00130888b32eeca1ad8da7010900861930f29c40
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Library to interact with the weheat API

https://github.com/wefabricate/wh-python
---
 .../python-modules/weheat/default.nix         | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/weheat/default.nix

diff --git a/pkgs/development/python-modules/weheat/default.nix b/pkgs/development/python-modules/weheat/default.nix
new file mode 100644
index 000000000000..00bdac870ffa
--- /dev/null
+++ b/pkgs/development/python-modules/weheat/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  aenum,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pydantic,
+  python-dateutil,
+  pythonOlder,
+  setuptools,
+  urllib3,
+}:
+
+buildPythonPackage rec {
+  pname = "weheat";
+  version = "2024.09.10";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "wefabricate";
+    repo = "wh-python";
+    rev = "refs/tags/${version}";
+    hash = "sha256-D9m9IR5RTRphIgDX25izkbAHeLml9AYL6xdH46ryqaI=";
+  };
+
+  pythonRelaxDeps = [
+    "urllib3"
+    "pydantic"
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aenum
+    pydantic
+    python-dateutil
+    urllib3
+  ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "weheat" ];
+
+  meta = {
+    description = "Library to interact with the weheat API";
+    homepage = "https://github.com/wefabricate/wh-python";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fb1c6cdddf59..5678810ef781 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17285,6 +17285,8 @@ self: super: with self; {
 
   weconnect-mqtt = callPackage ../development/python-modules/weconnect-mqtt { };
 
+  weheat =  callPackage ../development/python-modules/weheat { };
+
   werkzeug = callPackage ../development/python-modules/werkzeug { };
 
   west = callPackage ../development/python-modules/west { };

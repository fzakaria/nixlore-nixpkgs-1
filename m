From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.world-bank-data: init at 0.1.4
Date: Thu, 10 Oct 2024 17:28:35 +0000
Message-ID: <347774.patch.bd2cb9dcfb2d@nixpkgs.nixlore.dev>
In-Reply-To: <347774@nixpkgs.nixlore.dev>
References: <347774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347774/commits/bd2cb9dcfb2dcbe99ab8cdf00470bbe3a446c852
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../world-bank-data/default.nix               | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/world-bank-data/default.nix

diff --git a/pkgs/development/python-modules/world-bank-data/default.nix b/pkgs/development/python-modules/world-bank-data/default.nix
new file mode 100644
index 000000000000..b5d02b034b27
--- /dev/null
+++ b/pkgs/development/python-modules/world-bank-data/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  cachetools,
+  pandas,
+  requests,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "world-bank-data";
+  version = "0.1.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "world_bank_data";
+    inherit version;
+    hash = "sha256-UidtJovurzrZKWeI7n1bV0vluc5pSg92zKFELvZE9fw=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    cachetools
+    pandas
+    requests
+  ];
+
+  # Tests require a HTTP connection
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "world_bank_data"
+  ];
+
+  meta = {
+    description = "World Bank Data API in Python";
+    homepage = "https://github.com/mwouts/world_bank_data";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ itepastra ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 842de0d5ae7c..28cf77c66974 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17541,6 +17541,8 @@ self: super: with self; {
 
   wordfreq = callPackage ../development/python-modules/wordfreq { };
 
+  world-bank-data = callPackage ../development/python-modules/world-bank-data { };
+
   worldengine = callPackage ../development/python-modules/worldengine { };
 
   wrapio = callPackage ../development/python-modules/wrapio { };

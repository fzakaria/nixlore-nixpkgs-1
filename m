From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.cardano-tools: init at 2.1.0
Date: Fri, 01 Nov 2024 03:09:29 +0000
Message-ID: <352776.patch.e625038c73cb@nixpkgs.nixlore.dev>
In-Reply-To: <352776@nixpkgs.nixlore.dev>
References: <352776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352776/commits/e625038c73cbe0c6c9b75f160c58539518f09232
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cardano-tools/default.nix  | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/cardano-tools/default.nix

diff --git a/pkgs/development/python-modules/cardano-tools/default.nix b/pkgs/development/python-modules/cardano-tools/default.nix
new file mode 100644
index 000000000000..d6b1af66af58
--- /dev/null
+++ b/pkgs/development/python-modules/cardano-tools/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  # Python deps
+  requests,
+  pexpect,
+}:
+
+buildPythonPackage rec {
+  pname = "cardano-tools";
+  version = "2.1.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "cardano_tools";
+    inherit version;
+    hash = "sha256-RFyKXHafV+XgRJSsTjASCCw9DxvZqertf4NNN616Bp4=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    requests
+    pexpect
+  ];
+
+  pythonImportsCheck = [ "cardano_tools" ];
+
+  meta = with lib; {
+    description = "Python module for interfacing with the Cardano blockchain";
+    homepage = "https://gitlab.com/viperscience/cardano-tools";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ t4ccer ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2b91ac96acde..f808096802a8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2027,6 +2027,8 @@ self: super: with self; {
 
   carbon = callPackage ../development/python-modules/carbon { };
 
+  cardano-tools = callPackage ../development/python-modules/cardano-tools { };
+
   cart = callPackage ../development/python-modules/cart { };
 
   cartopy = callPackage ../development/python-modules/cartopy { };

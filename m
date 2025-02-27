From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.cardano-tools: init at 2.1.0
Date: Thu, 27 Feb 2025 23:58:58 +0000
Message-ID: <385675.patch.8b4ce134c0fe@nixpkgs.nixlore.dev>
In-Reply-To: <385675@nixpkgs.nixlore.dev>
References: <385675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385675/commits/8b4ce134c0fef50bfed2a71045d7a1d0f7e42e1b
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
index 9867ff038b73..dcc17fd29c3c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2102,6 +2102,8 @@ self: super: with self; {
 
   carbon = callPackage ../development/python-modules/carbon { };
 
+  cardano-tools = callPackage ../development/python-modules/cardano-tools { };
+
   cardimpose = callPackage ../development/python-modules/cardimpose { };
 
   cart = callPackage ../development/python-modules/cart { };

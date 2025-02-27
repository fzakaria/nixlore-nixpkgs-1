From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.ogmios: init at 1.3.0
Date: Thu, 27 Feb 2025 23:58:59 +0000
Message-ID: <385675.patch.7276d27bb51c@nixpkgs.nixlore.dev>
In-Reply-To: <385675@nixpkgs.nixlore.dev>
References: <385675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385675/commits/7276d27bb51c410244b1f324b3005cc2f850c7ec
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ogmios/default.nix         | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/ogmios/default.nix

diff --git a/pkgs/development/python-modules/ogmios/default.nix b/pkgs/development/python-modules/ogmios/default.nix
new file mode 100644
index 000000000000..0d412dc76b30
--- /dev/null
+++ b/pkgs/development/python-modules/ogmios/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  setuptools,
+  # Python deps
+  cachetools,
+  cardano-tools,
+  coloredlogs,
+  orjson,
+  pydantic,
+  websockets,
+}:
+
+buildPythonPackage rec {
+  pname = "ogmios";
+  version = "1.3.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "ogmios";
+    inherit version;
+    hash = "sha256-b5L1J9lqHEQmlw7alv5HnpXM0gpE26cGkddEKH5cSU0=";
+  };
+
+  build-system = [
+    hatchling
+    setuptools
+  ];
+
+  dependencies = [
+    cachetools
+    cardano-tools
+    coloredlogs
+    orjson
+    pydantic
+    websockets
+  ];
+
+  pythonImportsCheck = [ "ogmios" ];
+
+  meta = with lib; {
+    description = "Python client for Ogmios";
+    homepage = "https://gitlab.com/viperscience/ogmios-python";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ t4ccer ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dcc17fd29c3c..958af9668ac3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9732,6 +9732,8 @@ self: super: with self; {
 
   oemthermostat = callPackage ../development/python-modules/oemthermostat { };
 
+  ogmios = callPackage ../development/python-modules/ogmios { };
+
   okonomiyaki = callPackage ../development/python-modules/okonomiyaki { };
 
   okta = callPackage ../development/python-modules/okta { };

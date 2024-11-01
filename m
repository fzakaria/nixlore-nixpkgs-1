From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.ogmios: init at 1.2.1
Date: Fri, 01 Nov 2024 03:09:30 +0000
Message-ID: <352776.patch.dae7727262e6@nixpkgs.nixlore.dev>
In-Reply-To: <352776@nixpkgs.nixlore.dev>
References: <352776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352776/commits/dae7727262e6bb7de9aa5d8a83092b5e43fde0ee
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
index 000000000000..fd13f6e50aea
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
+  version = "1.2.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "ogmios";
+    inherit version;
+    hash = "sha256-B9cIbKjdtMo46cYe3aU/9KzA0VbRXqBW6sEc0FOQ2ew=";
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
index f808096802a8..11d266264496 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9294,6 +9294,8 @@ self: super: with self; {
 
   oemthermostat = callPackage ../development/python-modules/oemthermostat { };
 
+  ogmios = callPackage ../development/python-modules/ogmios { };
+
   okonomiyaki = callPackage ../development/python-modules/okonomiyaki { };
 
   okta = callPackage ../development/python-modules/okta { };

From: "Hendrik Sokolowski" <hensoko@gssws.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylibrespot-java: init at 0.1.1
Date: Mon, 10 Feb 2025 02:16:18 +0000
Message-ID: <380791.patch.bfa83fd383c8@nixpkgs.nixlore.dev>
In-Reply-To: <380791@nixpkgs.nixlore.dev>
References: <380791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380791/commits/bfa83fd383c8926c1d825a926103e396c81e7429
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pylibrespot-java/default.nix              | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/pylibrespot-java/default.nix

diff --git a/pkgs/development/python-modules/pylibrespot-java/default.nix b/pkgs/development/python-modules/pylibrespot-java/default.nix
new file mode 100644
index 000000000000..d35f5ec0ef1d
--- /dev/null
+++ b/pkgs/development/python-modules/pylibrespot-java/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  aiohttp,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pylibrespot-java";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "uvjustin";
+    repo = "pylibrespot-java";
+    tag = "v${version}";
+    hash = "sha256-aPmyYsO8yBrlPEQXOGNjZvuO8QZr13SOH09gqjW4WPA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
+
+  pythonImportsCheck = [
+    "pylibrespot_java"
+  ];
+
+  meta = {
+    description = "Simple library to interface with a librespot-java server";
+    homepage = "https://github.com/uvjustin/pylibrespot-java";
+    changelog = "https://github.com/uvjustin/pylibrespot-java/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      hensoko
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 84f44003ad7a..caf41643cd10 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10741,6 +10741,8 @@ self: super: with self; {
 
   pyloadapi = callPackage ../development/python-modules/pyloadapi { };
 
+  pylibrespot-java = callPackage ../development/python-modules/pylibrespot-java { };
+
   pylsl = callPackage ../development/python-modules/pylsl { };
 
   pynfsclient = callPackage ../development/python-modules/pynfsclient { };

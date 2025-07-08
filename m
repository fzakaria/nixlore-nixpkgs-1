From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pynzbgetapi: init at 0.4.0
Date: Tue, 08 Jul 2025 04:37:47 +0000
Message-ID: <423389.patch.836fa3a28283@nixpkgs.nixlore.dev>
In-Reply-To: <423389@nixpkgs.nixlore.dev>
References: <423389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423389/commits/836fa3a2828396dc70e96c9671df95ed8414e231
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pynzbgetapi/default.nix    | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/pynzbgetapi/default.nix

diff --git a/pkgs/development/python-modules/pynzbgetapi/default.nix b/pkgs/development/python-modules/pynzbgetapi/default.nix
new file mode 100644
index 000000000000..6e4f05efa538
--- /dev/null
+++ b/pkgs/development/python-modules/pynzbgetapi/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pynzbgetapi";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-ONwrlHEljiDa+/vRbSsHAEly+8Q3z87CwEzIiWedrm4=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  # No tests available in the repository
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "pynzbgetapi"
+  ];
+
+  meta = {
+    description = "Basic Python NZBGet API client";
+    homepage = "https://github.com/voltron4lyfe/pynzbgetapi";
+    changelog = "https://github.com/voltron4lyfe/pynzbgetapi/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 577faeab5382..b89f643d24b0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13345,6 +13345,8 @@ self: super: with self; {
 
   pynzb = callPackage ../development/python-modules/pynzb { };
 
+  pynzbgetapi = callPackage ../development/python-modules/pynzbgetapi { };
+
   pyobihai = callPackage ../development/python-modules/pyobihai { };
 
   pyobjc-core = callPackage ../development/python-modules/pyobjc-core { };

From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pyfwup: init at 0.4.0
Date: Tue, 23 Jul 2024 06:22:52 +0000
Message-ID: <329342.patch.0af444a75aa9@nixpkgs.nixlore.dev>
In-Reply-To: <329342@nixpkgs.nixlore.dev>
References: <329342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329342/commits/0af444a75aa9f1d12b4c15c267536299055ce91c
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyfwup/default.nix         | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyfwup/default.nix

diff --git a/pkgs/development/python-modules/pyfwup/default.nix b/pkgs/development/python-modules/pyfwup/default.nix
new file mode 100644
index 000000000000..2956c34b4685
--- /dev/null
+++ b/pkgs/development/python-modules/pyfwup/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pyusb,
+  tqdm,
+  libusb1,
+  setuptools,
+  setuptools-git-versioning,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "pyfwup";
+  version = "0.4.0";
+
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "greatscottgadgets";
+    repo = "pyfwup";
+    rev = "refs/tags/${version}";
+    hash = "sha256-JSaAEGobdLqpSj9yvKrAsXfdkHpXSCcuGYRxz2QJqck=";
+  };
+
+  dependencies = [
+    pyusb
+    tqdm
+    libusb1
+  ];
+
+  build-system = [
+    setuptools
+    setuptools-git-versioning
+  ];
+
+  pythonImportsCheck = [
+    "fwup"
+    "fwup_utils"
+  ];
+
+  meta = {
+    description = "Python FirmWare UPgrader";
+    homepage = "https://github.com/greatscottgadgets/pyfwup";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.msanft ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9e978ef41b43..6244c4730aa2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11322,6 +11322,10 @@ self: super: with self; {
 
   pyfuse3 = callPackage ../development/python-modules/pyfuse3 { };
 
+  pyfwup = callPackage ../development/python-modules/pyfwup {
+    inherit (pkgs) libusb1;
+  };
+
   pyfxa = callPackage ../development/python-modules/pyfxa { };
 
   pyfzf = callPackage ../development/python-modules/pyfzf {

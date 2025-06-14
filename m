From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.asyncstdlib-fw: init at 3.13.2
Date: Sat, 14 Jun 2025 18:49:59 +0000
Message-ID: <416762.patch.64deeffc0802@nixpkgs.nixlore.dev>
In-Reply-To: <416762@nixpkgs.nixlore.dev>
References: <416762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416762/commits/64deeffc0802c55d9b6bc24ea8913fac0349b862
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asyncstdlib-fw/default.nix | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/asyncstdlib-fw/default.nix

diff --git a/pkgs/development/python-modules/asyncstdlib-fw/default.nix b/pkgs/development/python-modules/asyncstdlib-fw/default.nix
new file mode 100644
index 000000000000..2ffad097191a
--- /dev/null
+++ b/pkgs/development/python-modules/asyncstdlib-fw/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  pdm-backend,
+}:
+
+buildPythonPackage rec {
+  pname = "asyncstdlib-fw";
+  version = "3.13.2";
+  pyproject = true;
+
+  # Not available from any repo
+  src = fetchPypi {
+    pname = "asyncstdlib_fw";
+    inherit version;
+    hash = "sha256-Ua0JTCBMWTbDBA84wy/W1UmzkcmA8h8foJW2X7aAah8=";
+  };
+
+  build-system = [
+    pdm-backend
+  ];
+
+  doCheck = false; # no tests supplied
+
+  pythonImportsCheck = [
+    "asyncstdlib"
+  ];
+
+  meta = {
+    description = "Fork of asyncstdlib that work with fireworks-ai";
+    homepage = "https://pypi.org/project/asyncstdlib-fw/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sarahec ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 366ee388f55b..6732f404a038 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1046,6 +1046,8 @@ self: super: with self; {
 
   asyncstdlib = callPackage ../development/python-modules/asyncstdlib { };
 
+  asyncstdlib-fw = callPackage ../development/python-modules/asyncstdlib-fw { };
+
   asynctest = callPackage ../development/python-modules/asynctest { };
 
   asyncua = callPackage ../development/python-modules/asyncua { };

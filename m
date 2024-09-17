From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.unifi-ap: init at 0.0.1
Date: Tue, 17 Sep 2024 23:55:05 +0000
Message-ID: <342679.patch.c5bf3cb87e6d@nixpkgs.nixlore.dev>
In-Reply-To: <342679@nixpkgs.nixlore.dev>
References: <342679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342679/commits/c5bf3cb87e6de796fa540e7e5bb666f581aa8796
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/unifi-ap/default.nix       | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/unifi-ap/default.nix

diff --git a/pkgs/development/python-modules/unifi-ap/default.nix b/pkgs/development/python-modules/unifi-ap/default.nix
new file mode 100644
index 000000000000..f5bfb6088bc0
--- /dev/null
+++ b/pkgs/development/python-modules/unifi-ap/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  paramiko,
+}:
+
+buildPythonPackage rec {
+  pname = "unifi-ap";
+  version = "0.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tofuSCHNITZEL";
+    repo = "unifi_ap";
+    rev = "v${version}";
+    hash = "sha256-dEaDRcQEx+n+zvxVHD58B1AdFj004L76AtVDesnP+gQ=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonRelaxDeps = [ "paramiko" ];
+
+  dependencies = [
+    paramiko
+  ];
+
+  pythonImportsCheck = [
+    "unifi_ap"
+  ];
+
+  doCheck = false; # no tests
+
+  meta = {
+    changelog = "https://github.com/tofuSCHNITZEL/unifi_ap/releases/tag/v${version}";
+    description = "Python API for UniFi accesspoints";
+    homepage = "https://github.com/tofuSCHNITZEL/unifi_ap";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2f8c31381060..2c4b0027a301 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16862,6 +16862,8 @@ self: super: with self; {
 
   unifi = callPackage ../development/python-modules/unifi { };
 
+  unifi-ap = callPackage ../development/python-modules/unifi-ap { };
+
   unifi-discovery = callPackage ../development/python-modules/unifi-discovery { };
 
   unify = callPackage ../development/python-modules/unify { };

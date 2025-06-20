From: "TigerGorilla2" <tigergorilla2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.cysystemd: init at 2.0.1
Date: Fri, 20 Jun 2025 13:32:12 +0000
Message-ID: <418446.patch.8f7d20a4e981@nixpkgs.nixlore.dev>
In-Reply-To: <418446@nixpkgs.nixlore.dev>
References: <418446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418446/commits/8f7d20a4e98100be55a4257fbc67512992db6c20
X-GitHub-Login: TigerGorilla2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cysystemd/default.nix      | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/cysystemd/default.nix

diff --git a/pkgs/development/python-modules/cysystemd/default.nix b/pkgs/development/python-modules/cysystemd/default.nix
new file mode 100644
index 000000000000..3cc164112404
--- /dev/null
+++ b/pkgs/development/python-modules/cysystemd/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  nix-update-script,
+
+  setuptools,
+  cython,
+  systemdLibs,
+}:
+
+buildPythonPackage rec {
+  pname = "cysystemd";
+  version = "2.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mosquito";
+    repo = "cysystemd";
+    tag = version;
+    hash = "sha256-K2SlTRPuFRvKUlWovWrS1BrbSBUF5FOI3aNC0FiCNfI=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  buildInputs = [
+    systemdLibs
+  ];
+
+  dependencies = [
+    cython
+  ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "cysystemd"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Systemd wrapper using Cython";
+    homepage = "https://github.com/mosquito/cysystemd";
+    changelog = "https://github.com/mosquito/cysystemd/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.tigergorilla2 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b091dda03be..cf163e9778b0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3168,6 +3168,8 @@ self: super: with self; {
 
   cysignals = callPackage ../development/python-modules/cysignals { };
 
+  cysystemd = callPackage ../development/python-modules/cysystemd { };
+
   cython = callPackage ../development/python-modules/cython { };
 
   cython-test-exception-raiser =

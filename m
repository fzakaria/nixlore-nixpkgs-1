From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.tt-flash: init at 3.3.3
Date: Wed, 02 Jul 2025 05:55:23 +0000
Message-ID: <421689.patch.f0e1c35a3bf7@nixpkgs.nixlore.dev>
In-Reply-To: <421689@nixpkgs.nixlore.dev>
References: <421689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421689/commits/f0e1c35a3bf7c9bf7eabf19ca286cedb879951e9
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tt-flash/default.nix       | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/tt-flash/default.nix

diff --git a/pkgs/development/python-modules/tt-flash/default.nix b/pkgs/development/python-modules/tt-flash/default.nix
new file mode 100644
index 000000000000..f7f9d7a27cca
--- /dev/null
+++ b/pkgs/development/python-modules/tt-flash/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch,
+  setuptools,
+  pyyaml,
+  tabulate,
+  pyluwen,
+  tt-tools-common,
+}:
+buildPythonPackage rec {
+  pname = "tt-flash";
+  version = "3.3.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tenstorrent";
+    repo = "tt-flash";
+    tag = "v${version}";
+    hash = "sha256-edWogH/HZZlGwyiqGbj6vunNxhsCr/+3LzmFgFGzjck=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    tabulate
+    pyyaml
+    pyluwen
+    tt-tools-common
+  ];
+
+  pythonImportsCheck = [ "tt_flash" ];
+  pythonRelaxDeps = [ "pyyaml" ];
+
+  meta = {
+    description = "Tenstorrent Firmware Update Utility";
+    homepage = "https://tenstorrent.com";
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+    license = with lib.licenses; [ asl20 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cd3fa40bea1b..cdf93f6efeb0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18499,6 +18499,8 @@ self: super: with self; {
 
   tsplib95 = callPackage ../development/python-modules/tsplib95 { };
 
+  tt-flash = callPackage ../development/python-modules/tt-flash { };
+
   tt-tools-common = callPackage ../development/python-modules/tt-tools-common { };
 
   ttach = callPackage ../development/python-modules/ttach { };

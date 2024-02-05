From: "Edmund Miller" <git@edmundmiller.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python31{1,2}Packages.trogon: init at 0.5.0
Date: Mon, 05 Feb 2024 14:12:12 +0000
Message-ID: <286496.patch.b9ae6e4e9e14@nixpkgs.nixlore.dev>
In-Reply-To: <286496@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496/commits/b9ae6e4e9e1467b0d1b6c0cf6e4c6054f2cbe55a
X-GitHub-Login: edmundmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trogon/default.nix         | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/trogon/default.nix

diff --git a/pkgs/development/python-modules/trogon/default.nix b/pkgs/development/python-modules/trogon/default.nix
new file mode 100644
index 000000000000..880705ede754
--- /dev/null
+++ b/pkgs/development/python-modules/trogon/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  click,
+  textual,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "trogon";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Textualize";
+    repo = "trogon";
+    rev = "v${version}";
+    hash = "sha256-5FMivnQ/+39MmYUmkAZwtH09FpTYDEDtsdmTrUCLHqY=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    click
+    textual
+  ];
+
+  pythonImportsCheck = [ "trogon" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Easily turn your Click CLI into a powerful terminal application";
+    homepage = "https://github.com/Textualize/trogon";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ edmundmiller ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0a1797c9bc72..a43dedbbff29 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15888,6 +15888,8 @@ self: super: with self; {
 
   trlib = toPythonModule (pkgs.trlib.override { pythonSupport = true; python3Packages = self;});
 
+  trogon = callPackage ../development/python-modules/trogon { };
+
   troposphere = callPackage ../development/python-modules/troposphere { };
 
   trove-classifiers = callPackage ../development/python-modules/trove-classifiers { };

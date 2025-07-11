From: "thattemperature" <2719023332@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Package.tsplib95: init at 0.7.1
Date: Fri, 11 Jul 2025 06:09:23 +0000
Message-ID: <424236.patch.97b958dc9ba9@nixpkgs.nixlore.dev>
In-Reply-To: <424236@nixpkgs.nixlore.dev>
References: <424236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424236/commits/97b958dc9ba9c9acfb1e6b75a2b7a419ca208e3e
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tsplib95/default.nix       | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/tsplib95/default.nix

diff --git a/pkgs/development/python-modules/tsplib95/default.nix b/pkgs/development/python-modules/tsplib95/default.nix
new file mode 100644
index 000000000000..1ac82c47d78e
--- /dev/null
+++ b/pkgs/development/python-modules/tsplib95/default.nix
@@ -0,0 +1,62 @@
+{
+  # Basic
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  # Build system
+  setuptools,
+  # Dependencies
+  click,
+  deprecated,
+  networkx,
+  tabulate,
+  # Test
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "tsplib95";
+  version = "0.7.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rhgrant10";
+    repo = "tsplib95";
+    tag = "v${version}";
+    hash = "sha256-rDKnfuauA9+mlgL6Prfz0uRP2rWxiQruXBj422/6Eak=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    click
+    deprecated
+    networkx
+    tabulate
+  ];
+
+  # Remove deprecated pytest-runner
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "'pytest-runner'," ""
+  '';
+
+  pythonRelaxDeps = [
+    "networkx"
+    "tabulate"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "tsplib95" ];
+
+  meta = {
+    description = "Library for working with TSPLIB 95 files.";
+    homepage = "https://github.com/rhgrant10/tsplib95";
+    mainProgram = "tsplib95";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ thattemperature ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9a5fa59e59dc..b3be2bf644fe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18246,6 +18246,8 @@ self: super: with self; {
 
   tskit = callPackage ../development/python-modules/tskit { };
 
+  tsplib95 = callPackage ../development/python-modules/tsplib95 { };
+
   ttach = callPackage ../development/python-modules/ttach { };
 
   ttfautohint-py = callPackage ../development/python-modules/ttfautohint-py { };

From: "Tom Parker-Shemilt" <palfrey@tevp.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyroaring: init at 1.0.0
Date: Sun, 30 Mar 2025 23:38:27 +0000
Message-ID: <394749.patch.7fd2327ca576@nixpkgs.nixlore.dev>
In-Reply-To: <394749@nixpkgs.nixlore.dev>
References: <394749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394749/commits/7fd2327ca5766203127353094dce67e8216b868f
X-GitHub-Login: palfrey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../python-modules/pyroaring/default.nix      | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyroaring/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b7faaba2d3e9..8107b40d9f27 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7612,6 +7612,12 @@
     github = "hatch01";
     githubId = 42416805;
   };
+  ezibenroc = {
+    email = "tom.cornebize@gmail.com";
+    github = "Ezibenroc";
+    githubId = 8900834;
+    name = "Tom Cornebize";
+  };
   f2k1de = {
     name = "f2k1de";
     email = "hi@f2k1.de";
diff --git a/pkgs/development/python-modules/pyroaring/default.nix b/pkgs/development/python-modules/pyroaring/default.nix
new file mode 100644
index 000000000000..beca3b4397f6
--- /dev/null
+++ b/pkgs/development/python-modules/pyroaring/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+
+  # build-system
+  setuptools,
+  wheel,
+  cython,
+
+  # tests
+  pytest,
+  hypothesis,
+  unittestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pyroaring";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Ezibenroc";
+    repo = "PyRoaringBitMap";
+    tag = version;
+    hash = "sha256-pnANvqyQ5DpG4NWSgWkAkXvSNLO67nfa97nEz3fYf1Y=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+    cython
+  ];
+
+  nativeCheckInputs = [
+    pytest
+    hypothesis
+    unittestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "pyroaring"
+  ];
+
+  meta = {
+    description = "Library for handling efficiently sorted integer sets";
+    homepage = "https://github.com/Ezibenroc/PyRoaringBitMap";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ezibenroc ];
+    mainProgram = "pyroaring";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4e5045f385ab..9c6bdcd268f6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13070,6 +13070,8 @@ self: super: with self; {
 
   pyro5 = callPackage ../development/python-modules/pyro5 { };
 
+  pyroaring = callPackage ../development/python-modules/pyroaring { };
+
   pyrogram = callPackage ../development/python-modules/pyrogram { };
 
   pyroma = callPackage ../development/python-modules/pyroma { };

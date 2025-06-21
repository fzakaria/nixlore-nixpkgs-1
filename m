From: "Jonas Rembser" <jonas.rembser@cern.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.root: add Python package for root
Date: Sat, 21 Jun 2025 10:04:00 +0000
Message-ID: <418688.patch.6d046b620a18@nixpkgs.nixlore.dev>
In-Reply-To: <418688@nixpkgs.nixlore.dev>
References: <418688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418688/commits/6d046b620a189c7a589ae39554f0f5c566ab3cd4
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #241454.
---
 .../python-modules/root/default.nix           | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/root/default.nix

diff --git a/pkgs/development/python-modules/root/default.nix b/pkgs/development/python-modules/root/default.nix
new file mode 100644
index 000000000000..15837bfee25f
--- /dev/null
+++ b/pkgs/development/python-modules/root/default.nix
@@ -0,0 +1,42 @@
+{
+  buildPythonPackage,
+  python,
+  root,
+}:
+
+let
+  unwrapped = root.override { python3 = python; };
+in
+buildPythonPackage rec {
+  # ROOT builds the C++ libraries and CPython extensions in one package and
+  # python versions must never be mixed
+  passthru = {
+    inherit unwrapped;
+  };
+
+  inherit (unwrapped) pname version meta;
+
+  src = null;
+
+  format = "other"; # disables setuptools/pyproject logic
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/${python.sitePackages}
+    rmdir $out/${python.sitePackages}
+    ln -s ${unwrapped}/lib $out/${python.sitePackages}
+  '';
+
+  # Those namespaces are looked up dynamically via ROOTs CPython extension, so
+  # these checks cover the most fragile parts of the package
+  pythonImportsCheck = [
+    "ROOT"
+    "ROOT.Experimental"
+    "ROOT.Math"
+    "ROOT.RooFit"
+    "ROOT.std"
+  ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b091dda03be..6416f2eaa020 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15571,6 +15571,10 @@ self: super: with self; {
 
   roonapi = callPackage ../development/python-modules/roonapi { };
 
+  root = callPackage ../development/python-modules/root {
+    inherit (pkgs) root;
+  };
+
   rope = callPackage ../development/python-modules/rope { };
 
   ropgadget = callPackage ../development/python-modules/ropgadget { };

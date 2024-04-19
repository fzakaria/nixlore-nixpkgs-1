From: "Ksenia Portu" <ksenia.portu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kiui: None -> 0.2.7; varname: None -> 0.13.0; objprint: None -> 0.2.3
Date: Fri, 19 Apr 2024 10:56:05 +0000
Message-ID: <305283.patch.20b9aa9a7b5b@nixpkgs.nixlore.dev>
In-Reply-To: <305283@nixpkgs.nixlore.dev>
References: <305283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305283/commits/20b9aa9a7b5b059ff2bb9d8d8696878816624e3a
X-GitHub-Login: ksenia-portu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kiui/default.nix           | 33 +++++++++++++++++++
 .../python-modules/objprint/default.nix       | 27 +++++++++++++++
 .../python-modules/varname/default.nix        | 25 ++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 ++++
 4 files changed, 91 insertions(+)
 create mode 100644 pkgs/development/python-modules/kiui/default.nix
 create mode 100644 pkgs/development/python-modules/objprint/default.nix
 create mode 100644 pkgs/development/python-modules/varname/default.nix

diff --git a/pkgs/development/python-modules/kiui/default.nix b/pkgs/development/python-modules/kiui/default.nix
new file mode 100644
index 000000000000..6be5ad844a90
--- /dev/null
+++ b/pkgs/development/python-modules/kiui/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage
+, varname
+, lazy-loader
+, objprint
+, setuptools
+, fetchFromGitHub
+}:
+
+buildPythonPackage rec {
+  pname = "kiui";
+  version = "0.2.7";
+  format="pyproject";
+
+  src = fetchFromGitHub {
+    owner = "ashawkey";
+    repo = "kiuikit";
+    rev = "refs/tags/${version}";
+    hash = "sha256-ubxi7Ri+VYG0cCrKtgzAp7g8JG74i3SAo7no7CYjNVk="; # SHA256 hash of the source
+  };
+
+  nativeBuildInputs = [
+    lazy-loader
+    varname
+    objprint
+    setuptools
+  ];
+  meta = with lib; {
+    homepage = https://github.com/ashawkey/kiuikit;
+    description = "A maintained, reusable and trustworthy toolkit for 3D computer vision tasks.";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/development/python-modules/objprint/default.nix b/pkgs/development/python-modules/objprint/default.nix
new file mode 100644
index 000000000000..c92a458cb3ba
--- /dev/null
+++ b/pkgs/development/python-modules/objprint/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildPythonPackage
+, setuptools
+, fetchFromGitHub, fetchgit }:
+
+buildPythonPackage rec {
+  pname = "objprint";
+  version = "0.2.3";
+  format="pyproject";
+  src_repo = fetchgit {
+    url = "https://github.com/gaogaotiantian/objprint.git";
+    rev = "7920c8601e86e97fe05a807d820121bac00471b7";  # Specify the specific commit, tag, or branch
+    sha256 = "sha256-IGYjDdi3JzYk53ITVOhVnm9EDsa+4HXSVtVUE3wQWTo="; # SHA256 hash of the source
+  };
+
+  # Extract the specific subdirectory within the repository
+  propagatedBuildInputs = [
+    setuptools
+  ];
+  src = src_repo;  # Adjust the path to your desired subdirectory
+
+  meta = with lib; {
+    homepage = https://github.com/gaogaotiantian/objprint;
+    description = "A library that can print Python objects in human readable format";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/development/python-modules/varname/default.nix b/pkgs/development/python-modules/varname/default.nix
new file mode 100644
index 000000000000..d8f47563216c
--- /dev/null
+++ b/pkgs/development/python-modules/varname/default.nix
@@ -0,0 +1,25 @@
+{ lib, pkgs, pythonPackages, executing, setuptools-scm }:
+
+pythonPackages.buildPythonPackage rec {
+    pname = "varname";
+    version = "0.13.0";
+    name = "${pname}-${version}";
+
+    src = pythonPackages.fetchPypi {
+      inherit pname version;
+      sha256 = "sha256-ZOkFICn9TUloasZEOp7RgsLBSWhuQqzvaeuqOieBG+s=";
+    };
+
+    propagatedBuildInputs = with pythonPackages; [
+      setuptools-scm
+      executing
+    ];
+
+    doCheck = false;
+
+    meta = with lib; {
+      homepage = https://github.com/pwwang/python-varname;
+      description = "Dark magics about variable names in python.";
+    license = licenses.mit;
+    };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4731c7459fcd..cccaf4c5da81 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6347,6 +6347,8 @@ self: super: with self; {
 
   kitchen = callPackage ../development/python-modules/kitchen { };
 
+  kiui = callPackage ../development/python-modules/kiui { };
+
   kivy = callPackage ../development/python-modules/kivy {
     inherit (pkgs) mesa;
     inherit (pkgs.darwin.apple_sdk.frameworks) Accelerate ApplicationServices AVFoundation;
@@ -8939,6 +8941,8 @@ self: super: with self; {
     graphvizPkgs = pkgs.graphviz;
   };
 
+  objprint = callPackage ../development/python-modules/objprint { };
+
   obspy = callPackage ../development/python-modules/obspy { };
 
   oca-port = callPackage ../development/python-modules/oca-port { };
@@ -16459,6 +16463,8 @@ self: super: with self; {
 
   varint = callPackage ../development/python-modules/varint { };
 
+  varname = callPackage ../development/python-modules/varname { };
+
   vat-moss = callPackage ../development/python-modules/vat-moss { };
 
   vcard = callPackage ../development/python-modules/vcard { };

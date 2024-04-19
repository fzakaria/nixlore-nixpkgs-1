From: "Ksenia Portu" <ksenia.portu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python311Packages.objprint: init 0.2.3
Date: Fri, 19 Apr 2024 15:06:10 +0000
Message-ID: <305326.patch.c3ac49e78f84@nixpkgs.nixlore.dev>
In-Reply-To: <305326@nixpkgs.nixlore.dev>
References: <305326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305326/commits/c3ac49e78f8413bc1d7895901c3edc47b07a7b9f
X-GitHub-Login: ksenia-portu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/objprint/default.nix       | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/objprint/default.nix

diff --git a/pkgs/development/python-modules/objprint/default.nix b/pkgs/development/python-modules/objprint/default.nix
new file mode 100644
index 000000000000..2fe909f91631
--- /dev/null
+++ b/pkgs/development/python-modules/objprint/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildPythonPackage,
+  setuptools,
+  fetchFromGitHub,
+}:
+
+buildPythonPackage rec {
+  pname = "objprint";
+  version = "0.2.3";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "gaogaotiantian";
+    repo = "objprint";
+    rev = "${version}";
+    sha256 = "sha256-IGYjDdi3JzYk53ITVOhVnm9EDsa+4HXSVtVUE3wQWTo=";
+  };
+
+  # Extract the specific subdirectory within the repository
+  propagatedBuildInputs = [ setuptools ];
+
+  meta = with lib; {
+    homepage = "https://github.com/gaogaotiantian/objprint";
+    description = "A library that can print Python objects in human readable format";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4feb90f7960e..fd86bccca1f1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8955,6 +8955,8 @@ self: super: with self; {
     graphvizPkgs = pkgs.graphviz;
   };
 
+  objprint = callPackage ../development/python-modules/objprint { };
+  
   obspy = callPackage ../development/python-modules/obspy { };
 
   oca-port = callPackage ../development/python-modules/oca-port { };

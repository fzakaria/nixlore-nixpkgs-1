From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python312Packages.metaphlan: init at 4.1.0
Date: Mon, 13 May 2024 20:33:51 +0000
Message-ID: <311463.patch.765375b49dc3@nixpkgs.nixlore.dev>
In-Reply-To: <311463@nixpkgs.nixlore.dev>
References: <311463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311463/commits/765375b49dc3e584e0a575315bb4e3f89d29965d
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 .../python-modules/metaphlan/default.nix      | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/metaphlan/default.nix

diff --git a/pkgs/development/python-modules/metaphlan/default.nix b/pkgs/development/python-modules/metaphlan/default.nix
new file mode 100644
index 000000000000..3e0702cf2e0b
--- /dev/null
+++ b/pkgs/development/python-modules/metaphlan/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchurl,
+  biom-format,
+  biopython,
+  dendropy,
+  h5py,
+  hclust2,
+  metaphlan-db,
+  nix-update-script,
+  numpy,
+  pandas,
+  phylophlan,
+  pysam,
+  python,
+  requests,
+  scipy,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "metaphlan";
+  version = "4.1.0";
+
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  src = fetchFromGitHub {
+    owner = "biobakery";
+    repo = "MetaPhlAn";
+    rev = "refs/tags/${version}";
+    hash = "sha256-+7K5gVLRUYSulMDLszlUsKbNLNg57le63wLPtl26D8c=";
+  };
+
+  dependencies = [
+    numpy
+    h5py
+    biom-format
+    biopython
+    hclust2
+    pandas
+    phylophlan
+    scipy
+    requests
+    dendropy
+    pysam
+  ];
+
+  postInstall = lib.optionalString (metaphlan-db != null) ''
+    rm -rf $out/${python.sitePackages}/metaphlan/metaphlan_databases
+    ln -s ${metaphlan-db} $out/${python.sitePackages}/metaphlan/metaphlan_databases
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/biobakery/MetaPhlAn/releases";
+    description = "MetaPhlAn is a computational tool for profiling the composition of microbial communities from metagenomic shotgun sequencing data";
+    downloadPage = "https://pypi.org/project/MetaPhlAn/#files";
+    homepage = "https://github.com/biobakery/MetaPhlAn";
+    license = lib.licenses.mit;
+    mainProgram = "metaphlan";
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eeb86c01df48..d56b774625e9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7777,6 +7777,8 @@ self: super: with self; {
 
   metakernel = callPackage ../development/python-modules/metakernel { };
 
+  metaphlan = callPackage ../development/python-modules/metaphlan { };
+
   metar = callPackage ../development/python-modules/metar { };
 
   metawear = callPackage ../development/python-modules/metawear { };

From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.humann: init at 3.0.0
Date: Sun, 08 Sep 2024 15:38:18 +0000
Message-ID: <340539.patch.a37e8bc5b435@nixpkgs.nixlore.dev>
In-Reply-To: <340539@nixpkgs.nixlore.dev>
References: <340539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340539/commits/a37e8bc5b4353b5e1d3a470af2113e1310eecd9b
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/humann/default.nix         | 66 +++++++++++++++++++
 .../python-modules/humann/tests.nix           | 25 +++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 3 files changed, 95 insertions(+)
 create mode 100644 pkgs/development/python-modules/humann/default.nix
 create mode 100644 pkgs/development/python-modules/humann/tests.nix

diff --git a/pkgs/development/python-modules/humann/default.nix b/pkgs/development/python-modules/humann/default.nix
new file mode 100644
index 000000000000..99a38f70afde
--- /dev/null
+++ b/pkgs/development/python-modules/humann/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  python,
+  buildPythonPackage,
+  callPackage,
+  fetchzip,
+  fetchFromGitHub,
+  setuptools,
+  biom-format,
+  bowtie2,
+  diamond,
+  samtools,
+  humann-db,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "humann";
+  version = "3.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "biobakery";
+    repo = "humann";
+    rev = "refs/tags/${version}";
+    hash = "sha256-EieeZ9nnVCTgm7WZ+mYT99KnB3PtgjiK7HfCjHwNw8g=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ biom-format ];
+
+  postInstall =
+    ''
+      for program in $out/bin/*; do
+        wrapProgram $out/bin/$(basename $program) \
+          --prefix PATH : ${
+            lib.makeBinPath [
+              bowtie2
+              diamond
+              samtools
+            ]
+          }
+      done
+    ''
+    + lib.optionalString (humann-db != null) ''
+      rm -rf $out/${python.sitePackages}/humann/data
+      substituteInPlace $out/${python.sitePackages}/humann/humann.cfg \
+        --replace-fail "data/chocophlan_DEMO" "${humann-db}/nucleotide_database" \
+        --replace-fail "data/uniref_DEMO" "${humann-db}/protein_database" \
+        --replace-fail "data/misc" "${humann-db}/utility_mapping"
+    '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = callPackage ./tests.nix { };
+  };
+
+  meta = {
+    description = "Pipeline for metagenomic functional profiling";
+    homepage = "https://github.com/biobakery/humann";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+    mainProgram = "humann";
+  };
+}
diff --git a/pkgs/development/python-modules/humann/tests.nix b/pkgs/development/python-modules/humann/tests.nix
new file mode 100644
index 000000000000..e1bc71cb2d74
--- /dev/null
+++ b/pkgs/development/python-modules/humann/tests.nix
@@ -0,0 +1,25 @@
+{ runCommand, python3Packages }:
+
+{
+  humann-tests =
+    runCommand "humann-tests" { nativeBuildInputs = with python3Packages; [ humann ]; }
+      ''
+        humann_test --run-functional-tests-tools
+        echo "SUCCESS" > $out
+      '';
+  humann-tests-full =
+    runCommand "humann-tests-full" { nativeBuildInputs = with python3Packages; [ humann ]; }
+      ''
+        humann_test --run-functional-tests-tools --run-functional-tests-end-to-end
+        echo "SUCCESS" > $out
+      '';
+  humann-demos =
+    runCommand "humann-demos" { nativeBuildInputs = with python3Packages; [ humann ]; }
+      ''
+        mkdir -p $out/fasta $out/fastq $out/sam $out/blastm8
+        humann --input ${python3Packages.humann.src}/examples/demo.fasta --output $out/fasta
+        humann --input ${python3Packages.humann.src}/examples/demo.fastq --output $out/fastq
+        humann --input ${python3Packages.humann.src}/examples/demo.sam --output $out/sam
+        humann --input ${python3Packages.humann.src}/examples/demo.m8 --output $out/blastm8
+      '';
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 75add18afc85..2f6ab42db962 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5816,6 +5816,8 @@ self: super: with self; {
 
   humanize = callPackage ../development/python-modules/humanize { };
 
+  humann = callPackage ../development/python-modules/humann { };
+
   human-readable = callPackage ../development/python-modules/human-readable { };
 
   humblewx = callPackage ../development/python-modules/humblewx { };
@@ -7878,6 +7880,8 @@ self: super: with self; {
 
   miniupnpc = callPackage ../development/python-modules/miniupnpc { };
 
+  minpath = callPackage ../development/python-modules/minpath { };
+
   mip = callPackage ../development/python-modules/mip { };
 
   mir-eval = callPackage ../development/python-modules/mir-eval { };

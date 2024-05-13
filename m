From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python312Packages.phylophlan: init at 3.1.1
Date: Mon, 13 May 2024 20:33:49 +0000
Message-ID: <311463.patch.bb2b150a4260@nixpkgs.nixlore.dev>
In-Reply-To: <311463@nixpkgs.nixlore.dev>
References: <311463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311463/commits/bb2b150a42603adc30922368155e2a317d055bf1
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 .../python-modules/phylophlan/default.nix     | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/phylophlan/default.nix

diff --git a/pkgs/development/python-modules/phylophlan/default.nix b/pkgs/development/python-modules/phylophlan/default.nix
new file mode 100644
index 000000000000..ee3b9d9f6fd4
--- /dev/null
+++ b/pkgs/development/python-modules/phylophlan/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  biopython,
+  dendropy,
+  matplotlib,
+  nix-update-script,
+  numpy,
+  pandas,
+  requests,
+  seaborn,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "phylophlan";
+  version = "3.1.1";
+
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  src = fetchFromGitHub {
+    owner = "biobakery";
+    repo = "phylophlan";
+    rev = "refs/tags/${version}";
+    hash = "sha256-KlWKt2tH2lQBh/eQ2Hbcu2gXHEFfmFEc6LrybluxINc=";
+  };
+
+  dependencies = [
+    biopython
+    dendropy
+    matplotlib
+    numpy
+    pandas
+    requests
+    seaborn
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/biobakery/phylophlan/releases";
+    description = "Precise phylogenetic analysis of microbial isolates and genomes from metagenomes";
+    downloadPage = "https://pypi.org/project/PhyloPhlAn/#files";
+    homepage = "https://github.com/biobakery/phylophlan";
+    license = lib.licenses.mit;
+    mainProgram = "phylophlan";
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f9363c7a40e..eeb86c01df48 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9841,6 +9841,8 @@ self: super: with self; {
 
   phonopy = callPackage ../development/python-modules/phonopy { };
 
+  phylophlan = callPackage ../development/python-modules/phylophlan { };
+
   pixcat = callPackage ../development/python-modules/pixcat { };
 
   pinecone-client = callPackage ../development/python-modules/pinecone-client { };

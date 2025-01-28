From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] legal-reference-extraction: init at 0-unstable-2021-01-19
Date: Tue, 28 Jan 2025 22:40:12 +0000
Message-ID: <377634.patch.2533e2cf15ab@nixpkgs.nixlore.dev>
In-Reply-To: <377634@nixpkgs.nixlore.dev>
References: <377634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377634/commits/2533e2cf15aba77cb947edc431ef183f2c542bfe
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../legal-reference-extraction/default.nix    | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/legal-reference-extraction/default.nix

diff --git a/pkgs/development/python-modules/legal-reference-extraction/default.nix b/pkgs/development/python-modules/legal-reference-extraction/default.nix
new file mode 100644
index 000000000000..4b2c0d785389
--- /dev/null
+++ b/pkgs/development/python-modules/legal-reference-extraction/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  nltk,
+}:
+
+buildPythonPackage rec {
+  pname = "legal-reference-extraction";
+  version = "0-unstable-2021-01-19";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "openlegaldata";
+    repo = "legal-reference-extraction";
+    rev = "c862ba02f7ee8bc363ecfebe53ec2b035e4da881";
+    hash = "sha256-NmE0dJD43/94IajxxeQWnnaiTN4M7NNtSoZqLUc4V48=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ nltk ];
+
+  pythonRelaxDeps = [ "nltk" ];
+
+  pythonImportsCheck = [ "refex.extractor" ];
+
+  meta = {
+    description = "legal reference extraction";
+    homepage = "https://github.com/openlegaldata/legal-reference-extraction";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gm6k ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5a8874b6eeb7..ff1f74054354 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7236,6 +7236,8 @@ self: super: with self; {
 
   legacy-cgi = callPackage ../development/python-modules/legacy-cgi { };
 
+  legal-reference-extraction = callPackage ../development/python-modules/legal-reference-extraction { };
+
   leidenalg = callPackage ../development/python-modules/leidenalg {
     igraph-c = pkgs.igraph;
   };

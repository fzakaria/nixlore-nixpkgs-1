From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.phylophlan: init at 3.1.1
Date: Sun, 17 Nov 2024 19:28:04 +0000
Message-ID: <356788.patch.d7c2ac6b16e0@nixpkgs.nixlore.dev>
In-Reply-To: <356788@nixpkgs.nixlore.dev>
References: <356788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356788/commits/d7c2ac6b16e0f215d1ed53bc013ced8b63a79280
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phylophlan/package.nix | 65 ++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/ph/phylophlan/package.nix

diff --git a/pkgs/by-name/ph/phylophlan/package.nix b/pkgs/by-name/ph/phylophlan/package.nix
new file mode 100644
index 000000000000..3cb804a29227
--- /dev/null
+++ b/pkgs/by-name/ph/phylophlan/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  fetchFromGitHub,
+  raxml,
+  mafft,
+  trimal,
+  blast,
+  diamond,
+  python3Packages,
+}:
+let
+  finalAttrs = {
+    pname = "phylophlan";
+    version = "3.1.1";
+    pyproject = true;
+
+    src = fetchFromGitHub {
+      owner = "biobakery";
+      repo = "phylophlan";
+      rev = "refs/tags/${finalAttrs.version}";
+      hash = "sha256-KlWKt2tH2lQBh/eQ2Hbcu2gXHEFfmFEc6LrybluxINc=";
+    };
+
+    build-system = with python3Packages; [ setuptools ];
+
+    # It has no tests
+    doCheck = false;
+
+    dependencies = with python3Packages; [
+      biopython
+      dendropy
+      matplotlib
+      numpy
+      pandas
+      seaborn
+      distutils
+      requests
+    ];
+
+    # Minimum needed external tools
+    # See https://github.com/biobakery/phylophlan/wiki#dependencies
+    propagatedBuildInputs = [
+      raxml
+      mafft
+      trimal
+      blast
+      diamond
+    ];
+
+    postInstall = ''
+      # Not revelant in this context
+      rm -f $out/bin/phylophlan_write_default_configs.sh
+    '';
+
+    meta = {
+      homepage = "https://github.com/biobakery/phylophlan";
+      description = "Precise phylogenetic analysis of microbial isolates and genomes from metagenomes";
+      changelog = "https://github.com/biobakery/phylophlan/releases";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ theobori ];
+      mainProgram = "phylophlan";
+    };
+  };
+in
+python3Packages.buildPythonApplication finalAttrs

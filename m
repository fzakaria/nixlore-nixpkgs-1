From: "Alexis Praga" <alexis@praga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tiddit: init at 3.6.1
Date: Sun, 19 May 2024 21:54:21 +0000
Message-ID: <312995.patch.196f141973be@nixpkgs.nixlore.dev>
In-Reply-To: <312995@nixpkgs.nixlore.dev>
References: <312995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312995/commits/196f141973be2bed412b7e8cc016afb65c2d7254
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Genomic tool to call structural variations.

This packages requires 2 executables,packaging fermi2, bwt2, that are
packaged in the same derivation and added to the path later on.
---
 pkgs/by-name/ro/ropebwt2/package.nix |  4 ++-
 pkgs/by-name/ti/tiddit/package.nix   | 51 ++++++++++++++++++++++++++++
 2 files changed, 54 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ti/tiddit/package.nix

diff --git a/pkgs/by-name/ro/ropebwt2/package.nix b/pkgs/by-name/ro/ropebwt2/package.nix
index c83512b71912..3ef831907e7d 100644
--- a/pkgs/by-name/ro/ropebwt2/package.nix
+++ b/pkgs/by-name/ro/ropebwt2/package.nix
@@ -17,13 +17,15 @@ stdenv.mkDerivation {
   makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
   installPhase = ''
     runHook preInstall
+
     install -Dm755 ropebwt2 -t $out/bin
+
     runHook postInstall
   '';
   meta = {
     homepage = "https://github.com/lh3/ropebwt2";
     description = "Incremental construction of FM-index for DNA sequences";
-    mainProgram = "ropebwwith lib; t2";
+    mainProgram = "ropebwt2";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ apraga ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/ti/tiddit/package.nix b/pkgs/by-name/ti/tiddit/package.nix
new file mode 100644
index 000000000000..4ec1b496360e
--- /dev/null
+++ b/pkgs/by-name/ti/tiddit/package.nix
@@ -0,0 +1,51 @@
+{
+  bwa,
+  lib,
+  fermi2,
+  ropebwt2,
+  fetchFromGitHub,
+  python3Packages,
+}:
+python3Packages.buildPythonApplication rec {
+  name = "tiddit";
+  version = "3.6.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "SciLifeLab";
+    repo = "TIDDIT";
+    rev = "refs/tags/TIDDIT-${version}";
+    hash = "sha256-OeqVQJDw0fmSDWIGab2qtTJCzZxqLY2XzRqaTRuPIdI=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    wheel
+  ];
+
+  dependencies = with python3Packages; [
+    cython
+    joblib
+    numpy
+    pysam
+  ];
+
+  makeWrapperArgs = [
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        bwa
+        fermi2
+        ropebwt2
+      ]
+    }"
+  ];
+
+  meta = {
+    homepage = "https://github.com/SciLifeLab/TIDDIT";
+    description = "Identify chromosomal rearrangements using Mate Pair or Paired End sequencing data";
+    mainProgram = "tiddit";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ apraga ];
+    platforms = lib.platforms.unix;
+  };
+}

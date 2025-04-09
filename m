From: "croots" <38054423+croots@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Clean up test and release note
Date: Wed, 09 Apr 2025 23:58:14 +0000
Message-ID: <397531.patch.86aa036fd8f8@nixpkgs.nixlore.dev>
In-Reply-To: <397531@nixpkgs.nixlore.dev>
References: <397531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397531/commits/86aa036fd8f8f4e2fbcc57f7a379a1e035dfba71
X-GitHub-Login: croots
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |  2 +-
 pkgs/by-name/br/breseq/package.nix            | 19 ++++++++++++++++++-
 2 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index ce28109693ff..db5523d96255 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -49,7 +49,7 @@
 
 - [Bazecor](https://github.com/Dygmalab/Bazecor), the graphical configurator for Dygma Products.
 
-- [breseq](https://github.com/barricklab/breseq), a pipeline for analyzing mutations in microbes from short-read DNA sequencing data.
+- [breseq](https://github.com/barricklab/breseq), a pipeline for analyzing short-read DNA sequencing data for mutations in microbes.
 
 - [Bonsai](https://git.sr.ht/~stacyharper/bonsai), a general-purpose event mapper/state machine primarily used to create complex key shortcuts, and as part of the [SXMO](https://sxmo.org/) desktop environment. Available as [services.bonsaid](#opt-services.bonsaid.enable).
 
diff --git a/pkgs/by-name/br/breseq/package.nix b/pkgs/by-name/br/breseq/package.nix
index 0b2ca29ee4f2..6d453d6748cf 100644
--- a/pkgs/by-name/br/breseq/package.nix
+++ b/pkgs/by-name/br/breseq/package.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub,
+{ stdenv, lib, fetchFromGitHub, callPackage,
 libz,
 autoconf,
 automake,
@@ -36,7 +36,9 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
+    # Copy over binaries
     make install
+    # Make wrappers
     mkdir $out/bin
     touch $out/bin/breseq
     touch $out/bin/gdtools
@@ -44,9 +46,24 @@ stdenv.mkDerivation rec {
     echo -e "#! /usr/bin/bash\n\nexport PATH=$REQUIRED_R/bin:$REQUIRED_BOWTIE/bin:\$PATH\n\nexec $out/unwrapped/bin/gdtools \$@" >> $out/bin/gdtools
     chmod +x $out/bin/breseq
     chmod +x $out/bin/gdtools
+    # Clean up dependency tree
     find $out -type f -exec patchelf --shrink-rpath '{}' \; -exec strip '{}' \; 2>/dev/null
+    # Copy over tests and license
+    cp LICENSE $out/license
+    mkdir $out/tests
+    mkdir $out/tests/data
+    cp tests/data/tmv_plasmid $out/tests/data/tmv_plasmid -r
+    cp tests/data/lambda $out/tests/data/lambda -r
+    cp tests/common.sh $out/tests/common.sh
+    cp tests/tmv_plasmid_circular_deletion $out/tests/tmv_plasmid_circular_deletion -r
+    cp tests/gdtools_compare_1 $out/tests/gdtools_compare_1 -r
   '';
 
+  passthru.tests = {
+    breseq_works = callPackage ./tests/breseq.nix { };
+    gdtools_works = callPackage ./tests/gdtools.nix { };
+  };
+
   meta = with lib; {
     description = "A computational pipeline for finding mutations relative to a reference sequence in short-read DNA re-sequencing data.";
     homepage = "https://github.com/barricklab/breseq";

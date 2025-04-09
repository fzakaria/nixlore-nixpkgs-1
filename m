From: "croots" <38054423+croots@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Fix formatting
Date: Wed, 09 Apr 2025 23:58:15 +0000
Message-ID: <397531.patch.2d3aa8872fd2@nixpkgs.nixlore.dev>
In-Reply-To: <397531@nixpkgs.nixlore.dev>
References: <397531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397531/commits/2d3aa8872fd20007251c946ad2f21fb469d9d185
X-GitHub-Login: croots
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/breseq/package.nix       | 67 +++++++++++++-----------
 pkgs/by-name/br/breseq/tests/breseq.nix  | 45 ++++++++--------
 pkgs/by-name/br/breseq/tests/gdtools.nix | 45 ++++++++--------
 3 files changed, 84 insertions(+), 73 deletions(-)

diff --git a/pkgs/by-name/br/breseq/package.nix b/pkgs/by-name/br/breseq/package.nix
index 6d453d6748cf..534a6b529ae7 100644
--- a/pkgs/by-name/br/breseq/package.nix
+++ b/pkgs/by-name/br/breseq/package.nix
@@ -1,33 +1,35 @@
-{ stdenv, lib, fetchFromGitHub, callPackage,
-libz,
-autoconf,
-automake,
-libtool,
-perl,
-R,
-bowtie2}:
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  callPackage,
+  libz,
+  autoconf,
+  automake,
+  libtool,
+  perl,
+  R,
+  bowtie2,
+}:
 
 stdenv.mkDerivation rec {
-    name = "breseq-${version}";
-    version = "0.39.0";
+  name = "breseq-${version}";
+  version = "0.39.0";
 
-    src = fetchFromGitHub {
-        owner = "barricklab";
-        repo = "breseq";
-        rev = "v${version}";
-        sha256 = "DsDX2oGn7Ex50Wnp1phJjCziCzZIeeZOHriUGJbejsk=";
-    };
-
-    buildInputs = [
-        perl
-        libz
-        autoconf
-        automake
-        libtool
-    ];
+  src = fetchFromGitHub {
+    owner = "barricklab";
+    repo = "breseq";
+    rev = "v${version}";
+    sha256 = "DsDX2oGn7Ex50Wnp1phJjCziCzZIeeZOHriUGJbejsk=";
+  };
 
-  REQUIRED_R = R.outPath;
-  REQUIRED_BOWTIE = bowtie2.outPath;
+  buildInputs = [
+    perl
+    libz
+    autoconf
+    automake
+    libtool
+  ];
 
   buildPhase = ''
     ./bootstrap.sh
@@ -42,13 +44,13 @@ stdenv.mkDerivation rec {
     mkdir $out/bin
     touch $out/bin/breseq
     touch $out/bin/gdtools
-    echo -e "#! /usr/bin/bash\n\nexport PATH=$REQUIRED_R/bin:$REQUIRED_BOWTIE/bin:\$PATH\n\nexec $out/unwrapped/bin/breseq \$@" >> $out/bin/breseq
-    echo -e "#! /usr/bin/bash\n\nexport PATH=$REQUIRED_R/bin:$REQUIRED_BOWTIE/bin:\$PATH\n\nexec $out/unwrapped/bin/gdtools \$@" >> $out/bin/gdtools
+    echo -e "#! /usr/bin/bash\n\nexport PATH=${R.outPath}/bin:${bowtie2.outPath}/bin:\$PATH\n\nexec $out/unwrapped/bin/breseq \$@" >> $out/bin/breseq
+    echo -e "#! /usr/bin/bash\n\nexport PATH=${R.outPath}/bin:${bowtie2.outPath}/bin:\$PATH\n\nexec $out/unwrapped/bin/gdtools \$@" >> $out/bin/gdtools
     chmod +x $out/bin/breseq
     chmod +x $out/bin/gdtools
     # Clean up dependency tree
     find $out -type f -exec patchelf --shrink-rpath '{}' \; -exec strip '{}' \; 2>/dev/null
-    # Copy over tests and license
+    # Copy over tests (incl necessary datasets) and license
     cp LICENSE $out/license
     mkdir $out/tests
     mkdir $out/tests/data
@@ -67,8 +69,11 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "A computational pipeline for finding mutations relative to a reference sequence in short-read DNA re-sequencing data.";
     homepage = "https://github.com/barricklab/breseq";
-    license = with lib.licenses; [ gpl2 gpl3 ];
+    license = with lib.licenses; [
+      gpl2
+      gpl3
+    ];
     maintainers = with maintainers; [ croots ];
     platforms = platforms.all;
-    };
+  };
 }
diff --git a/pkgs/by-name/br/breseq/tests/breseq.nix b/pkgs/by-name/br/breseq/tests/breseq.nix
index 222749b37049..132da8d97829 100644
--- a/pkgs/by-name/br/breseq/tests/breseq.nix
+++ b/pkgs/by-name/br/breseq/tests/breseq.nix
@@ -1,27 +1,30 @@
-{ runCommand, phoronix-test-suite, breseq}:
+{
+  runCommand,
+  phoronix-test-suite,
+  breseq,
+}:
 
 let
   inherit (phoronix-test-suite) pname version;
 in
 
-runCommand "${pname}-tests" { meta.timeout = 60; }
-  ''
-    ${phoronix-test-suite}/bin/phoronix-test-suite enterprise-setup >/dev/null
-    if [[ `${phoronix-test-suite}/bin/phoronix-test-suite version` != *"${version}"*  ]]; then
-      echo "Error: program version does not match package version"
-      exit 1
-    fi
+runCommand "${pname}-tests" { meta.timeout = 60; } ''
+  ${phoronix-test-suite}/bin/phoronix-test-suite enterprise-setup >/dev/null
+  if [[ `${phoronix-test-suite}/bin/phoronix-test-suite version` != *"${version}"*  ]]; then
+    echo "Error: program version does not match package version"
+    exit 1
+  fi
 
-    export TESTBINPREFIX=${breseq}/bin
-    export TESTDIR=$(mktemp -d)
-    trap "rm -rf \"$TESTDIR\"" EXIT
-    cp ${breseq}/tests $TESTDIR/breseqtests -r
-    chmod -R +w $TESTDIR/breseqtests
-    echo "Testing breseq - breseq executable"
-    output=$($TESTDIR/breseqtests/tmv_plasmid_circular_deletion/testcmd.sh 2>&1) || {
-      echo "$output"
-      echo "Error testing breseq - breseq executable"
-      exit 1
-    }
-    touch $out
-  ''
+  export TESTBINPREFIX=${breseq}/bin
+  export TESTDIR=$(mktemp -d)
+  trap "rm -rf \"$TESTDIR\"" EXIT
+  cp ${breseq}/tests $TESTDIR/breseqtests -r
+  chmod -R +w $TESTDIR/breseqtests
+  echo "Testing breseq - breseq executable"
+  output=$($TESTDIR/breseqtests/tmv_plasmid_circular_deletion/testcmd.sh 2>&1) || {
+    echo "$output"
+    echo "Error testing breseq - breseq executable"
+    exit 1
+  }
+  touch $out
+''
diff --git a/pkgs/by-name/br/breseq/tests/gdtools.nix b/pkgs/by-name/br/breseq/tests/gdtools.nix
index fe2a633ba1c9..45ee10c949a0 100644
--- a/pkgs/by-name/br/breseq/tests/gdtools.nix
+++ b/pkgs/by-name/br/breseq/tests/gdtools.nix
@@ -1,27 +1,30 @@
-{ runCommand, phoronix-test-suite, breseq}:
+{
+  runCommand,
+  phoronix-test-suite,
+  breseq,
+}:
 
 let
   inherit (phoronix-test-suite) pname version;
 in
 
-runCommand "${pname}-tests" { meta.timeout = 60; }
-  ''
-    ${phoronix-test-suite}/bin/phoronix-test-suite enterprise-setup >/dev/null
-    if [[ `${phoronix-test-suite}/bin/phoronix-test-suite version` != *"${version}"*  ]]; then
-      echo "Error: program version does not match package version"
-      exit 1
-    fi
+runCommand "${pname}-tests" { meta.timeout = 60; } ''
+  ${phoronix-test-suite}/bin/phoronix-test-suite enterprise-setup >/dev/null
+  if [[ `${phoronix-test-suite}/bin/phoronix-test-suite version` != *"${version}"*  ]]; then
+    echo "Error: program version does not match package version"
+    exit 1
+  fi
 
-    export TESTBINPREFIX=${breseq}/bin
-    export TESTDIR=$(mktemp -d)
-    trap "rm -rf \"$TESTDIR\"" EXIT
-    cp ${breseq}/tests $TESTDIR/breseqtests -r
-    chmod -R +w $TESTDIR/breseqtests
-    echo "Testing breseq - gdtools executable"
-    output=$($TESTDIR/breseqtests/gdtools_compare_1/testcmd.sh 2>&1) || {
-      echo "$output"
-      echo "Error testing breseq - gdtools executable"
-      exit 1
-    }
-    touch $out
-  ''
+  export TESTBINPREFIX=${breseq}/bin
+  export TESTDIR=$(mktemp -d)
+  trap "rm -rf \"$TESTDIR\"" EXIT
+  cp ${breseq}/tests $TESTDIR/breseqtests -r
+  chmod -R +w $TESTDIR/breseqtests
+  echo "Testing breseq - gdtools executable"
+  output=$($TESTDIR/breseqtests/gdtools_compare_1/testcmd.sh 2>&1) || {
+    echo "$output"
+    echo "Error testing breseq - gdtools executable"
+    exit 1
+  }
+  touch $out
+''

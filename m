From: "croots" <38054423+croots@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Add tests
Date: Wed, 09 Apr 2025 23:58:13 +0000
Message-ID: <397531.patch.bf50e105f4a9@nixpkgs.nixlore.dev>
In-Reply-To: <397531@nixpkgs.nixlore.dev>
References: <397531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397531/commits/bf50e105f4a934eda4bf49857b8a71570bec968d
X-GitHub-Login: croots
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/breseq/tests/breseq.nix  | 27 ++++++++++++++++++++++++
 pkgs/by-name/br/breseq/tests/gdtools.nix | 27 ++++++++++++++++++++++++
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/br/breseq/tests/breseq.nix
 create mode 100644 pkgs/by-name/br/breseq/tests/gdtools.nix

diff --git a/pkgs/by-name/br/breseq/tests/breseq.nix b/pkgs/by-name/br/breseq/tests/breseq.nix
new file mode 100644
index 000000000000..222749b37049
--- /dev/null
+++ b/pkgs/by-name/br/breseq/tests/breseq.nix
@@ -0,0 +1,27 @@
+{ runCommand, phoronix-test-suite, breseq}:
+
+let
+  inherit (phoronix-test-suite) pname version;
+in
+
+runCommand "${pname}-tests" { meta.timeout = 60; }
+  ''
+    ${phoronix-test-suite}/bin/phoronix-test-suite enterprise-setup >/dev/null
+    if [[ `${phoronix-test-suite}/bin/phoronix-test-suite version` != *"${version}"*  ]]; then
+      echo "Error: program version does not match package version"
+      exit 1
+    fi
+
+    export TESTBINPREFIX=${breseq}/bin
+    export TESTDIR=$(mktemp -d)
+    trap "rm -rf \"$TESTDIR\"" EXIT
+    cp ${breseq}/tests $TESTDIR/breseqtests -r
+    chmod -R +w $TESTDIR/breseqtests
+    echo "Testing breseq - breseq executable"
+    output=$($TESTDIR/breseqtests/tmv_plasmid_circular_deletion/testcmd.sh 2>&1) || {
+      echo "$output"
+      echo "Error testing breseq - breseq executable"
+      exit 1
+    }
+    touch $out
+  ''
diff --git a/pkgs/by-name/br/breseq/tests/gdtools.nix b/pkgs/by-name/br/breseq/tests/gdtools.nix
new file mode 100644
index 000000000000..fe2a633ba1c9
--- /dev/null
+++ b/pkgs/by-name/br/breseq/tests/gdtools.nix
@@ -0,0 +1,27 @@
+{ runCommand, phoronix-test-suite, breseq}:
+
+let
+  inherit (phoronix-test-suite) pname version;
+in
+
+runCommand "${pname}-tests" { meta.timeout = 60; }
+  ''
+    ${phoronix-test-suite}/bin/phoronix-test-suite enterprise-setup >/dev/null
+    if [[ `${phoronix-test-suite}/bin/phoronix-test-suite version` != *"${version}"*  ]]; then
+      echo "Error: program version does not match package version"
+      exit 1
+    fi
+
+    export TESTBINPREFIX=${breseq}/bin
+    export TESTDIR=$(mktemp -d)
+    trap "rm -rf \"$TESTDIR\"" EXIT
+    cp ${breseq}/tests $TESTDIR/breseqtests -r
+    chmod -R +w $TESTDIR/breseqtests
+    echo "Testing breseq - gdtools executable"
+    output=$($TESTDIR/breseqtests/gdtools_compare_1/testcmd.sh 2>&1) || {
+      echo "$output"
+      echo "Error testing breseq - gdtools executable"
+      exit 1
+    }
+    touch $out
+  ''

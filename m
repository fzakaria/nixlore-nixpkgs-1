From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/28] Revert test-with-nix.nix back to original state.
Date: Wed, 27 Mar 2024 04:33:11 +0000
Message-ID: <299409.patch.ab3707a7ff56@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409/commits/ab3707a7ff56e968b4dcb98ab5297714235d0efd
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/test-with-nix.nix | 123 ++++++++++++++++++------------------
 1 file changed, 60 insertions(+), 63 deletions(-)

diff --git a/lib/tests/test-with-nix.nix b/lib/tests/test-with-nix.nix
index df427181e7a2..9d66b91cab42 100644
--- a/lib/tests/test-with-nix.nix
+++ b/lib/tests/test-with-nix.nix
@@ -1,12 +1,12 @@
 /**
-  Instantiate the library tests for a given Nix version.
-
-  IMPORTANT:
-  This is used by the github.com/NixOS/nix CI.
-
-  Try not to change the interface of this file, or if you need to, ping the
-  Nix maintainers for help. Thank you!
-*/
+ * Instantiate the library tests for a given Nix version.
+ *
+ * IMPORTANT:
+ * This is used by the github.com/NixOS/nix CI.
+ *
+ * Try not to change the interface of this file, or if you need to, ping the
+ * Nix maintainers for help. Thank you!
+ */
 {
   pkgs,
   lib,
@@ -14,66 +14,63 @@
   nix,
 }:
 
-pkgs.runCommand "nixpkgs-lib-tests-nix-${nix.version}"
-  {
-    buildInputs = [
-      (import ./check-eval.nix)
-      (import ./maintainers.nix {
-        inherit pkgs;
-        lib = import ../.;
-      })
-      (import ./teams.nix {
-        inherit pkgs;
-        lib = import ../.;
-      })
-      (import ../path/tests { inherit pkgs; })
-    ];
-    nativeBuildInputs = [
-      nix
-      pkgs.gitMinimal
-    ] ++ lib.optional pkgs.stdenv.isLinux pkgs.inotify-tools;
-    strictDeps = true;
-  }
-  ''
-    datadir="${nix}/share"
-    export TEST_ROOT=$(pwd)/test-tmp
-    export HOME=$(mktemp -d)
-    export NIX_BUILD_HOOK=
-    export NIX_CONF_DIR=$TEST_ROOT/etc
-    export NIX_LOCALSTATE_DIR=$TEST_ROOT/var
-    export NIX_LOG_DIR=$TEST_ROOT/var/log/nix
-    export NIX_STATE_DIR=$TEST_ROOT/var/nix
-    export NIX_STORE_DIR=$TEST_ROOT/store
-    export PAGER=cat
-    cacheDir=$TEST_ROOT/binary-cache
+pkgs.runCommand "nixpkgs-lib-tests-nix-${nix.version}" {
+  buildInputs = [
+    (import ./check-eval.nix)
+    (import ./maintainers.nix {
+      inherit pkgs;
+      lib = import ../.;
+    })
+    (import ./teams.nix {
+      inherit pkgs;
+      lib = import ../.;
+    })
+    (import ../path/tests {
+      inherit pkgs;
+    })
+  ];
+  nativeBuildInputs = [
+    nix
+    pkgs.gitMinimal
+  ] ++ lib.optional pkgs.stdenv.isLinux pkgs.inotify-tools;
+  strictDeps = true;
+} ''
+  datadir="${nix}/share"
+  export TEST_ROOT=$(pwd)/test-tmp
+  export HOME=$(mktemp -d)
+  export NIX_BUILD_HOOK=
+  export NIX_CONF_DIR=$TEST_ROOT/etc
+  export NIX_LOCALSTATE_DIR=$TEST_ROOT/var
+  export NIX_LOG_DIR=$TEST_ROOT/var/log/nix
+  export NIX_STATE_DIR=$TEST_ROOT/var/nix
+  export NIX_STORE_DIR=$TEST_ROOT/store
+  export PAGER=cat
+  cacheDir=$TEST_ROOT/binary-cache
 
-    nix-store --init
+  nix-store --init
 
-    cp -r ${../.} lib
-    echo "Running lib/tests/modules.sh"
-    bash lib/tests/modules.sh
+  cp -r ${../.} lib
+  echo "Running lib/tests/modules.sh"
+  bash lib/tests/modules.sh
 
-    echo "Checking lib.version"
-    nix-instantiate lib -A version --eval || {
-      echo "lib.version does not evaluate when lib is isolated from the rest of the nixpkgs tree"
-      exit 1
-    }
-
-    echo "Running lib/tests/filesystem.sh"
-    TEST_LIB=$PWD/lib bash lib/tests/filesystem.sh
+  echo "Checking lib.version"
+  nix-instantiate lib -A version --eval || {
+    echo "lib.version does not evaluate when lib is isolated from the rest of the nixpkgs tree"
+    exit 1
+  }
 
-    echo "Running lib/tests/sources.sh"
-    TEST_LIB=$PWD/lib bash lib/tests/sources.sh
+  echo "Running lib/tests/filesystem.sh"
+  TEST_LIB=$PWD/lib bash lib/tests/filesystem.sh
 
-    echo "Running lib/fileset/tests.sh"
-    TEST_LIB=$PWD/lib bash lib/fileset/tests.sh
+  echo "Running lib/tests/sources.sh"
+  TEST_LIB=$PWD/lib bash lib/tests/sources.sh
 
-    echo "Running lib/network/tests.sh"
-    TEST_LIB=$PWD/lib bash lib/network/tests.sh
+  echo "Running lib/fileset/tests.sh"
+  TEST_LIB=$PWD/lib bash lib/fileset/tests.sh
 
-    echo "Running lib/tests/systems.nix"
-    [[ $(nix-instantiate --eval --strict lib/tests/systems.nix | tee /dev/stderr) == '[ ]' ]];
+  echo "Running lib/tests/systems.nix"
+  [[ $(nix-instantiate --eval --strict lib/tests/systems.nix | tee /dev/stderr) == '[ ]' ]];
 
-    mkdir $out
-    echo success > $out/${nix.version}
-  ''
+  mkdir $out
+  echo success > $out/${nix.version}
+''

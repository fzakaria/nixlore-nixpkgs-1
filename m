From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] memcachedTestHook: init
Date: Thu, 21 Nov 2024 12:04:31 +0000
Message-ID: <357879.patch.74c386d399b8@nixpkgs.nixlore.dev>
In-Reply-To: <357879@nixpkgs.nixlore.dev>
References: <357879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357879/commits/74c386d399b8e7dce3b203ac06d6e596d097e5c4
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/memcached-test-hook.section.md      | 53 +++++++++++++++++++
 .../memcachedTestHook/memcached-test-hook.sh  | 27 ++++++++++
 pkgs/by-name/me/memcachedTestHook/package.nix | 18 +++++++
 pkgs/by-name/me/memcachedTestHook/test.nix    | 41 ++++++++++++++
 4 files changed, 139 insertions(+)
 create mode 100644 doc/hooks/memcached-test-hook.section.md
 create mode 100644 pkgs/by-name/me/memcachedTestHook/memcached-test-hook.sh
 create mode 100644 pkgs/by-name/me/memcachedTestHook/package.nix
 create mode 100644 pkgs/by-name/me/memcachedTestHook/test.nix

diff --git a/doc/hooks/memcached-test-hook.section.md b/doc/hooks/memcached-test-hook.section.md
new file mode 100644
index 000000000000..6820cec20a1c
--- /dev/null
+++ b/doc/hooks/memcached-test-hook.section.md
@@ -0,0 +1,53 @@
+
+# `memcachedTestHook` {#sec-memcachedTestHook}
+
+This hook starts a Memcached server during `checkPhase`. Example:
+
+```nix
+{
+  stdenv,
+  memcachedTestHook,
+}:
+stdenv.mkDerivation {
+
+  # ...
+
+  nativeCheckInputs = [
+    memcachedTestHook
+  ];
+}
+```
+
+If you use a custom `checkPhase`, remember to add the `runHook` calls:
+```nix
+  checkPhase ''
+    runHook preCheck
+
+    # ... your tests
+
+    runHook postCheck
+  ''
+```
+
+## Variables {#sec-memcachedTestHook-variables}
+
+Bash-only variables:
+
+ - `memcachedTestPort`: Port to use by Memcached. Defaults to `11211`
+
+Example usage:
+
+```nix
+{ stdenv, memcachedTestHook }:
+stdenv.mkDerivation {
+
+  # ...
+
+  nativeCheckInputs = [
+    memcachedTestHook
+  ];
+
+  preCheck = ''
+    memcachedTestPort=1234
+  ''
+}
diff --git a/pkgs/by-name/me/memcachedTestHook/memcached-test-hook.sh b/pkgs/by-name/me/memcachedTestHook/memcached-test-hook.sh
new file mode 100644
index 000000000000..aa49e5066721
--- /dev/null
+++ b/pkgs/by-name/me/memcachedTestHook/memcached-test-hook.sh
@@ -0,0 +1,27 @@
+preCheckHooks+=('memcachedStart')
+postCheckHooks+=('memcachedStop')
+
+
+memcachedStart() {
+  if [[ "${memcachedTestPort:-}" == "" ]]; then
+    memcachedTestPort=11211
+  fi
+
+  echo 'starting memcached'
+
+  # Note about Darwin: unless the output is redirected, the parent process becomes launchd instead of bash.
+  # This would leave the memcached process running in case of a test failure (the postCheckHook would not be executed),
+  # hanging the Nix build forever.
+  @memcached@ -p "$memcachedTestPort" >/dev/null 2>&1 &
+  MEMCACHED_PID=$!
+
+  echo 'waiting for memcached to be ready'
+  while ! (echo 'quit' | @nc@ localhost "$memcachedTestPort") ; do
+    sleep 1
+  done
+}
+
+memcachedStop() {
+  echo 'stopping memcached'
+  kill "$MEMCACHED_PID"
+}
diff --git a/pkgs/by-name/me/memcachedTestHook/package.nix b/pkgs/by-name/me/memcachedTestHook/package.nix
new file mode 100644
index 000000000000..6635b36a35e6
--- /dev/null
+++ b/pkgs/by-name/me/memcachedTestHook/package.nix
@@ -0,0 +1,18 @@
+{
+  callPackage,
+  makeSetupHook,
+  lib,
+  memcached,
+  netcat,
+}:
+
+makeSetupHook {
+  name = "memcached-test-hook";
+  substitutions = {
+    memcached = lib.getExe memcached;
+    nc = lib.getExe netcat;
+  };
+  passthru.tests = {
+    simple = callPackage ./test.nix { };
+  };
+} ./memcached-test-hook.sh
diff --git a/pkgs/by-name/me/memcachedTestHook/test.nix b/pkgs/by-name/me/memcachedTestHook/test.nix
new file mode 100644
index 000000000000..8be860b2aaa7
--- /dev/null
+++ b/pkgs/by-name/me/memcachedTestHook/test.nix
@@ -0,0 +1,41 @@
+{
+  memcachedTestHook,
+  netcat,
+  stdenv,
+}:
+
+stdenv.mkDerivation {
+  name = "memcached-test-hook-test";
+
+  nativeCheckInputs = [
+    memcachedTestHook
+    netcat
+  ];
+
+  dontUnpack = true;
+  doCheck = true;
+
+  preCheck = ''
+    memcachedTestPort=11212
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+
+    echo "running test"
+    if echo -e "stats\nquit" | nc localhost $memcachedTestPort; then
+      echo "connected to memcached"
+      TEST_RAN=1
+    fi
+
+    runHook postCheck
+  '';
+
+  __darwinAllowLocalNetworking = true;
+
+  installPhase = ''
+    [[ $TEST_RAN == 1 ]]
+    echo "test passed"
+    touch $out
+  '';
+}

From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] makeBinaryWrapper: add support for windows
Date: Mon, 14 Oct 2024 00:56:54 +0000
Message-ID: <348390.patch.1a7c0002c89a@nixpkgs.nixlore.dev>
In-Reply-To: <348390@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390/commits/1a7c0002c89afe08c63beda24979eb249e40be6e
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../makeBinaryWrapper/make-binary-wrapper.sh  | 25 +++++++++++++++++++
 pkgs/by-name/ma/makeBinaryWrapper/package.nix | 15 ++++++++++-
 2 files changed, 39 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh b/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
index 3948342a36fc..11bb2a0bf568 100644
--- a/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
+++ b/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
@@ -194,6 +194,31 @@ makeCWrapper() {
     [ -z "$uses_stdio" ]    || printf '%s\n' "#include <stdio.h>"
     [ -z "$uses_string" ]   || printf '%s\n' "#include <string.h>"
     [ -z "$uses_assert_success" ] || printf '\n%s\n' "#define assert_success(e) do { if ((e) < 0) { perror(#e); abort(); } } while (0)"
+    printf '%s' '
+#ifdef _WIN32
+#include <windows.h>
+
+int setenv(const char *name, const char *value, int overwrite) {
+    if (!name || !*name || strchr(name, '\''='\'')) {
+        return -1;
+    }
+
+    if (!overwrite && GetEnvironmentVariable(name, NULL, 0)) {
+        return 0;
+    }
+
+    if (SetEnvironmentVariable(name, value) == 0) {
+        return -1;
+    }
+
+    return 0;
+}
+
+int unsetenv(const char *name) {
+    return setenv(name, NULL, 1);
+}
+#endif
+'
     [ -z "$uses_prefix" ] || printf '\n%s\n' "$(setEnvPrefixFn)"
     [ -z "$uses_suffix" ] || printf '\n%s\n' "$(setEnvSuffixFn)"
     [ -z "$resolve_argv0" ] || printf '\n%s\n' "$(resolveArgv0Fn)"
diff --git a/pkgs/by-name/ma/makeBinaryWrapper/package.nix b/pkgs/by-name/ma/makeBinaryWrapper/package.nix
index 3ee645ad91f8..762b57ee3757 100644
--- a/pkgs/by-name/ma/makeBinaryWrapper/package.nix
+++ b/pkgs/by-name/ma/makeBinaryWrapper/package.nix
@@ -1,11 +1,24 @@
 {
+  stdenv,
   targetPackages,
   lib,
   makeSetupHook,
   dieHook,
   writeShellScript,
   tests,
-  cc ? targetPackages.stdenv.cc,
+  cc ?
+    if (stdenv.targetPlatform.isMinGW) then
+      targetPackages.stdenv.cc.override (old: {
+        cc = old.cc.override {
+          threadsCross = {
+            # Disable threading on mingw so we don't have to ship mcfgthreads
+            model = "single";
+            package = null;
+          };
+        };
+      })
+    else
+      targetPackages.stdenv.cc,
   sanitizers ? [ ],
 }:
 

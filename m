From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bazel_7: rename: nix-hacks.patch -> nix-build-bazel-package-hacks.patch
Date: Sun, 17 Nov 2024 20:36:46 +0000
Message-ID: <356802.patch.cf6b15f6d4ce@nixpkgs.nixlore.dev>
In-Reply-To: <356802@nixpkgs.nixlore.dev>
References: <356802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356802/commits/cf6b15f6d4ce78e6404bd2be2448f5b66283233f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fb2deacbba4617c7270df8acfb97a7579e44387d)
---
 .../build-managers/bazel/bazel_7/default.nix  |  3 +-
 .../nix-build-bazel-package-hacks.patch       | 46 +++++++++++++++++++
 .../bazel/bazel_7/nix-hacks.patch             | 46 -------------------
 3 files changed, 48 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/nix-build-bazel-package-hacks.patch
 delete mode 100644 pkgs/development/tools/build-managers/bazel/bazel_7/nix-hacks.patch

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
index cd049996c7ba..aa29308798c3 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
@@ -44,6 +44,7 @@
   # Allow to independently override the jdks used to build and run respectively
   buildJdk,
   runJdk,
+  # Toggle for hacks for running bazel under buildBazelPackage:
   # Always assume all markers valid (this is needed because we remove markers; they are non-deterministic).
   # Also, don't clean up environment variables (so that NIX_ environment variables are passed to compilers).
   enableNixHacks ? false,
@@ -392,7 +393,7 @@ stdenv.mkDerivation rec {
       })
     ]
     # See enableNixHacks argument above.
-    ++ lib.optional enableNixHacks ./nix-hacks.patch;
+    ++ lib.optional enableNixHacks ./nix-build-bazel-package-hacks.patch;
 
   postPatch =
     let
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/nix-build-bazel-package-hacks.patch b/pkgs/development/tools/build-managers/bazel/bazel_7/nix-build-bazel-package-hacks.patch
new file mode 100644
index 000000000000..28fe172f3e5c
--- /dev/null
+++ b/pkgs/development/tools/build-managers/bazel/bazel_7/nix-build-bazel-package-hacks.patch
@@ -0,0 +1,46 @@
+diff --git a/src/main/java/com/google/devtools/build/lib/rules/repository/RepositoryDelegatorFunction.java b/src/main/java/com/google/devtools/build/lib/rules/repository/RepositoryDelegatorFunction.java
+index 53e6494656..22261cd268 100644
+--- a/src/main/java/com/google/devtools/build/lib/rules/repository/RepositoryDelegatorFunction.java
++++ b/src/main/java/com/google/devtools/build/lib/rules/repository/RepositoryDelegatorFunction.java
+@@ -55,6 +55,7 @@ import com.google.devtools.build.skyframe.SkyFunctionException.Transience;
+ import com.google.devtools.build.skyframe.SkyKey;
+ import com.google.devtools.build.skyframe.SkyValue;
+ import java.io.IOException;
++import java.util.Collections;
+ import java.util.Map;
+ import java.util.Optional;
+ import java.util.TreeMap;
+@@ -193,16 +194,11 @@ public final class RepositoryDelegatorFunction implements SkyFunction {
+       }
+ 
+       if (shouldUseCachedRepos(env, handler, repoRoot, rule)) {
+-        // Make sure marker file is up-to-date; correctly describes the current repository state
+-        byte[] markerHash = digestWriter.areRepositoryAndMarkerFileConsistent(handler, env);
+-        if (env.valuesMissing()) {
+-          return null;
+-        }
+-        if (markerHash != null) { // repo exist & up-to-date
++        {
++          // Nix hack: Always consider cached dirs as up-to-date
+           return RepositoryDirectoryValue.builder()
+               .setPath(repoRoot)
+-              .setDigest(markerHash)
+-              .setExcludeFromVendoring(excludeRepoFromVendoring)
++              .setDigest(digestWriter.writeMarkerFile(Collections.emptyMap()))
+               .build();
+         }
+       }
+
+
+diff --git a/src/main/java/com/google/devtools/build/lib/shell/JavaSubprocessFactory.java b/src/main/java/com/google/devtools/build/lib/shell/JavaSubprocessFactory.java
+index 649647c5f2..64d05b530c 100644
+--- a/src/main/java/com/google/devtools/build/lib/shell/JavaSubprocessFactory.java
++++ b/src/main/java/com/google/devtools/build/lib/shell/JavaSubprocessFactory.java
+@@ -165,7 +165,6 @@ public class JavaSubprocessFactory implements SubprocessFactory {
+     }
+     builder.command(argv);
+     if (params.getEnv() != null) {
+-      builder.environment().clear();
+       builder.environment().putAll(params.getEnv());
+     }
+ 
diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/nix-hacks.patch b/pkgs/development/tools/build-managers/bazel/bazel_7/nix-hacks.patch
deleted file mode 100644
index 28fe172f3e5c..000000000000
--- a/pkgs/development/tools/build-managers/bazel/bazel_7/nix-hacks.patch
+++ /dev/null
@@ -1,46 +0,0 @@
-diff --git a/src/main/java/com/google/devtools/build/lib/rules/repository/RepositoryDelegatorFunction.java b/src/main/java/com/google/devtools/build/lib/rules/repository/RepositoryDelegatorFunction.java
-index 53e6494656..22261cd268 100644
---- a/src/main/java/com/google/devtools/build/lib/rules/repository/RepositoryDelegatorFunction.java
-+++ b/src/main/java/com/google/devtools/build/lib/rules/repository/RepositoryDelegatorFunction.java
-@@ -55,6 +55,7 @@ import com.google.devtools.build.skyframe.SkyFunctionException.Transience;
- import com.google.devtools.build.skyframe.SkyKey;
- import com.google.devtools.build.skyframe.SkyValue;
- import java.io.IOException;
-+import java.util.Collections;
- import java.util.Map;
- import java.util.Optional;
- import java.util.TreeMap;
-@@ -193,16 +194,11 @@ public final class RepositoryDelegatorFunction implements SkyFunction {
-       }
- 
-       if (shouldUseCachedRepos(env, handler, repoRoot, rule)) {
--        // Make sure marker file is up-to-date; correctly describes the current repository state
--        byte[] markerHash = digestWriter.areRepositoryAndMarkerFileConsistent(handler, env);
--        if (env.valuesMissing()) {
--          return null;
--        }
--        if (markerHash != null) { // repo exist & up-to-date
-+        {
-+          // Nix hack: Always consider cached dirs as up-to-date
-           return RepositoryDirectoryValue.builder()
-               .setPath(repoRoot)
--              .setDigest(markerHash)
--              .setExcludeFromVendoring(excludeRepoFromVendoring)
-+              .setDigest(digestWriter.writeMarkerFile(Collections.emptyMap()))
-               .build();
-         }
-       }
-
-
-diff --git a/src/main/java/com/google/devtools/build/lib/shell/JavaSubprocessFactory.java b/src/main/java/com/google/devtools/build/lib/shell/JavaSubprocessFactory.java
-index 649647c5f2..64d05b530c 100644
---- a/src/main/java/com/google/devtools/build/lib/shell/JavaSubprocessFactory.java
-+++ b/src/main/java/com/google/devtools/build/lib/shell/JavaSubprocessFactory.java
-@@ -165,7 +165,6 @@ public class JavaSubprocessFactory implements SubprocessFactory {
-     }
-     builder.command(argv);
-     if (params.getEnv() != null) {
--      builder.environment().clear();
-       builder.environment().putAll(params.getEnv());
-     }
- 

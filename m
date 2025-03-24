From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvm: fix nondeterministic hang
Date: Mon, 24 Mar 2025 08:10:47 +0000
Message-ID: <392651.patch.b2be4d482b24@nixpkgs.nixlore.dev>
In-Reply-To: <392651@nixpkgs.nixlore.dev>
References: <392651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392651/commits/b2be4d482b24e97797c487f8885d2f29d73b5e53
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llvm/17/llvm/llvm-exegesis-timeout.patch  | 27 +++++++++++++++++++
 .../compilers/llvm/common/llvm/default.nix    |  4 +++
 .../compilers/llvm/common/patches.nix         |  6 +++++
 3 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/compilers/llvm/17/llvm/llvm-exegesis-timeout.patch

diff --git a/pkgs/development/compilers/llvm/17/llvm/llvm-exegesis-timeout.patch b/pkgs/development/compilers/llvm/17/llvm/llvm-exegesis-timeout.patch
new file mode 100644
index 000000000000..081fcaf8118a
--- /dev/null
+++ b/pkgs/development/compilers/llvm/17/llvm/llvm-exegesis-timeout.patch
@@ -0,0 +1,27 @@
+From 705ba309ccebb0f505107a83542ff13d555008e0 Mon Sep 17 00:00:00 2001
+From: Stephen Huan <stephen.huan@cgdct.moe>
+Date: Mon, 24 Mar 2025 21:35:42 -0400
+Subject: [PATCH] [llvm-exegesis] Timeout if subprocess executor hangs
+
+The call to llvm_exegesis_exe nondeterministically hangs, causing
+llvm's tests to block. Introduce a timeout when this happens.
+---
+ llvm/test/tools/llvm-exegesis/lit.local.cfg | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/llvm/test/tools/llvm-exegesis/lit.local.cfg b/llvm/test/tools/llvm-exegesis/lit.local.cfg
+index a51a2d73442fa..8b7c13f5eb1b6 100644
+--- a/test/tools/llvm-exegesis/lit.local.cfg
++++ b/test/tools/llvm-exegesis/lit.local.cfg
+@@ -24,9 +24,10 @@ def can_use_perf_counters(mode, extra_options=[]):
+             + extra_options,
+             stdout=subprocess.DEVNULL,
+             stderr=subprocess.DEVNULL,
++            timeout=1,
+         )
+         return return_code == 0
+-    except OSError:
++    except (OSError, subprocess.TimeoutExpired):
+         print("could not exec llvm-exegesis")
+         return False
+ 
diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 09f335244d68..0b61d99ad3eb 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -166,6 +166,10 @@ stdenv.mkDerivation (
         # on macOS (nothing about this _seems_ nix specific)..
         (getVersionFile "llvm/lit-shell-script-runner-set-dyld-library-path.patch")
       ]
+      # Fix tests nondeterministically hanging: https://github.com/llvm/llvm-project/pull/132861
+      ++ lib.optional (lib.versionAtLeast release_version "17") (
+        getVersionFile "llvm/llvm-exegesis-timeout.patch"
+      )
       ++
         lib.optional (lib.versionOlder release_version "19")
           # Add missing include headers to build against gcc-15:
diff --git a/pkgs/development/compilers/llvm/common/patches.nix b/pkgs/development/compilers/llvm/common/patches.nix
index b97f8af6eae2..10c2c481f09e 100644
--- a/pkgs/development/compilers/llvm/common/patches.nix
+++ b/pkgs/development/compilers/llvm/common/patches.nix
@@ -45,6 +45,12 @@
       path = ../18;
     }
   ];
+  "llvm/llvm-exegesis-timeout.patch" = [
+    {
+      after = "17";
+      path = ../17;
+    }
+  ];
   "llvm/llvm-lit-cfg-add-libs-to-dylib-path.patch" = [
     {
       path = ../18;

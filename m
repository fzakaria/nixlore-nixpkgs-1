From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] triton-llvm: fix nondeterministic hang
Date: Mon, 24 Mar 2025 08:10:48 +0000
Message-ID: <392651.patch.f70e4e56f4c5@nixpkgs.nixlore.dev>
In-Reply-To: <392651@nixpkgs.nixlore.dev>
References: <392651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392651/commits/f70e4e56f4c508cf43f99c7a99ade7d725105be0
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../triton-llvm/llvm-exegesis-timeout.patch   | 27 +++++++++++++++++++
 pkgs/by-name/tr/triton-llvm/package.nix       |  6 +++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/tr/triton-llvm/llvm-exegesis-timeout.patch

diff --git a/pkgs/by-name/tr/triton-llvm/llvm-exegesis-timeout.patch b/pkgs/by-name/tr/triton-llvm/llvm-exegesis-timeout.patch
new file mode 100644
index 000000000000..adfdcea5b162
--- /dev/null
+++ b/pkgs/by-name/tr/triton-llvm/llvm-exegesis-timeout.patch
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
+--- a/llvm/test/tools/llvm-exegesis/lit.local.cfg
++++ b/llvm/test/tools/llvm-exegesis/lit.local.cfg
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
diff --git a/pkgs/by-name/tr/triton-llvm/package.nix b/pkgs/by-name/tr/triton-llvm/package.nix
index bbe124f2c371..b653c8e26651 100644
--- a/pkgs/by-name/tr/triton-llvm/package.nix
+++ b/pkgs/by-name/tr/triton-llvm/package.nix
@@ -83,6 +83,12 @@ stdenv.mkDerivation (finalAttrs: {
     rev = "8957e64a20fc7f4277565c6cfe3e555c119783ce";
     hash = "sha256-ljdwHPLGZv72RBPBg5rs7pZczsB+WJhdCeHJxoi4gJQ=";
   };
+  patches = [
+    # fix tests nondeterministically hanging
+    # [llvm-exegesis] Timeout if subprocess executor hangs #132861
+    # https://github.com/llvm/llvm-project/pull/132861
+    ./llvm-exegesis-timeout.patch
+  ];
 
   nativeBuildInputs = [
     pkg-config

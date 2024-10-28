From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/common-config: enable options needed to use sched-ext schedulers
Date: Mon, 28 Oct 2024 20:37:42 +0000
Message-ID: <351977.patch.5a98bb28459b@nixpkgs.nixlore.dev>
In-Reply-To: <351977@nixpkgs.nixlore.dev>
References: <351977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351977/commits/5a98bb28459be6d72a4a27f8c8220e1e189f67b0
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sched-ext support has been merged to 6.12 tree, this commit enables the feature accross Nixpkgs kernels 6.12+.

`BPF_JIT_DEFAULT_ON`, `PAHOLE_HAS_SPLIT_BTF` and `PAHOLE_HAS_BTF_TAG` are enabled by default in config scripts.

Docs: https://www.kernel.org/doc/html/v6.12-rc2/scheduler/sched-ext.html#switching-to-and-from-sched-ext
---
 pkgs/os-specific/linux/kernel/common-config.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 54a9753b5fa1..29239b07748e 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -224,6 +224,14 @@ let
       UCLAMP_TASK_GROUP = yes;
     };
 
+    # All of these need to be enabled to support sched-ext
+    sched-ext = {
+      BPF = whenAtLeast "6.12" yes;
+      BPF_SYSCALL = yes;
+      SCHED_CLASS_EXT = whenAtLeast "6.12" yes;
+      BPF_JIT            = whenPlatformHasEBPFJit yes;
+      BPF_JIT_ALWAYS_ON  = whenPlatformHasEBPFJit (whenAtLeast "6.12" yes); # whenPlatformHasEBPFJit no; # see https://github.com/NixOS/nixpkgs/issues/79304
+    };
 
     timer = {
       # Enable Full Dynticks System.
@@ -250,8 +258,6 @@ let
       IP_DCCP_CCID3      = no; # experimental
       CLS_U32_PERF       = yes;
       CLS_U32_MARK       = yes;
-      BPF_JIT            = whenPlatformHasEBPFJit yes;
-      BPF_JIT_ALWAYS_ON  = whenPlatformHasEBPFJit no; # whenPlatformHasEBPFJit yes; # see https://github.com/NixOS/nixpkgs/issues/79304
       HAVE_EBPF_JIT      = whenPlatformHasEBPFJit yes;
       BPF_STREAM_PARSER  = yes;
       XDP_SOCKETS        = yes;
@@ -827,7 +833,6 @@ let
       SCHED_TRACER          = yes;
       STACK_TRACER          = yes;
       UPROBE_EVENTS         = option yes;
-      BPF_SYSCALL           = yes;
       BPF_UNPRIV_DEFAULT_OFF = whenBetween "5.10" "5.16" yes;
       BPF_EVENTS            = yes;
       FUNCTION_PROFILER     = yes;
@@ -1207,7 +1212,6 @@ let
       LIRC = yes;
 
       SCHED_CORE = whenAtLeast "5.14" yes;
-      SCHED_CLASS_EXT = whenAtLeast "6.12" yes;
 
       LRU_GEN = whenAtLeast "6.1"  yes;
       LRU_GEN_ENABLED =  whenAtLeast "6.1" yes;

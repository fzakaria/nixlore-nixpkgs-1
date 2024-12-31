From: "krzysiek4321" <krzysiek4321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix eBPF skeletons for perf trace 6.11+
Date: Tue, 31 Dec 2024 16:50:57 +0000
Message-ID: <369719.patch.7a4599eb1e37@nixpkgs.nixlore.dev>
In-Reply-To: <369719@nixpkgs.nixlore.dev>
References: <369719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369719/commits/7a4599eb1e377d0902b26e720c4b07f55141566f
X-GitHub-Login: krzysiek4321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes only versions 6.11 and up.

Perf trace tries to make use of eBPF to trace and extract parameters of
some syscalls (openat, connect, ...).
Take a look inside tools/perf/utils/bpf_skel/augmented_raw_syscalls.bpf.c

In order to build bpf skeletons clang is required.
During build process make tries to compile an example bpf program to test
if tools required work (clang-bpf-co-re).
Script responsible for that suppresses any warning and error that would show the issue.
Enabling those and inspecting the logs we can learn that
clang --target=bpf doesn't support zerocallusedregs hardening option.

In version 6.12
during execution perf trace fails to load bpf program.
Patch provided by Howard Chu (howardchu95@gmail.com) in
https://lore.kernel.org/all/20241213023047.541218-1-howardchu95@gmail.com/
fixes the issue.

Additionally this change fixes these tests:
 65: dlfilter C API
 77: build id cache operations
 86: perf list tests
 92: probe libc's inet_pton & backtrace it with ping
 96: perf record sample filtering (by BPF) tests
 98: perf record offcpu profiling tests
 99: perf record sideband tests
100: perf script tests
111: perf stat --bpf-counters test
119: Test data symbol
122: 'perf data convert --to-json' command test
125: test perf probe of function from different CU
---
 .../os-specific/linux/kernel/perf/default.nix |  6 +++-
 .../perf/fix-augmented-raw-syscalls.bpf.diff  | 31 +++++++++++++++++++
 2 files changed, 36 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/os-specific/linux/kernel/perf/fix-augmented-raw-syscalls.bpf.diff

diff --git a/pkgs/os-specific/linux/kernel/perf/default.nix b/pkgs/os-specific/linux/kernel/perf/default.nix
index b947a2650f2d..f0bd74f6499f 100644
--- a/pkgs/os-specific/linux/kernel/perf/default.nix
+++ b/pkgs/os-specific/linux/kernel/perf/default.nix
@@ -39,6 +39,7 @@
   zstd,
   withLibcap ? true,
   libcap,
+  clang,
 }:
 let
   d3-flame-graph-templates = stdenv.mkDerivation rec {
@@ -78,6 +79,8 @@ stdenv.mkDerivation {
         url = "https://git.kernel.org/pub/scm/linux/kernel/git/perf/perf-tools-next.git/patch/?id=1d302f626c2a23e4fd05bb810eff300e8f2174fd";
         hash = "sha256-KhCmof8LkyTcBBpfMEtolL3m3kmC5rukKzQvufVKCdI=";
       })
+    ] ++ lib.optionals (lib.versions.majorMinor kernel.version == "6.12") [
+      ./fix-augmented-raw-syscalls.bpf.diff # Loading this bpf object can fail with E2BIG in perf trace without the fix
     ];
 
   postPatch =
@@ -119,7 +122,7 @@ stdenv.mkDerivation {
     ++ lib.optional (!withZstd) "NO_LIBZSTD=1"
     ++ lib.optional (!withLibcap) "NO_LIBCAP=1";
 
-  hardeningDisable = [ "format" ];
+  hardeningDisable = [ "format" "zerocallusedregs" ];
 
   # perf refers both to newt and slang
   nativeBuildInputs = [
@@ -135,6 +138,7 @@ stdenv.mkDerivation {
     makeWrapper
     pkg-config
     python3
+    clang
   ];
 
   buildInputs =
diff --git a/pkgs/os-specific/linux/kernel/perf/fix-augmented-raw-syscalls.bpf.diff b/pkgs/os-specific/linux/kernel/perf/fix-augmented-raw-syscalls.bpf.diff
new file mode 100644
index 000000000000..92b7eaf82471
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/perf/fix-augmented-raw-syscalls.bpf.diff
@@ -0,0 +1,31 @@
+--- a/tools/perf/util/bpf_skel/augmented_raw_syscalls.bpf.c
++++ b/tools/perf/util/bpf_skel/augmented_raw_syscalls.bpf.c
+@@ -431,9 +431,9 @@ static bool pid_filter__has(struct pids_filtered *pids, pid_t pid)
+ static int augment_sys_enter(void *ctx, struct syscall_enter_args *args)
+ {
+ 	bool augmented, do_output = false;
+-	int zero = 0, size, aug_size, index,
+-	    value_size = sizeof(struct augmented_arg) - offsetof(struct augmented_arg, value);
++	int zero = 0, index, value_size = sizeof(struct augmented_arg) - offsetof(struct augmented_arg, value);
+ 	u64 output = 0; /* has to be u64, otherwise it won't pass the verifier */
++	s64 aug_size, size;
+ 	unsigned int nr, *beauty_map;
+ 	struct beauty_payload_enter *payload;
+ 	void *arg, *payload_offset;
+@@ -484,14 +484,11 @@ static int augment_sys_enter(void *ctx, struct syscall_enter_args *args)
+ 		} else if (size > 0 && size <= value_size) { /* struct */
+ 			if (!bpf_probe_read_user(((struct augmented_arg *)payload_offset)->value, size, arg))
+ 				augmented = true;
+-		} else if (size < 0 && size >= -6) { /* buffer */
++		} else if ((int)size < 0 && size >= -6) { /* buffer */
+ 			index = -(size + 1);
+ 			barrier_var(index); // Prevent clang (noticed with v18) from removing the &= 7 trick.
+ 			index &= 7;	    // Satisfy the bounds checking with the verifier in some kernels.
+-			aug_size = args->args[index];
+-
+-			if (aug_size > TRACE_AUG_MAX_BUF)
+-				aug_size = TRACE_AUG_MAX_BUF;
++			aug_size = args->args[index] > TRACE_AUG_MAX_BUF ? TRACE_AUG_MAX_BUF : args->args[index];
+ 
+ 			if (aug_size > 0) {
+ 				if (!bpf_probe_read_user(((struct augmented_arg *)payload_offset)->value, aug_size, arg))

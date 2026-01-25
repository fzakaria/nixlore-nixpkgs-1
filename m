From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ply: 2.1.1+ -> 2.4.0
Date: Sun, 25 Jan 2026 16:01:53 +0000
Message-ID: <404981.c3796869933@nixpkgs.nixlore.dev>
In-Reply-To: <404981@nixpkgs.nixlore.dev>
References: <404981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404981#issuecomment-3796869933
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `5.4` kernel was removed from `25.11`. All remaining kernels should be supported. But the self-tests (`-T`) fail for me now on `6.12`.

strace of failing bpf calls
<pre>
> sudo strace -f -e bpf ./result/bin/ply -T
strace: Process 371368 attached
Verifying kernel config (/proc/config.gz)... strace: Process 371370 attached
strace: Process 371371 attached
[pid 371370] +++ exited with 0 +++
OK
[pid 371371] +++ exited with 0 +++
[pid 371368] --- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=371370, si_uid=0, si_status=0, si_utime=0, si_stime=0} ---
Ensuring that debugfs is mounted... strace: Process 371372 attached
strace: Process 371373 attached
[pid 371372] +++ exited with 0 +++
[pid 371373] +++ exited with 0 +++
[pid 371368] --- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=371372, si_uid=0, si_status=0, si_utime=0, si_stime=0} ---
OK
strace: Process 371374 attached
[pid 371374] +++ exited with 0 +++
[pid 371368] --- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=371374, si_uid=0, si_status=0, si_utime=0, si_stime=0} ---
Verifying kprobe... strace: Process 371376 attached
[pid 371376] bpf(BPF_MAP_CREATE, {map_type=BPF_MAP_TYPE_PERF_EVENT_ARRAY, key_size=4, value_size=4, max_entries=16, map_flags=0, inner_map_fd=0, map_name="", map_ifindex=0, btf_fd=0, btf_key_type_id=0, btf_value_type_id=0, btf_vmlinux_value_type_id=0, map_extra=0, value_type_btf_obj_fd=0, map_token_fd=0, excl_prog_hash=NULL, excl_prog_hash_size=0}, 144) = 4
[pid 371376] bpf(BPF_MAP_UPDATE_ELEM, {map_fd=4, key=0x7ffe94254fcc, value=0x555c912bc5d0, flags=BPF_ANY, ...}, 144) = -1 EINVAL (Invalid argument)
ERR:-22
[pid 371376] +++ exited with 1 +++
[pid 371368] --- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=371376, si_uid=0, si_status=1, si_utime=0, si_stime=0} ---
ERROR
Verifying tracepoint... strace: Process 371377 attached
[pid 371377] bpf(BPF_MAP_CREATE, {map_type=BPF_MAP_TYPE_PERF_EVENT_ARRAY, key_size=4, value_size=4, max_entries=16, map_flags=0, inner_map_fd=0, map_name="", map_ifindex=0, btf_fd=0, btf_key_type_id=0, btf_value_type_id=0, btf_vmlinux_value_type_id=0, map_extra=0, value_type_btf_obj_fd=0, map_token_fd=0, excl_prog_hash=NULL, excl_prog_hash_size=0}, 144) = 5
[pid 371377] bpf(BPF_MAP_UPDATE_ELEM, {map_fd=5, key=0x7ffc82a47aac, value=0x560cef35b5a0, flags=BPF_ANY, ...}, 144) = -1 EINVAL (Invalid argument)
ERR:-22
[pid 371377] +++ exited with 1 +++
[pid 371368] --- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=371377, si_uid=0, si_status=1, si_utime=0, si_stime=0} ---
ERROR
Verifying special... strace: Process 371378 attached
[pid 371378] bpf(BPF_MAP_CREATE, {map_type=BPF_MAP_TYPE_PERF_EVENT_ARRAY, key_size=4, value_size=4, max_entries=16, map_flags=0, inner_map_fd=0, map_name="", map_ifindex=0, btf_fd=0, btf_key_type_id=0, btf_value_type_id=0, btf_vmlinux_value_type_id=0, map_extra=0, value_type_btf_obj_fd=0, map_token_fd=0, excl_prog_hash=NULL, excl_prog_hash_size=0}, 144) = 4
[pid 371378] bpf(BPF_MAP_UPDATE_ELEM, {map_fd=4, key=0x7ffe7d8dc26c, value=0x5646d7df65d0, flags=BPF_ANY, ...}, 144) = -1 EINVAL (Invalid argument)
ERR:-22
[pid 371378] +++ exited with 1 +++
[pid 371368] --- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=371378, si_uid=0, si_status=1, si_utime=0, si_stime=0} ---
ERROR
Verifying interval... strace: Process 371379 attached
[pid 371379] bpf(BPF_MAP_CREATE, {map_type=BPF_MAP_TYPE_PERF_EVENT_ARRAY, key_size=4, value_size=4, max_entries=16, map_flags=0, inner_map_fd=0, map_name="", map_ifindex=0, btf_fd=0, btf_key_type_id=0, btf_value_type_id=0, btf_vmlinux_value_type_id=0, map_extra=0, value_type_btf_obj_fd=0, map_token_fd=0, excl_prog_hash=NULL, excl_prog_hash_size=0}, 144) = 4
[pid 371379] bpf(BPF_MAP_UPDATE_ELEM, {map_fd=4, key=0x7fff67103c0c, value=0x559c59f745f0, flags=BPF_ANY, ...}, 144) = -1 EINVAL (Invalid argument)
ERR:-22
[pid 371379] +++ exited with 1 +++
[pid 371368] --- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=371379, si_uid=0, si_status=1, si_utime=0, si_stime=0} ---
ERROR
[pid 371368] +++ exited with 1 +++
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=371368, si_uid=0, si_status=1, si_utime=1 /* 0.01 s */, si_stime=2 /* 0.02 s */} ---
+++ exited with 1 +++
</pre>

Caused by GCC15 union initialization: https://github.com/wkz/ply/commit/5e78db85a625cff64e5714afcf3163c882a0435a

No release with the fix yet.

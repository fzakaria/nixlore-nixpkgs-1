From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Waveforms
Date: Mon, 05 May 2025 17:45:17 +0000
Message-ID: <394237.c2851836884@nixpkgs.nixlore.dev>
In-Reply-To: <394237@nixpkgs.nixlore.dev>
References: <394237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394237#issuecomment-2851836884
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm able to intercept `opendir` via LD_PRELOAD:
```
LD_PRELOAD=$PWD/libredirect.so strace -o file9 ./dwf_test 
 opendir redirect: /usr/share/digilent/adept/data/ -> /nix/store/0jq08j6niszsyjyqg26sbpsjahxci12q-adept2-runtime-2.27.9/share/digilent/adept/data/
```

And with BPF the `openat`, however as it's direct syscall the LD_PRELOAD hook fails:
```
sudo bpftrace -e '
tracepoint:syscalls:sys_enter_openat
/str(args->filename) == "/usr/share/digilent/waveforms/firmware/EExplorerVmtr.hex"/
{
  printf(" openat: %s (pid: %d)\n", str(args->filename), pid);
}
'
Attaching 1 probe...
openat: /usr/share/digilent/waveforms/firmware/EExplorerVmtr.hex (pid: 2924599)
openat: /usr/share/digilent/waveforms/firmware/EExplorerVmtr.hex (pid: 2924875)

```

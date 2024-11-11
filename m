From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd leaks file descriptors
Date: Mon, 11 Nov 2024 13:08:52 +0000
Message-ID: <355205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355205
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Since 89700ef3d9dbb87fd480f9dd93c92f18ad6886f4, systemd leaks file descriptors. Those are all of similar form:

```
# ls -l /proc/1/fd
lrwx------ 1 root root 64 Nov 11 11:43 345 -> anon_inode:bpf-prog
lrwx------ 1 root root 64 Nov 11 11:43 346 -> anon_inode:bpf-map
lrwx------ 1 root root 64 Nov 11 11:43 347 -> anon_inode:bpf-map
lrwx------ 1 root root 64 Nov 11 11:43 348 -> anon_inode:bpf-map
lrwx------ 1 root root 64 Nov 11 11:43 349 -> anon_inode:bpf-map
lrwx------ 1 root root 64 Nov 11 11:43 35 -> anon_inode:bpf-map
lrwx------ 1 root root 64 Nov 11 11:43 350 -> anon_inode:bpf-prog
lrwx------ 1 root root 64 Nov 11 11:43 351 -> anon_inode:bpf-map
lrwx------ 1 root root 64 Nov 11 11:43 352 -> anon_inode:bpf-prog
lrwx------ 1 root root 64 Nov 11 11:43 353 -> anon_inode:bpf-prog
lrwx------ 1 root root 64 Nov 11 11:43 354 -> 'anon_inode:[pidfd]'
lrwx------ 1 root root 64 Nov 11 11:43 355 -> anon_inode:bpf-map
lrwx------ 1 root root 64 Nov 11 11:43 356 -> anon_inode:bpf-prog
...
```

### Steps To Reproduce

Just run something like this:

```sh
watch "ssh root@affected-system.com 'ls /proc/1/fd | wc -l'"
```

And see the number increase by two FDs for every SSH connect.

### Additional context

Because of the nature of these FDs and that AFAIK systemd uses BPF magic to do this cgroup stuff, I assume that dropping this patchset: https://github.com/systemd/systemd/pull/33258 is problematic. But it does not apply cleanly anymore. Also, it seems other Linux distros running the same systemd version as NixOS are not affected. 

### Notify maintainers

Hi, @arianvp , @flokli and @kloenk !

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355205

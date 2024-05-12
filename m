From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZHF: nixosTests.nfs3.simple
Date: Sun, 12 May 2024 20:35:37 +0000
Message-ID: <311168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311168
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `nixosTests.nfs3.simple`

### Build log

```
vm-test-run-nfs> client1: must fail: time flock -n -s /data/lock true
vm-test-run-nfs> client1 # 
vm-test-run-nfs> client1 # real 0m0.019s
vm-test-run-nfs> client1 # user 0m0.002s
vm-test-run-nfs> client1 # sys  0m0.001s
vm-test-run-nfs> Test "locks survive server reboot" failed with error: "command `time flock -n -s /data/lock true` unexpectedly succeeded"
```

### Additional context

I had a stab at this failure earlier today and ran out of time, so just documenting what I tried for now.

The problem here is that the server doesn't enter/stay in grace on reboot.

This test works in 23.11 (linux 6.1.90, nfs-utils 2.6.2); doesn't work on unstable (linux 6.6.30, nfs-utils 2.6.2)
In both the older version and the new version:
- first boot doesn't enter grace (`server.succeed("cat /proc/fs/lockd/nlm_end_grace")` = `Y`)
- `server.succeed("systemctl restart nfs-server")` does enter grace (same cat = `N`)
- just rebooting the server (`server.shutdown(); server.start()`) also doesn't enter grace

but 
- getting a lock & restarting the server only enters grace on old kernel (`N` on 23.11, `Y`  no unstable)
```
client2.succeed("flock -x /data/lock -c 'echo acquired; touch locked; sleep 100000' >&2 &")
client2.wait_for_file("locked")
server.shutdown()
server.start()
server.succeed("cat /proc/fs/lockd/nlm_end_grace")
```
which is the direct cause of the failure.
I'm not sure why `nfs-server restart` enters grace, but what seems to happen on boot is that if `/var/lib/nfs/sm/` (state manager) is empty  then the grace period is skipped;
on both kernels taking the lock on client2 creates a `/var/lib/nfs/sm/client2` file, but upon rebooting on nixos-unstable the file is gone.

`/var/lib/nfs/sm` is a regular directory of the / filesystem and I've confirmed files in e.g. `/var/lib/nfs` itself persist a server.shutdown/start sequence, so something cleans `sm` up...

Tried:
- updating nfs-utils: https://github.com/martinetd/nixpkgs/commit/425daf15d70716a43c263af51fcd7319430d8df6 -- no difference
- ???

### Notify maintainers

@edolstra

### Metadata

Building on nixos c669412a552f31c45adad47894e7fd6a8698e53f (nixpkgs-unstable as of yesterday) on x86_64

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311168

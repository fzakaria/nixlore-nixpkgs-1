From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages.opensnitch-ebpf: depends on linux.dev (closure size)
Date: Wed, 19 Mar 2025 18:32:52 +0000
Message-ID: <391351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391351
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Depends on `linux-dev` which bloats the closure size from 643 KiB to 2.48 GiB

### Steps to reproduce


### Expected behaviour

Don't depend on `linux.dev`

### Additional context

```
$ rg -uuu /nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev /nix/store/x8307bqr07qzqvdnfh8zfsm910yf9g0f-opensnitch_ebpf-1.6.7-6.13.7/etc/opensnitchd/opensnitch*.o 
/nix/store/x8307bqr07qzqvdnfh8zfsm910yf9g0f-opensnitch_ebpf-1.6.7-6.13.7/etc/opensnitchd/opensnitch-dns.o: binary file matches (found "\0" byte around offset 7)

/nix/store/x8307bqr07qzqvdnfh8zfsm910yf9g0f-opensnitch_ebpf-1.6.7-6.13.7/etc/opensnitchd/opensnitch-procs.o: binary file matches (found "\0" byte around offset 7)

/nix/store/x8307bqr07qzqvdnfh8zfsm910yf9g0f-opensnitch_ebpf-1.6.7-6.13.7/etc/opensnitchd/opensnitch.o: binary file matches (found "\0" byte around offset 7)
```


```
$ strings /nix/store/x8307bqr07qzqvdnfh8zfsm910yf9g0f-opensnitch_ebpf-1.6.7-6.13.7/etc/opensnitchd/opensnitch*.o | rg /nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/include/uapi/asm-generic
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/include/asm-generic
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/include/uapi/linux
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/include/linux
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/arch/x86/include/asm
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/include/uapi/asm-generic
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/include/asm-generic
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/include/linux
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/include/uapi/linux
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/include/net
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/arch/x86/include/asm
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/include/linux/atomic
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/include/linux/sched
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/include/vdso
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/include/net/netns
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/include/linux/netfilter
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/include/linux/device
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/arch/x86/include/asm/fpu
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/include/uapi/linux/hdlc
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/include/uapi/asm-generic
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/include/asm-generic
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/include/uapi/linux
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/include/linux
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/arch/x86/include/asm
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/include/linux/sched
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/include/linux/atomic
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/include/vdso
/nix/store/4mgx6rlcnvmzmy44dd9dhgqjg2m79ws2-linux-6.13.7-dev/lib/modules/6.13.7/source/arch/x86/include/asm/fpu
```

### System metadata

8ce2819768c3459f2b45c182db8980d5433dd223

### Notify maintainers

@onny 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/391351

From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.opensnitch-ebpf: remove linux.dev references
Date: Thu, 20 Mar 2025 19:43:43 +0000
Message-ID: <391352.c2741499151@nixpkgs.nixlore.dev>
In-Reply-To: <391352@nixpkgs.nixlore.dev>
References: <391352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391352#issuecomment-2741499151
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really, this is as much as I could tell:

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

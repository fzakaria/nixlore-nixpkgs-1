From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/binfmt: cannot build NixOS with boot.binfmt.preferStaticEmulators on aarch64
Date: Wed, 24 Sep 2025 06:15:44 +0000
Message-ID: <392673.c3326696168@nixpkgs.nixlore.dev>
In-Reply-To: <392673@nixpkgs.nixlore.dev>
References: <392673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392673#issuecomment-3326696168
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PigeonF  
Same problem on my side: the overlay lets `qemu-user` build, but every amd64 container seg-faults instantly.

Environment:

```
# NixOS 25.11 Unstable on Apple Silicon M2

$ uname -a
Linux shoukei 6.15.10-asahi #1-NixOS SMP PREEMPT_DYNAMIC Tue Jan  1 00:00:00 UTC 1980 aarch64 GNU/Linux
```

Command:

```
podman run --platform linux/amd64 --rm -it --entrypoint /bin/bash docker.io/ubuntu:latest
```

Journal excerpt:

```
...
9月 24 14:06:55 shoukei systemd-coredump[8806]: Process 8801 (bash) of user 1000 terminated abnormally with signal 11/SEGV, processing...
9月 24 14:06:55 shoukei systemd[1]: Started Process Core Dump (PID 8806/UID 0).
9月 24 14:06:55 shoukei podman[8773]: 2025-09-24 14:06:55.874372668 +0800 CST m=+3.933103361 container attach fb98383f39b1b80d8970f84b94d805d8d45e05c6232517ddaacf9afca43a686e (image=docker.io/library/ubuntu:latest, name=vigorous_easley, org.opencontainers.image.ref.name=ubuntu, org.opencontainers.image.version=24.04)
9月 24 14:06:55 shoukei systemd-coredump[8807]: [🡕] Process 8801 (bash) of user 1000 dumped core.

                                                 Module /nix/store/3301pvaypj9z5k0637i724mzw9484388-qemu-user-static-aarch64-unknown-linux-musl-10.1.0/bin/qemu-x86_64 without build-id.
                                                 Stack trace of thread 1:
                                                 #0  0x0000ffffaecbc16c __init_libc (/nix/store/3301pvaypj9z5k0637i724mzw9484388-qemu-user-static-aarch64-unknown-linux-musl-10.1.0/bin/qemu-x86_64 + 0x3ec16c)
                                                 #1  0x0000ffffaecbc3e8 __libc_start_main (/nix/store/3301pvaypj9z5k0637i724mzw9484388-qemu-user-static-aarch64-unknown-linux-musl-10.1.0/bin/qemu-x86_64 + 0x3ec3e8)
                                                 ELF object binary architecture: AARCH64
9月 24 14:06:55 shoukei systemd[1]: systemd-coredump@9-8806-0.service: Deactivated successfully.
9月 24 14:06:55 shoukei podman[8773]: 2025-09-24 14:06:55.952461347 +0800 CST m=+4.011192081 container died .
...
```

Container starts, then dies with signal 11/SEGV immediately.

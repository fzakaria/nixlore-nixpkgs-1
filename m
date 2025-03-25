From: "anthonymoran" <anthonymoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: dockerd randomly segfaults
Date: Tue, 25 Mar 2025 21:25:16 +0000
Message-ID: <392815.c2752583439@nixpkgs.nixlore.dev>
In-Reply-To: <392815@nixpkgs.nixlore.dev>
References: <392815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392815#issuecomment-2752583439
X-GitHub-Login: anthonymoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the same issue. Occurs when I am doing a **docker compose pull**.

```
Mar 25 15:08:00 server systemd-coredump[75660]: [🡕] Process 33642 (dockerd) of user 0 dumped core.

                Module libcap.so.2 without build-id.
                Stack trace of thread 37375:
                #0  0x000055faa3cb5f98 runtime.mallocgcSmallNoscan (/nix/store/cl8lra4h1d>
                #1  0x000055faa3d17919 runtime.mallocgc (/nix/store/cl8lra4h1d3a5p52k8dkj>
                #2  0x000055faa3d1cdc9 runtime.growslice (/nix/store/cl8lra4h1d3a5p52k8dk>
                #3  0x000055faa3d14256 runtime.vgetrandomPutState (/nix/store/cl8lra4h1d3>
                #4  0x000055faa3ce7205 runtime.mexit (/nix/store/cl8lra4h1d3a5p52k8dkjnff>
                #5  0x000055faa3ce6ebf runtime.mstart0 (/nix/store/cl8lra4h1d3a5p52k8dkjn>
                ELF object binary architecture: AMD x86-64
Mar 25 15:08:00 server systemd[1]: docker.service: Consumed 2min 16.896s CPU time, 12.9G memory peak, 2.6M read from disk>
Mar 25 15:08:02 server systemd[1]: docker.service: Scheduled restart job, restart counter is at 5.
```
host os: Linux 6.12.19 #1-NixOS SMP PREEMPT_DYNAMIC Thu Mar 13 12:02:20 UTC 2025 x86_64 GNU/Linux

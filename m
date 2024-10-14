From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knot-dns: 3.4.0 -> 3.4.1
Date: Mon, 14 Oct 2024 08:36:43 +0000
Message-ID: <348476.c2410443036@nixpkgs.nixlore.dev>
In-Reply-To: <348476@nixpkgs.nixlore.dev>
References: <348476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348476#issuecomment-2410443036
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, the filtered syscall looked like this in log:
```
secondary # Module knotd without build-id.
secondary # Stack trace of thread 714:
secondary # #0  0x00007f5248dad23b fchown (libc.so.6 + 0xfe23b)
secondary # #1  0x00007f5249498772 knot_creds_update (libknot.so.15 + 0x17772)
secondary # #2  0x00007f52494988ff knot_creds_init (libknot.so.15 + 0x178ff)
secondary # #3  0x000000000042579e init_creds (knotd + 0x2579e)
secondary # #4  0x000000000042692b configure_sockets (knotd + 0x2692b)
secondary # #5  0x0000000000426e71 server_reconfigure (knotd + 0x26e71)
secondary # #6  0x000000000040e632 main (knotd + 0xe632)
secondary # #7  0x00007f5248cd927e __libc_start_call_main (libc.so.6 + 0x2a27e)
secondary # #8  0x00007f5248cd9339 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a339)
secondary # #9  0x0000000000410465 _start (knotd + 0x10465)
secondary # ELF object binary architecture: AMD x86-64
secondary # 
secondary # [    8.772490] systemd[1]: systemd-coredump@0-718-0.service: Deactivated successfully.
secondary # [    8.776134] systemd[1]: systemd-coredump@0-718-0.service: Consumed 773ms CPU time, 537.8M memory peak.
secondary # [    8.779541] systemd[1]: knot.service: Main process exited, code=dumped, status=31/SYS
secondary # [    8.780677] systemd[1]: knot.service: Failed with result 'core-dump'.
secondary # [    8.784113] systemd[1]: Failed to start Authoritative-only DNS server from .cz domain registry.
```

From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2: 2.2.13 -> 2.2.15
Date: Sun, 02 Feb 2025 18:30:23 +0000
Message-ID: <378330.c2629504672@nixpkgs.nixlore.dev>
In-Reply-To: <378330@nixpkgs.nixlore.dev>
References: <378330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378330#issuecomment-2629504672
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out there are two separate issues and https://git.do.srb2.org/STJr/SRB2/-/merge_requests/2628 fixes the 2nd but not the first. IPv6 can be enabled on the host but still fail.

Backtrace
```rust
./bin/lsdl2srb2() [0x445307]
./bin/lsdl2srb2() [0x4454d8]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(+0x40a70) [0x7f1bf0840a70]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(+0x988ec) [0x7f1bf08988ec]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(gsignal+0x16) [0x7f1bf08409c6]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(abort+0xd7) [0x7f1bf0828938]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(+0x2978b) [0x7f1bf082978b]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(+0xa2fa5) [0x7f1bf08a2fa5]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(+0xa31cc) [0x7f1bf08a31cc]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(__libc_free+0xc0) [0x7f1bf08a7ca0]
./bin/lsdl2srb2(M_FreePlayerSetupColors+0x3b) [0x50bfab]
./bin/lsdl2srb2(I_Quit+0x74) [0x447b74]
./bin/lsdl2srb2() [0x447ea6]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(+0x40a70) [0x7f1bf0840a70]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(+0x92fdc) [0x7f1bf0892fdc]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(+0x98653) [0x7f1bf0898653]
/nix/store/bi0q4byg391rapmfpxay9pl123nkg1yh-SDL2-2.30.11/lib/libSDL2-2.0.so.0(+0xd4396) [0x7f1bf10d4396]
./bin/lsdl2srb2(I_stop_threads+0x67) [0x451d87]
./bin/lsdl2srb2(I_ShutdownSystem+0x3f) [0x447a8f]
./bin/lsdl2srb2(I_Error+0x1de) [0x44808e]
./bin/lsdl2srb2() [0x6aee42]
./bin/lsdl2srb2(HSendPacket+0x43c) [0x69a7bc]
./bin/lsdl2srb2(CL_UpdateServerList+0xab) [0x69386b]
./bin/lsdl2srb2() [0x5041ff]
./bin/lsdl2srb2(M_Responder+0xce4) [0x50aaf4]
./bin/lsdl2srb2(D_ProcessEvents+0xe3) [0x47d5f3]
./bin/lsdl2srb2(Local_Maketic+0x12) [0x6967b2]
./bin/lsdl2srb2(NetUpdate+0x2c4) [0x691814]
./bin/lsdl2srb2(TryRunTics+0x54) [0x691af4]
./bin/lsdl2srb2(D_SRB2Loop+0x1a4) [0x47da14]
./bin/lsdl2srb2(main+0x82) [0x444b82]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(+0x2a1fc) [0x7f1bf082a1fc]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(__libc_start_main+0x89) [0x7f1bf082a2b9]
./bin/lsdl2srb2(_start+0x25) [0x444da5]
```
Joining an IPv6 server with it enabled also crashes the game for me (I can `ping` the same address just fine).

Backtrace
```rust
./bin/lsdl2srb2() [0x445307]
./bin/lsdl2srb2() [0x4454d8]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(+0x40a70) [0x7fb9e1640a70]
./bin/lsdl2srb2(HSendPacket+0xb4) [0x69a434]
./bin/lsdl2srb2(CL_ConnectToServer+0x10c2) [0x694a02]
./bin/lsdl2srb2(COM_BufExecute+0xd1) [0x4bf821]
./bin/lsdl2srb2(TryRunTics+0x3e) [0x691ade]
./bin/lsdl2srb2(D_SRB2Loop+0x1a4) [0x47da14]
./bin/lsdl2srb2(main+0x82) [0x444b82]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(+0x2a1fc) [0x7fb9e162a1fc]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(__libc_start_main+0x89) [0x7fb9e162a2b9]
./bin/lsdl2srb2(_start+0x25) [0x444da5]
Process killed by signal: SIGSEGV (core dumped)
Shutdown tty console
```
Not a blocker, though.

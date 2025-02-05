From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2: 2.2.13 -> 2.2.15
Date: Wed, 05 Feb 2025 00:19:56 +0000
Message-ID: <378330.c2635427409@nixpkgs.nixlore.dev>
In-Reply-To: <378330@nixpkgs.nixlore.dev>
References: <378330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378330#issuecomment-2635427409
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still crashes for me with https://git.do.srb2.org/STJr/SRB2/-/merge_requests/2275 and `-noipv4`

Backtrace
```rust
Sonic Robo Blast 2 v2.2.15 (Jan  1 1980 00:00:00 ebfea6de add-noipv4-flag) SDL Linux 64-bit 
Binding to [::]
Network system buffer: 208Kb

I_Error(): SOCK_Send, error sending to node 127 (No address) #1: Operation not permitted
HMS: connecting 'https://ds.ms.srb2.org/MS/0/versions/18'...
I_ShutdownGraphics(): shut down
Shutting down joy system
I_Joystick: SDL's Joystick system has been shutdown
I_ShutdownTcpDriver: shut down
ERROR: There was a problem contacting the master server...
From curl_easy_perform: Could not connect to server
free(): invalid pointer

An error occurred within SRB2! Send this stack trace to someone who can help!
(Or find crash-log.txt in your SRB2 directory.)

Backtrace:
./bin/lsdl2srb2() [0x445307]
./bin/lsdl2srb2() [0x4454d8]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(+0x40a70) [0x7fb84a640a70]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(+0x988ec) [0x7fb84a6988ec]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(gsignal+0x16) [0x7fb84a6409c6]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(abort+0xd7) [0x7fb84a628938]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(+0x2978b) [0x7fb84a62978b]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(+0xa2fa5) [0x7fb84a6a2fa5]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(+0xa5344) [0x7fb84a6a5344]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(__libc_free+0x73) [0x7fb84a6a7c53]
./bin/lsdl2srb2(M_FreePlayerSetupColors+0x3b) [0x50bfcb]
./bin/lsdl2srb2(I_Quit+0x74) [0x447b74]
./bin/lsdl2srb2() [0x447ea6]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(+0x40a70) [0x7fb84a640a70]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(+0x92fdc) [0x7fb84a692fdc]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(+0x98653) [0x7fb84a698653]
/nix/store/bi0q4byg391rapmfpxay9pl123nkg1yh-SDL2-2.30.11/lib/libSDL2-2.0.so.0(+0xd4396) [0x7fb84aed4396]
./bin/lsdl2srb2(I_stop_threads+0x67) [0x451d87]
./bin/lsdl2srb2(I_ShutdownSystem+0x3f) [0x447a8f]
./bin/lsdl2srb2(I_Error+0x1de) [0x44808e]
./bin/lsdl2srb2() [0x6aef47]
./bin/lsdl2srb2(HSendPacket+0x43c) [0x69a7fc]
./bin/lsdl2srb2(CL_UpdateServerList+0xab) [0x6938ab]
./bin/lsdl2srb2() [0x50421f]
./bin/lsdl2srb2(M_Responder+0xce4) [0x50ab14]
./bin/lsdl2srb2(D_ProcessEvents+0xe3) [0x47d5f3]
./bin/lsdl2srb2(Local_Maketic+0x12) [0x6967f2]
./bin/lsdl2srb2(NetUpdate+0x2c4) [0x691854]
./bin/lsdl2srb2(TryRunTics+0x54) [0x691b34]
./bin/lsdl2srb2(D_SRB2Loop+0x1a4) [0x47da14]
./bin/lsdl2srb2(main+0x82) [0x444b82]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(+0x2a1fc) [0x7fb84a62a1fc]
/nix/store/h7zcxabfxa7v5xdna45y2hplj31ncf8a-glibc-2.40-36/lib/libc.so.6(__libc_start_main+0x89) [0x7fb84a62a2b9]
./bin/lsdl2srb2(_start+0x25) [0x444da5]
```

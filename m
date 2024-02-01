From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste64: add package
Date: Thu, 01 Feb 2024 22:29:13 +0000
Message-ID: <285232.c1922387367@nixpkgs.nixlore.dev>
In-Reply-To: <285232@nixpkgs.nixlore.dev>
References: <285232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285232#issuecomment-1922387367
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 285232` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- celeste64

It builds successfully, but the binary segfaults for me :(
```
$ nix-shell -p nixpkgs-review --run "nixpkgs-review pr --print-result 285232"
$ ./results/celeste64/bin/Celeste64 
Celeste 64 v.0.2024.1
Foster: v0.1.14
Platform: NixOS 23.11 (Tapir) (X64)
Framework: .NET 8.0.1
SDL: v2.28.5
Segmentation fault (core dumped)
```
output of `coredumpctl`:
```
           PID: 27615 (Celeste64)
           UID: 1000 (nora)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Thu 2024-02-01 23:04:37 CET (15min ago)
  Command Line: /nix/store/p6knlm12x276h3hq90lx50fnv5a01cl6-celeste64-0-unstable-2024-01-31/lib/celeste64/Celeste64
    Executable: /nix/store/p6knlm12x276h3hq90lx50fnv5a01cl6-celeste64-0-unstable-2024-01-31/lib/celeste64/Celeste64
 Control Group: /user.slice/user-1000.slice/session-2.scope
          Unit: session-2.scope
         Slice: user-1000.slice
       Session: 2
     Owner UID: 1000 (nora)
       Boot ID: b277d87b13fa47e9a07ec667aea57729
    Machine ID: 6051726aa06a4896b720e8ea711527fe
      Hostname: taschenrechner
       Storage: /var/lib/systemd/coredump/core.Celeste64.1000.b277d87b13fa47e9a07ec667aea57729.27615.1706825077000000.zst (present)
  Size on Disk: 4.6M
       Message: Process 27615 (Celeste64) of user 1000 dumped core.                
                Module libpciaccess.so.0 without build-id.
                Module libxml2.so.2 without build-id.
                Module libncursesw.so.6 without build-id.
                Module libffi.so.8 without build-id.
                Module libdrm_intel.so.1 without build-id.
                Module libdrm_nouveau.so.2 without build-id.
                Module libdrm_amdgpu.so.1 without build-id.
                Module libelf.so.0 without build-id.
                Module libdrm_radeon.so.1 without build-id.
                Module libsensors.so.5 without build-id.
                Module libzstd.so.1 without build-id.
                Module libz.so.1 without build-id.
                Module libxcb-xfixes.so.0 without build-id.
                Module libxcb-sync.so.1 without build-id.
                Module libxcb-present.so.0 without build-id.
                Module libxcb-dri3.so.0 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libxshmfence.so.1 without build-id.
                Module libexpat.so.1 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libXxf86vm.so.1 without build-id.
                Module libxcb-dri2.so.0 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libxcb-glx.so.0 without build-id.
                Module libdrm.so.2 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libGLX.so.0 without build-id.
                Module libGL.so.1 without build-id.
                Module libcap.so.2 without build-id.
                Module libudev.so.1 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXi.so.6 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libXrender.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libXext.so.6 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libxcb.so.1 without build-id.
                Module libX11.so.6 without build-id.
                Module liburcu-common.so.8 without build-id.
                Module liburcu-cds.so.8 without build-id.
                Module liburcu-bp.so.8 without build-id.
                Module libnuma.so.1 without build-id.
                Module liblttng-ust-tracepoint.so.0 without build-id.
                Module liblttng-ust.so.0 without build-id.
                Module libicudata.so.73 without build-id.
                Module libicuuc.so without build-id.
                Module libicui18n.so without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Stack trace of thread 27615:
                #0  0x0000000000000000 n/a (n/a + 0x0)
                ELF object binary architecture: AMD x86-64
```
Also, both `./results/celeste64/bin` and `./results/celeste64/lib/celeste64` contain both a binary and `.so` files. Is it supposed to be like that? Don't usually binaries go in `./bin` and shared objects in `./lib`?

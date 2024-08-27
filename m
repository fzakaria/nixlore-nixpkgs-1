From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Tue, 27 Aug 2024 14:17:49 +0000
Message-ID: <332350.c2312704717@nixpkgs.nixlore.dev>
In-Reply-To: <332350@nixpkgs.nixlore.dev>
References: <332350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332350#issuecomment-2312704717
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@metalflow In my case, here's the failure for `﻿nvidia-x11-550.78-6.10.5` - tested right now:

```
error: builder for '/nix/store/cyf8z12ndy7glm548sbackbbfjglfgdr-nvidia-x11-550.78-6.10.5.drv' failed with exit code 2;
       last 10 log lines:
       >       |     ^~~~~~~~~~~~~~
       > /build/NVIDIA-Linux-x86_64-550.78/kernel/nvidia-uvm/uvm_tools.c:2947:6: warning: no previous prototype for 'uvm_tools_exit' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
       >  2947 | void uvm_tools_exit(void)
       >       |      ^~~~~~~~~~~~~~
       > make[3]: *** [/nix/store/3250aqigq71xg3jl7j7f9x7w8nfy2vmi-linux-6.10.5-dev/lib/modules/6.10.5/source/Makefile:1934: /build/NVIDIA-Linux-x86_64-550.78/kernel] Error 2
       > make[2]: *** [/nix/store/3250aqigq71xg3jl7j7f9x7w8nfy2vmi-linux-6.10.5-dev/lib/modules/6.10.5/source/Makefile:240: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/3250aqigq71xg3jl7j7f9x7w8nfy2vmi-linux-6.10.5-dev/lib/modules/6.10.5/build'
       > make[1]: *** [Makefile:240: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/3250aqigq71xg3jl7j7f9x7w8nfy2vmi-linux-6.10.5-dev/lib/modules/6.10.5/source'
       > make: *** [Makefile:85: modules] Error 2
```

Config bits:
- https://github.com/matteo-pacini/nixos-configs/blob/master/hosts/Nexus/default.nix#L13 (Kernel )
- https://github.com/matteo-pacini/nixos-configs/blob/master/hosts/Nexus/gpu.nix (GPU)
- https://github.com/matteo-pacini/nixos-configs/blob/master/hosts/Nexus/hardware.nix#L22-L23 (initrd modules)

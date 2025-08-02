From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Sat, 02 Aug 2025 20:30:08 +0000
Message-ID: <332350.c3146710194@nixpkgs.nixlore.dev>
In-Reply-To: <332350@nixpkgs.nixlore.dev>
References: <332350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332350#issuecomment-3146710194
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still relevant, under kernel 6.16, 6.15(.8) the build is failing for (stable) legacy version 470, only kernel 6.12.40 is working at the moment.

Attempting to test with 6.14, 6.13 (these 2 kernels are end of life upstream) trying to use them, leads to this error :
> error: linux 6.14 was removed because it reached its end of life upstream

Stack trace (abridged) :

<pre>
 CONFTEST: ib_peer_memory_symbols
  CC [M]  nvidia/nv.o
  CC [M]  nvidia/nv-pci.o
  CC [M]  nvidia/nv-acpi.o
  CC [M]  nvidia/nv-cray.o
  CC [M]  nvidia/nv-dma.o
  CC [M]  nvidia/nv-i2c.o
  CC [M]  nvidia/nv-mmap.o
  CC [M]  nvidia/nv-p2p.o
  CC [M]  nvidia/nv-pat.o
  CC [M]  nvidia/nv-procfs.o
  CC [M]  nvidia/nv-procfs-utils.o
  CC [M]  nvidia/nv-usermap.o
nvidia/nv.c:11:10: fatal error: nvmisc.h: No such file or directory
   11 | #include "nvmisc.h"
      |          ^~~~~~~~~~
compilation terminated.
  CC [M]  nvidia/nv-vm.o
  CC [M]  nvidia/nv-vtophys.o
make[4]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv.o] Error 1
make[4]: *** Waiting for unfinished jobs....
nvidia/nv-acpi.c:13:10: fatal error: os-interface.h: No such file or directory
   13 | #include "os-interface.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
nvidia/nv-cray.c:13:10: fatal error: os-interface.h: No such file or directory
   13 | #include "os-interface.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv-acpi.o] Error 1
nvidia/nv-dma.c:13:10: fatal error: os-interface.h: No such file or directory
   13 | #include "os-interface.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv-cray.o] Error 1
make[4]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv-dma.o] Error 1
nvidia/nv-mmap.c:13:10: fatal error: os-interface.h: No such file or directory
   13 | #include "os-interface.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv-mmap.o] Error 1
nvidia/nv-p2p.c:13:10: fatal error: os-interface.h: No such file or directory
   13 | #include "os-interface.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
nvidia/nv-pat.c:13:10: fatal error: os-interface.h: No such file or directory
   13 | #include "os-interface.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
nvidia/nv-procfs.c:13:10: fatal error: os-interface.h: No such file or directory
   13 | #include "os-interface.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv-pat.o] Error 1
make[4]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv-p2p.o] Error 1
make[4]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv-procfs.o] Error 1
nvidia/nv-procfs-utils.c:26:10: fatal error: nv-procfs-utils.h: No such file or directory
   26 | #include "nv-procfs-utils.h"
      |          ^~~~~~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv-procfs-utils.o] Error 1
nvidia/nv-usermap.c:13:10: fatal error: os-interface.h: No such file or directory
   13 | #include "os-interface.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv-usermap.o] Error 1
nvidia/nv-vm.c:11:10: fatal error: os-interface.h: No such file or directory
   11 | #include "os-interface.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv-vm.o] Error 1
nvidia/nv-vtophys.c:13:10: fatal error: os-interface.h: No such file or directory
   13 | #include "os-interface.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv-vtophys.o] Error 1
nvidia/nv-pci.c:12:10: fatal error: nv-pci-types.h: No such file or directory
   12 | #include "nv-pci-types.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv-pci.o] Error 1
nvidia/nv-i2c.c:15:10: fatal error: os-interface.h: No such file or directory
   15 | #include "os-interface.h"
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv-i2c.o] Error 1
make[3]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/Makefile:2003: .] Error 2
make[2]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/NVIDIA-Linux-x86_64-470.256.02/kernel'
make[1]: *** [Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source'
make: *** [Makefile:80: modules] Error 2
error: build of '/nix/store/lzm2jzbrbl1a22lhxnib4vpl6a9mk8w8-nvidia-x11-470.256.02-6.16.drv' on 'ssh://redacted' failed: builder for '/nix/store/lzm2jzbrbl1a22lhxnib4vpl6a9mk8w8-nvidia-x11-470.256.02-6.16.drv' failed with exit code 2;
       last 25 log lines:
       >    11 | #include "os-interface.h"
       >       |          ^~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv-vm.o] Error 1
       > nvidia/nv-vtophys.c:13:10: fatal error: os-interface.h: No such file or directory
       >    13 | #include "os-interface.h"
       >       |          ^~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv-vtophys.o] Error 1
       > nvidia/nv-pci.c:12:10: fatal error: nv-pci-types.h: No such file or directory
       >    12 | #include "nv-pci-types.h"
       >       |          ^~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv-pci.o] Error 1
       > nvidia/nv-i2c.c:15:10: fatal error: os-interface.h: No such file or directory
       >    15 | #include "os-interface.h"
       >       |          ^~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/scripts/Makefile.build:287: nvidia/nv-i2c.o] Error 1
       > make[3]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/Makefile:2003: .] Error 2
       > make[2]: *** [/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/build/NVIDIA-Linux-x86_64-470.256.02/kernel'
       > make[1]: *** [Makefile:248: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/l837ccxwg988mx8nsgy54x35w79v5f3q-linux-6.16-dev/lib/modules/6.16.0/source'
       > make: *** [Makefile:80: modules] Error 2
       For full logs, run 'nix log /nix/store/lzm2jzbrbl1a22lhxnib4vpl6a9mk8w8-nvidia-x11-470.256.02-6.16.drv'.
error: builder for '/nix/store/lzm2jzbrbl1a22lhxnib4vpl6a9mk8w8-nvidia-x11-470.256.02-6.16.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/959i62cic9cx5irw3x35rwmn1q5pyym2-linux-6.16-modules.drv' failed to build
</pre>

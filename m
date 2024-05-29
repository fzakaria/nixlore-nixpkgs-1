From: "Vilsol" <Vilsol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/coolercontrol: Use user-preferred nvidia package
Date: Wed, 29 May 2024 13:44:29 +0000
Message-ID: <315627.c2137454274@nixpkgs.nixlore.dev>
In-Reply-To: <315627@nixpkgs.nixlore.dev>
References: <315627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315627#issuecomment-2137454274
X-GitHub-Login: Vilsol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that fixes the main issue!
```console
May 29 16:40:03 cortex coolercontrold[449998]: Logging Level: INFO
May 29 16:40:03 cortex coolercontrold[449998]: Initializing...
May 29 16:40:03 cortex coolercontrold[449998]: Configuration file check successful
May 29 16:40:14 cortex coolercontrold[449998]: Communication established with Liqctld.
May 29 16:40:14 cortex coolercontrold[449998]: Initialized Liquidctl Devices: ["Corsair Lighting Node Pro"]
May 29 16:40:14 cortex coolercontrold[449998]: Initialized CPU Devices: ["Intel(R) Core(TM) i7-8700K CPU @ 3.70GHz"]
May 29 16:40:15 cortex coolercontrold[449998]: Xauthority found in file path: /run/user/1000/gdm/Xauthority
May 29 16:40:15 cortex coolercontrold[449998]: Initialized GPU Devices: ["NVIDIA GeForce RTX 2080 Ti"]
May 29 16:40:15 cortex coolercontrold[449998]: Error reading temperature value from: "/sys/class/hwmon/hwmon5"/temp1_input - No data available (os error 61)
May 29 16:40:15 cortex coolercontrold[449998]: Initialized Hwmon Devices: ["nvme0", "nvme1", "acpitz"]
May 29 16:40:15 cortex coolercontrold[449998]: Initialized Custom Sensors: []
May 29 16:40:15 cortex coolercontrold[449998]: Applying all saved device settings
May 29 16:40:15 cortex coolercontrold[449998]: API bound to IPv4 and IPv6 addresses: 127.0.0.1:11987, [::1]:11987
May 29 16:40:15 cortex coolercontrold[449998]: Daemon successfully initialized
```

However that does seem to create other issues, as after that, this gets spammed in the logs. This also happens if I manually run the executable from console, so this might be an issue with the package itself, not the daemon.
```console
May 29 16:40:16 cortex coolercontrold[449998]: Error applying scheduled speed setting: Error output received when trying to set nvidia fan speed settings. Some errors don't affect setting the fan speed. YMMV: ERROR: libGL setup error : libGL.so.1: ca>



                                               ERROR: libEGL setup error : libEGL.so.1: cannot open shared object file: No such file or directory



                                               ERROR: libEGL setup error : libEGL.so.1: cannot open shared object file: No such file or directory
May 29 16:40:18 cortex coolercontrold[449998]: Error applying scheduled speed setting: Error output received when trying to set nvidia fan speed settings. Some errors don't affect setting the fan speed. YMMV: ERROR: libGL setup error : libGL.so.1: ca>



                                               ERROR: libEGL setup error : libEGL.so.1: cannot open shared object file: No such file or directory



                                               ERROR: libEGL setup error : libEGL.so.1: cannot open shared object file: No such file or directory
May 29 16:40:19 cortex coolercontrold[449998]: Error applying scheduled speed setting: Error output received when trying to set nvidia fan speed settings. Some errors don't affect setting the fan speed. YMMV: ERROR: libGL setup error : libGL.so.1: ca>



                                               ERROR: libEGL setup error : libEGL.so.1: cannot open shared object file: No such file or directory



                                               ERROR: libEGL setup error : libEGL.so.1: cannot open shared object file: No such file or directory
May 29 16:40:20 cortex coolercontrold[449998]: Error applying scheduled speed setting: Error output received when trying to set nvidia fan speed settings. Some errors don't affect setting the fan speed. YMMV: ERROR: libGL setup error : libGL.so.1: ca>



                                               ERROR: libEGL setup error : libEGL.so.1: cannot open shared object file: No such file or directory



                                               ERROR: libEGL setup error : libEGL.so.1: cannot open shared object file: No such file or directory
May 29 16:40:21 cortex coolercontrold[449998]: Error applying scheduled speed setting: Error output received when trying to set nvidia fan speed settings. Some errors don't affect setting the fan speed. YMMV: ERROR: libGL setup error : libGL.so.1: ca>



                                               ERROR: libEGL setup error : libEGL.so.1: cannot open shared object file: No such file or directory



                                               ERROR: libEGL setup error : libEGL.so.1: cannot open shared object file: No such file or directory
May 29 16:40:22 cortex coolercontrold[449998]: Error applying scheduled speed setting: Error output received when trying to set nvidia fan speed settings. Some errors don't affect setting the fan speed. YMMV: ERROR: libGL setup error : libGL.so.1: ca>



                                               ERROR: libEGL setup error : libEGL.so.1: cannot open shared object file: No such file or directory



                                               ERROR: libEGL setup error : libEGL.so.1: cannot open shared object file: No such file or directory
May 29 16:40:23 cortex coolercontrold[449998]: Error applying scheduled speed setting: Error output received when trying to set nvidia fan speed settings. Some errors don't affect setting the fan speed. YMMV: ERROR: libGL setup error : libGL.so.1: ca>
```

but what's weird is that I have no idea where it's trying to pull the lib from?
```console
$ ldd /nix/store/racw52cqg7llndjqgndj3mr14nd7njav-coolercontrold-1.2.2/bin/coolercontrold
	linux-vdso.so.1 (0x00007ffca00f4000)
	libgcc_s.so.1 => /nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib/libgcc_s.so.1 (0x00007f8a7221c000)
	libm.so.6 => /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libm.so.6 (0x00007f8a7111d000)
	libc.so.6 => /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/libc.so.6 (0x00007f8a70f30000)
	/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/ld-linux-x86-64.so.2 => /nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib64/ld-linux-x86-64.so.2 (0x00007f8a72243000)
```

I would really like to know if there was some other easier way of testing than doing this? Maybe with overlays, but I'm not yet that familiar with them:
```nix
nixpkgs-unstable.url = "github:OPNA2608/nixpkgs/fix/coolercontrold-nvidia-package";
```

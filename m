From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: add "nvidia" to services.xserver.videoDrivers
Date: Tue, 22 Oct 2024 04:15:01 +0000
Message-ID: <344174.c2428192411@nixpkgs.nixlore.dev>
In-Reply-To: <344174@nixpkgs.nixlore.dev>
References: <344174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344174#issuecomment-2428192411
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > you tried to hardware.nvidia-toolkit-enable.enable = true; and hardware.nvidia.open = true; as well? Just in case I misunderstood.

No I can't use open source nvidia drivers. I have it set as `false`

`hardware.nvidia.open = true` doesn't work on my laptop (with intel+nvidia integrated graphics) at all

```console
$ journalctl -rb -p 0..5
Oct 22 08:29:52 iron (udev-worker)[897]: nvidia: Process '/nix/store/717iy55ncqs0wmhdkwc5fg2vci5wbmq8-bash-5.2p32/bin/bash -c 'mknod -m 666 /dev/nvidiactl c 195 255'' failed with exit code 1.
Oct 22 08:29:52 iron (udev-worker)[897]: nvidia: Process '/nix/store/717iy55ncqs0wmhdkwc5fg2vci5wbmq8-bash-5.2p32/bin/bash -c 'mknod -m 666 /dev/nvidiactl c 195 255'' failed with exit code 1.
Oct 22 08:29:52 iron kernel: NVRM: None of the NVIDIA devices were initialized.
Oct 22 08:29:52 iron kernel: NVRM: The NVIDIA probe routine failed for 1 device(s).
Oct 22 08:29:52 iron kernel: nvidia: probe of 0000:01:00.0 failed with error -1
Oct 22 08:29:52 iron kernel: NVRM: The NVIDIA GPU 0000:01:00.0 (PCI ID: 10de:134d)
                             NVRM: installed in this system is not supported by open
                             NVRM: nvidia.ko because it does not include the required GPU
                             NVRM: System Processor (GSP).
                             NVRM: Please see the 'Open Linux Kernel Modules' and 'GSP
                             NVRM: Firmware' sections in the driver README, available on
                             NVRM: the Linux graphics driver download page at
                             NVRM: www.nvidia.com.
```

the following is for when I have **hardware.nvidia.open = false;** without setting xserver.videoDrivers, it is thus the default.

```console
$ nix-shell -p inxi pciutils virtualgl --command 'inxi -G'
Graphics:
  Device-1: Intel UHD Graphics 620 driver: i915 v: kernel
  Device-2: NVIDIA GM108M [GeForce 940MX] driver: nouveau v: kernel
  Display: x11 server: X.org v: 1.21.1.13 with: Xwayland v: 24.1.3 driver:
    X: loaded: modesetting dri: iris,nouveau gpu: i915
    resolution: 1920x1080~60Hz
  API: EGL Message: No EGL data available.
  API: OpenGL v: 4.6 vendor: intel mesa v: 24.2.4 renderer: Mesa Intel UHD
    Graphics 620 (KBL GT2)
```

and `services.xserver.videoDrivers = [ "nvidia" ]` doesn't let me start x11 either.

I've just realised, after switching back to before this pr, nvidia-container-toolkit was never working in the first place. (I just enabled it and left it there sitting in my config)

```console
$ systemctl status nvidia-container-toolkit-cdi-generator.service
● nvidia-container-toolkit-cdi-generator.service - Container Device Interface (CDI) for Nvidia generator
     Loaded: loaded (/etc/systemd/system/nvidia-container-toolkit-cdi-generator.service; enabled; preset: ignored)
     Active: active (exited) since Tue 2024-10-22 09:17:03 IST; 21min ago
 Invocation: 30315690a8244d598da69e0bbfd8a9f9
    Process: 993 ExecStart=/nix/store/dj6j7ipi2dnp167gdi285asylmbjz87w-nvidia-cdi-generator/bin/nvidia-cdi-generator (code=exited, status=0/SUCCESS)
   Main PID: 993 (code=exited, status=0/SUCCESS)
         IP: 0B in, 0B out
   Mem peak: 23.6M
        CPU: 75ms

Oct 22 09:17:03 iron systemd[1]: Starting Container Device Interface (CDI) for Nvidia generator...
Oct 22 09:17:03 iron nvidia-cdi-generator[1013]: time="2024-10-22T09:17:03+05:30" level=info msg="Auto-detected mode as \"nvml\""
Oct 22 09:17:03 iron nvidia-cdi-generator[1013]: time="2024-10-22T09:17:03+05:30" level=error msg="failed to generate CDI spec: failed to create device CDI specs: failed to initialize NVML: ERROR_LIBRARY_NOT_FOUND"
Oct 22 09:17:03 iron systemd[1]: Finished Container Device Interface (CDI) for Nvidia generator.
```

I guess you don't have to worry, since it looks like my gpu is not supported? so I am happy with disabling `nvidia-container-toolkit`

If this is delving into off-topic I can provide more info on matrix.
edit: looking at https://github.com/NixOS/nixpkgs/issues/7696 I'll try the solutions provided there.
edit: tried `videoDrivers = [ "intel" "nvidia" ]` doesn't let me start x either.

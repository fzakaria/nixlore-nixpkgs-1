From: "alexneargarder" <alexneargarder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: softdep on nvidia-uvm fails with the open driver (breaks CUDA)
Date: Sun, 15 Feb 2026 22:55:29 +0000
Message-ID: <334180.c3905333525@nixpkgs.nixlore.dev>
In-Reply-To: <334180@nixpkgs.nixlore.dev>
References: <334180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334180#issuecomment-3905333525
X-GitHub-Login: alexneargarder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing an intermittent boot failure loading nvidia_uvm via boot.kernelModules on kernel 6.18.10 with hardware.nvidia.open = true and driver 580.126.09. It seems to have started after I updated to the newer kernel version. I was previously on 6.12.69, and I don't believe I ever ran into the issue on that version.

The module fails with "Cannot allocate memory", although it's somewhat rare. I only saw 2 failures in 9 boots in my testing. When it fails, CUDA seems to be broken until I manually run modprobe to fix it.

To answer the question about nvidia_uvm / nvidia-uvm in the logs, the only occurrence is the failed insertion itself. There are no kernel dmesg references to nvidia_uvm at all on failed boots. On failed boots, systemd-modules-load tries to insert nvidia_uvm before the nvidia base driver has even started initializing:

```
# Failed boot (kernel 6.18.10) - nvidia_uvm before nvidia driver
Feb 15 12:31:57.623047 systemd-modules-load[1054]: Failed to insert module 'nvidia_uvm': Cannot allocate memory
Feb 15 12:31:57.737822 kernel: nvidia-nvlink: Nvlink Core is being initialized, major device number 236
Feb 15 12:31:57.752833 kernel: NVRM: loading NVIDIA UNIX Open Kernel Module for x86_64  580.126.09

# Successful boot (kernel 6.18.10) - nvidia_uvm after nvidia driver
Feb 15 12:26:49.696567 kernel: nvidia-nvlink: Nvlink Core is being initialized, major device number 236
Feb 15 12:26:49.710563 kernel: NVRM: loading NVIDIA UNIX Open Kernel Module for x86_64  580.126.09
Feb 15 12:26:50.817616 systemd-modules-load[1057]: Inserted module 'nvidia_uvm'

# Successful boot (kernel 6.12.69) - nvidia_uvm after nvidia driver
Feb 09 00:15:46.728    kernel: nvidia-nvlink: Nvlink Core is being initialized, major device number 236
Feb 09 00:15:46.744    kernel: NVRM: loading NVIDIA UNIX Open Kernel Module for x86_64  580.126.09
Feb 09 00:15:48         systemd-modules-load[1057]: Inserted module 'nvidia_uvm'
```

On successful boots nvidia_uvm loads ~1.1-1.3s after the nvidia driver starts. On the failed boots it tries ~0.1s before the driver starts. Seems like a race condition in boot ordering.

System: NixOS unstable, RTX 5090, AMD Ryzen 9 9950X3D, hardware.nvidia.open = true, driver 580.126.09, kernel 6.18.10.

From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vfkit 0.6.0 on x86_64-darwin
Date: Tue, 14 Jan 2025 22:14:15 +0000
Message-ID: <373493.c2591210255@nixpkgs.nixlore.dev>
In-Reply-To: <373493@nixpkgs.nixlore.dev>
References: <373493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373493#issuecomment-2591210255
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. I managed to build vfkit with `doCheck = false`, then ran the command you provided with NixOS iso image but somehow I get "no such file or directory" error... see the below command and its output. Is this about the iso? The file exists for sure. I feel like I'm making an obvious mistake but for the life of me I cannot tell where it is 😅
```bash
❯ vfkit \
    --bootloader "efi" \
    --device "usb-mass-storage,path=/Users/konrad/Downloads/nixos-gnome-24.11.713099.67e9c8808988-x86_64-linux.iso,readonly" \
    --device virtio-net,nat \
    --device virtio-serial,stdio \
    --device virtio-rng \
    --device virtio-gpu,width=1920,height=1080 \
    --device virtio-input,pointing \
    --device virtio-input,keyboard \
    --gui
INFO[0000] &{1 512    {[efi] true}  [usb-mass-storage,path=/Users/konrad/Downloads/nixos-gnome-24.11.713099.67e9c8808988-x86_64-linux.iso,readonly virtio-net,nat virtio-serial,stdio virtio-rng virtio-gpu,width=1920,height=1080 virtio-input,pointing virtio-input,keyboard] none://  true }
INFO[0000] boot parameters: &{EFIVariableStorePath: CreateVariableStore:false}
INFO[0000]
INFO[0000] virtual machine parameters:
INFO[0000]      vCPUs: 1
INFO[0000]      memory: 512 MiB
INFO[0000]
Error: stat : no such file or directory
Usage:
  vfkit [flags]

Flags:
  -b, --bootloader strings      bootloader configuration (default [])
  -c, --cpus uint               number of virtual CPUs (default 1)
  -d, --device stringArray      devices
      --gui                     display the contents of the virtual machine onto a graphical user interface
  -h, --help                    help for vfkit
      --ignition string         path to the ignition file
  -i, --initrd string           path to the virtual machine initrd
  -k, --kernel string           path to the virtual machine Linux kernel
  -C, --kernel-cmdline string   Linux kernel command line
      --log-level string        set log level
  -m, --memory uint             virtual machine RAM size in mibibytes (default 512)
      --restful-uri string      URI address for RESTful services (default "none://")
  -t, --timesync string         sync guest time when host wakes up from sleep
  -v, --version                 version for vfkit

stat : no such file or directory
```

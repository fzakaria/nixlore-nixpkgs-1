From: "TheMuso" <TheMuso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qemu fails to start when told to use bridged networking.
Date: Wed, 15 May 2024 04:58:05 +0000
Message-ID: <311807.c2111586013@nixpkgs.nixlore.dev>
In-Reply-To: <311807@nixpkgs.nixlore.dev>
References: <311807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311807#issuecomment-2111586013
X-GitHub-Login: TheMuso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the output I get when attempting to run a VM. It is the same with and without your suggested Nix configuration change.

```
[themuso@barton:~/VMs]$ quickemu --vm ./nixos-23.11-minimal.conf 
~/VMs ~/VMs
Quickemu 4.9.4 using /nix/store/rp0r6rfw5imlgz8x9w54n2w3jq8bg37b-qemu-8.2.3/bin/qemu-system-x86_64 v8.2.3
 - Host:     NixOS 24.05 (Uakari) running Linux 6.8 (barton)
 - CPU:      AMD Ryzen 5 2600X Six-Core Processor
 - CPU VM:   1 Socket(s), 2 Core(s), 2 Thread(s), 8G RAM
 - BOOT:     EFI (Linux), OVMF (/nix/store/46gqm6dd7g25jrgcsf9044s0cbg9jnl7-OVMF-202402-fd/FV/OVMF_CODE.fd), SecureBoot (off).
 - Disk:     nixos-23.11-minimal/disk.qcow2 (32G)
             Just created, booting from nixos-23.11-minimal/latest-nixos-minimal-x86_64-linux.iso
 - Boot ISO: nixos-23.11-minimal/latest-nixos-minimal-x86_64-linux.iso
 - Display:  SDL, virtio-vga-gl, GL (on), VirGL (on)
 - Sound:    intel-hda
 - ssh:      On host:  ssh user@localhost -p 22220
 - WebDAV:   On guest: dav://localhost:9843/
 - 9P:       On guest: sudo mount -t 9p -o trans=virtio,version=9p2000.L,msize=104857600 Public-themuso ~/Public
 - Network:  Bridged (br0)
 - Monitor:  On host:  nc -U "nixos-23.11-minimal/nixos-23.11-minimal-monitor.socket"
             or     :  socat -,echo=0,icanon=0 unix-connect:nixos-23.11-minimal/nixos-23.11-minimal-monitor.socket
 - Serial:   On host:  nc -U "nixos-23.11-minimal/nixos-23.11-minimal-serial.socket"
             or     :  socat -,echo=0,icanon=0 unix-connect:nixos-23.11-minimal/nixos-23.11-minimal-serial.socket
cat: nixos-23.11-minimal/nixos-23.11-minimal.pid: No such file or directory
 - Process:  Starting ./nixos-23.11-minimal.conf as nixos-23.11-minimal ()
```

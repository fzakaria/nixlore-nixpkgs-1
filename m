From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhsrvany: init at 1.1
Date: Thu, 03 Oct 2024 09:36:01 +0000
Message-ID: <345977.c2390959309@nixpkgs.nixlore.dev>
In-Reply-To: <345977@nixpkgs.nixlore.dev>
References: <345977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345977#issuecomment-2390959309
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
qemu-img create -f qcow2 -b WinDev2404Eval.vhdx -o backing_fmt=vhdx overlay.qcow2

time virt-v2v-in-place -i disk ~/Downloads/vhdx/overlay.qcow2 
[   0.0] Setting up the source: -i disk /home/lukas/Downloads/vhdx/overlay.qcow2
[   1.0] Opening the source
[   4.1] Inspecting the source
[   6.0] Checking for sufficient free disk space in the guest
[   6.0] Converting Windows 10 Enterprise Evaluation to run on KVM
.virt-v2v-in-place-wrapped: This guest has virtio drivers installed.
[  10.3] Mapping filesystem data to avoid copying unused and blank areas
[  12.0] Closing the overlay
[  12.1] Assigning disks to buses
[  12.1] Checking if the guest needs BIOS or UEFI to boot
.virt-v2v-in-place-wrapped: This guest requires UEFI on the target to boot.
[  12.1] Finishing off

real    0m12,148s
user    0m9,569s
sys     0m7,511s         
```

I tested this locally with a working `virt-v2v` install. Both `pnp_wait.exe` & `rhsrvany.exe` are installed to "C:\Program Files\Guestfs\Firstboot" and the guest can be booted with virtio devices [libvirt-v2v-win11.xml](https://gist.github.com/lukts30/7fb4321f72e7a086b48837f8cae29887) .
INACCESSIBLE_BOOT_DEVICE problem **does not** happen.

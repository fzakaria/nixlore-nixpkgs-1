From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-v2v: init at 2.6.0
Date: Thu, 17 Oct 2024 18:31:50 +0000
Message-ID: <346205.c2420262512@nixpkgs.nixlore.dev>
In-Reply-To: <346205@nixpkgs.nixlore.dev>
References: <346205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346205#issuecomment-2420262512
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested for the main use case that I have: converting Windows VM to run on KVM.

Without a fix for https://github.com/NixOS/nixpkgs/issues/280881
```
[   0.0] Setting up the source: -i disk /home/lukas/Downloads/vhdx/overlay.qcow2
[   1.0] Opening the source
[   5.6] Inspecting the source
.virt-v2v-in-place-wrapped: error: libguestfs error: inspect_get_build_id: 
dispatch_incoming_message: unknown procedure number 513, set 
LIBGUESTFS_PATH to point to the matching libguestfs appliance directory

If reporting bugs, run .virt-v2v-in-place-wrapped with debugging enabled 
and include the complete output:

  .virt-v2v-in-place-wrapped -v -x [...]

real    0m7,953s
user    0m4,426s
sys     0m1,706s
```

But after setting `LIBGUESTFS_PATH` to work around https://github.com/NixOS/nixpkgs/issues/280881
Or using [libguestfs-appliance: 1.46.0 -> 1.54.0](https://github.com/NixOS/nixpkgs/pull/349339/commits/56d40c83cfcc1917c1792a1c66118cafaf9b02e1) from #349339

```
[   0.0] Setting up the source: -i disk /home/lukas/Downloads/vhdx/overlay.qcow2
[   1.0] Opening the source
[   5.0] Inspecting the source
[   7.2] Checking for sufficient free disk space in the guest
[   7.2] Converting Windows 10 Enterprise Evaluation (win11) to run on KVM
.virt-v2v-in-place-wrapped: This guest has virtio drivers installed.
[  11.6] Setting a random seed
.virt-v2v-in-place-wrapped: warning: random seed could not be set for this 
type of guest
[  11.6] SELinux relabelling
[  12.0] Mapping filesystem data to avoid copying unused and blank areas
[  13.4] Closing the overlay
[  13.5] Assigning disks to buses
[  13.5] Checking if the guest needs BIOS or UEFI to boot
.virt-v2v-in-place-wrapped: This guest requires UEFI on the target to boot.
[  13.5] Finishing off

real    0m13,507s
user    0m10,904s
sys     0m5,426s
```

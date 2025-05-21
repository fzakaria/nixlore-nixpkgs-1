From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add support for secure boot through sbctl
Date: Wed, 21 May 2025 16:19:40 +0000
Message-ID: <408387.c2898537369@nixpkgs.nixlore.dev>
In-Reply-To: <408387@nixpkgs.nixlore.dev>
References: <408387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408387#issuecomment-2898537369
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@programmerlexi
```
2025-05-21T16:16:51.1047638Z nixos-disk-image> EFER=0000000000000000
2025-05-21T16:16:51.1049274Z nixos-disk-image> Code=qemu-system-x86_64: ../hw/core/cpu-sysemu.c:76: cpu_asidx_from_attrs: Assertion `ret < cpu->num_ases && ret >= 0' failed.
2025-05-21T16:16:56.8998890Z nixos-disk-image> [2025-05-21T16:16:56Z INFO  virtiofsd] Client disconnected, shutting down
2025-05-21T16:16:56.9006575Z nixos-disk-image> ./run-vm: line 7:  1321 Aborted                 (core dumped) /nix/store/di4hzqmfazfialzlxh3yj2qz5mzs3pn0-qemu-host-cpu-only-9.2.3/bin/qemu-system-x86_64 -machine accel=kvm:tcg -cpu max -nographic -no-reboot -device virtio-rng-pci -chardev socket,id=store,path=virtio-store.sock -device vhost-user-fs-pci,chardev=store,tag=store -chardev socket,id=xchg,path=virtio-xchg.sock -device vhost-user-fs-pci,chardev=xchg,tag=xchg -drive file=nixos.raw,if=virtio,cache=unsafe,werror=report -kernel /nix/store/c892fga3andp2gg54ixp1hkv3xr40yyg-linux-6.12.29/bzImage -initrd /nix/store/z5g8jmyb4ay6aygws9x0wk7hv3az699x-initrd/initrd -append "console=ttyS0 panic=1 command=/nix/store/lx2swgdld6a072gdhbg1rl5608h130gz-vm-run-stage2 mountDisk= loglevel=4" -drive if=pflash,format=raw,unit=0,readonly=on,file=/nix/store/kqbqcgmgzijkp18plcx1qwlz7p5jcq0b-OVMF-202411-fd/FV/OVMF_CODE.fd -drive if=pflash,format=raw,unit=1,file=$efiVars -machine q35,smm=on -global driver=cfi.pflash01,property=secure,value=on -m 1024 -object memory-backend-memfd,id=mem,size=1024M,share=on -machine memory-backend=mem -smp cpus=4
2025-05-21T16:16:59.4164177Z error: builder for '/nix/store/9xw96j96x0razqi3m5fdq1zqmqhmjys7-nixos-disk-image.drv' failed with exit code 134;
2025-05-21T16:16:59.4164751Z        last 25 log lines:
2025-05-21T16:16:59.4165113Z        > WARNING: Image format was not specified for 'nixos.raw' and probing guessed raw.
2025-05-21T16:16:59.4165749Z        >          Automatically detecting the format is dangerous for raw images, write operations on block 0 will be restricted.
2025-05-21T16:16:59.4166308Z        >          Specify the 'raw' format explicitly to remove the restrictions.
2025-05-21T16:16:59.4166722Z        > EFI stub: Loaded initrd from LINUX_EFI_INITRD_MEDIA_GUID device path
2025-05-21T16:16:59.4167092Z        > KVM: entry failed, hardware error 0xffffffff
2025-05-21T16:16:59.4167394Z        > EAX=00000000 EBX=b7e03d38 ECX=000000b2 EDX=000000b2
2025-05-21T16:16:59.4167707Z        > ESI=00000000 EDI=00000058 EBP=b7e03ca0 ESP=b7e03c78
2025-05-21T16:16:59.4168041Z        > EIP=00008000 EFL=00000002 [-------] CPL=0 II=0 A20=1 SMM=1 HLT=0
2025-05-21T16:16:59.4168363Z        > ES =0000 00000000 ffffffff 00809300
2025-05-21T16:16:59.4168613Z        > CS =f900 3eff9000 ffffffff 00809300
2025-05-21T16:16:59.4168850Z        > SS =0000 00000000 ffffffff 00809300
2025-05-21T16:16:59.4169074Z        > DS =0000 00000000 ffffffff 00809300
2025-05-21T16:16:59.4169300Z        > FS =0000 00000000 ffffffff 00809300
2025-05-21T16:16:59.4169528Z        > GS =0000 00000000 ffffffff 00809300
2025-05-21T16:16:59.4170279Z        > LDT=0000 00000000 00000000 00000000
2025-05-21T16:16:59.4170545Z        > TR =0040 645b9000 00004087 00008b00
2025-05-21T16:16:59.4170781Z        > GDT=     645b7000 0000007f
2025-05-21T16:16:59.4171006Z        > IDT=     00000000 00000000
2025-05-21T16:16:59.4171255Z        > CR0=00050032 CR2=3c1ff000 CR3=01f0c002 CR4=00000000
2025-05-21T16:16:59.4171626Z        > DR0=0000000000000000 DR1=0000000000000000 DR2=0000000000000000 DR3=0000000000000000
2025-05-21T16:16:59.4171994Z        > DR6=00000000ffff0ff0 DR7=0000000000000400
2025-05-21T16:16:59.4172236Z        > EFER=0000000000000000
2025-05-21T16:16:59.4173070Z        > Code=qemu-system-x86_64: ../hw/core/cpu-sysemu.c:76: cpu_asidx_from_attrs: Assertion `ret < cpu->num_ases && ret >= 0' failed.
2025-05-21T16:16:59.4173662Z        > [2025-05-21T16:16:56Z INFO  virtiofsd] Client disconnected, shutting down
2025-05-21T16:16:59.4177415Z        > ./run-vm: line 7:  1321 Aborted                 (core dumped) /nix/store/di4hzqmfazfialzlxh3yj2qz5mzs3pn0-qemu-host-cpu-only-9.2.3/bin/qemu-system-x86_64 -machine accel=kvm:tcg -cpu max -nographic -no-reboot -device virtio-rng-pci -chardev socket,id=store,path=virtio-store.sock -device vhost-user-fs-pci,chardev=store,tag=store -chardev socket,id=xchg,path=virtio-xchg.sock -device vhost-user-fs-pci,chardev=xchg,tag=xchg -drive file=nixos.raw,if=virtio,cache=unsafe,werror=report -kernel /nix/store/c892fga3andp2gg54ixp1hkv3xr40yyg-linux-6.12.29/bzImage -initrd /nix/store/z5g8jmyb4ay6aygws9x0wk7hv3az699x-initrd/initrd -append "console=ttyS0 panic=1 command=/nix/store/lx2swgdld6a072gdhbg1rl5608h130gz-vm-run-stage2 mountDisk= loglevel=4" -drive if=pflash,format=raw,unit=0,readonly=on,file=/nix/store/kqbqcgmgzijkp18plcx1qwlz7p5jcq0b-OVMF-202411-fd/FV/OVMF_CODE.fd -drive if=pflash,format=raw,unit=1,file=$efiVars -machine q35,smm=on -global driver=cfi.pflash01,property=secure,value=on -m 1024 -object memory-backend-memfd,id=mem,size=1024M,share=on -machine memory-backend=mem -smp cpus=4
2025-05-21T16:16:59.4181616Z        For full logs, run 'nix log /nix/store/9xw96j96x0razqi3m5fdq1zqmqhmjys7-nixos-disk-image.drv'.
```
Again, succeeded locally, not sure why this particular test is being flaky on GitHub Actions.

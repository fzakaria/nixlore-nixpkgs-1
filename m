From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable MS-compatible secure boot with OVMF
Date: Tue, 30 Jan 2024 21:59:52 +0000
Message-ID: <284874.c1917966545@nixpkgs.nixlore.dev>
In-Reply-To: <284874@nixpkgs.nixlore.dev>
References: <284874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284874#issuecomment-1917966545
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this command line:

```
qemu-system-x86_64 -enable-kvm -m 4096 -smp 2 --chardev socket,id=chrtpm,path=/home/shlevy/test/state/tpm/tpm.sock -tpmdev emulator,id=tpm0,chardev=chrtpm -device tpm-tis,tpmdev=tpm0 -drive file=/home/shlevy/test/state/disk.qcow2,format=qcow2,if=virtio -machine q35,smm=on,accel=kvm -global driver=cfi.pflash01,property=secure,value=on -drive if=pflash,format=raw,unit=0,file=/nix/store/gkxgm7c45qirdr7gr6ispdwn7jj54vjx-OVMF-202311-fd/FV/OVMF_CODE.ms.fd,readonly=on -drive if=pflash,format=raw,unit=1,file=/home/shlevy/test/state/OVMF_VARS.ms.fd -nic user,model=virtio-net-pci,smb=/home/shlevy/test -cdrom /home/shlevy/Downloads/ubuntu-23.10.1-desktop-amd64.iso
```

I was able to add a boot entry (using `efibootmgr` on the Ubuntu livecd), fully terminate the VM, start it back up, and see the entry remain.

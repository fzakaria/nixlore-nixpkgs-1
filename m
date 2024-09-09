From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_installer_&_nixos-generate-config_don=E2=80=99t_work_?= =?utf-8?q?with_QEMU_vIOMMU?=
Date: Mon, 09 Sep 2024 10:09:11 +0000
Message-ID: <340086.c2337694941@nixpkgs.nixlore.dev>
In-Reply-To: <340086@nixpkgs.nixlore.dev>
References: <340086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340086#issuecomment-2337694941
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does one simulate this with plain qemu?

I have literally no idea on how to do that, as I only use QEMU via Proxmox interface. But maybe the command line that Proxmox ultimately executes might be helpful? (I replaced sensitive data and ids)

```
/usr/bin/kvm -id 111 -name nixtest,debug-threads=on -no-shutdown -chardev socket,id=qmp,path=/var/run/qemu-server/111.qmp,server=on,wait=off -mon chardev=qmp,mode=control -chardev socket,id=qmp-event,path=/var/run/qmeventd.sock,reconnect=5 -mon chardev=qmp-event,mode=control -pidfile /var/run/qemu-server/111.pid -daemonize -smbios type=1,uuid=e255bb8e-d3c1-4773-a987-71c1957366c8 -drive if=pflash,unit=0,format=raw,readonly=on,file=/usr/share/pve-edk2-firmware//OVMF_CODE_4M.secboot.fd -drive if=pflash,unit=1,id=drive-efidisk0,format=raw,file=/dev/zvol/pve/Usedata/VMs/vm-111-disk-0,size=540672 -smp 4,sockets=1,cores=4,maxcpus=4 -nodefaults -boot menu=on,strict=on,reboot-timeout=1000,splash=/usr/share/qemu-server/bootsplash.jpg -vnc unix:/var/run/qemu-server/111.vnc,password=on -cpu host,+kvm_pv_eoi,+kvm_pv_unhalt -m 16384 -object memory-backend-ram,id=ram-node0,size=16384M -numa node,nodeid=0,cpus=0-3,memdev=ram-node0 -object iothread,id=iothread-virtioscsi0 -readconfig /usr/share/qemu-server/pve-q35-4.0.cfg -device vmgenid,guid=f3366558-c223-4987-a816-be7bbc12e4d6 -device usb-tablet,id=tablet,bus=ehci.0,port=1 -device VGA,id=vga,bus=pcie.0,addr=0x1 -chardev socket,path=/var/run/qemu-server/111.qga,server=on,wait=off,id=qga0 -device virtio-serial,id=qga0,bus=pci.0,addr=0x8 -device virtserialport,chardev=qga0,name=org.qemu.guest_agent.0 -object rng-random,filename=/dev/urandom,id=rng0 -device virtio-rng-pci,rng=rng0,max-bytes=1024,period=1000,bus=pci.1,addr=0x1d -device virtio-balloon-pci,id=balloon0,bus=pci.0,addr=0x3,free-page-reporting=on -iscsi initiator-name=iqn.1993-08.org.debian:01:e744c39177a4 -device virtio-scsi-pci,id=virtioscsi0,bus=pci.3,addr=0x1,iothread=iothread-virtioscsi0 -drive file=/dev/zvol/pve/Usedata/VMs/vm-111-disk-1,if=none,id=drive-scsi0,discard=on,format=raw,cache=none,aio=io_uring,detect-zeroes=unmap -device scsi-hd,bus=virtioscsi0.0,channel=0,scsi-id=0,lun=0,drive=drive-scsi0,id=scsi0,rotation_rate=1,bootindex=101 -device virtio-scsi-pci,id=virtioscsi1,bus=pci.3,addr=0x2 -drive file=/var/lib/vz/template/iso/nixos-minimal-24.05.3642.883180e6550c-x86_64-linux.iso,if=none,id=drive-scsi1,media=cdrom,aio=io_uring -device scsi-cd,bus=virtioscsi1.0,channel=0,scsi-id=0,lun=1,drive=drive-scsi1,id=scsi1,bootindex=100 -netdev type=tap,id=net0,ifname=tap111i0,script=/var/lib/qemu-server/pve-bridge,downscript=/var/lib/qemu-server/pve-bridgedown,vhost=on -device virtio-net-pci,mac=BC:24:11:1D:8E:2E,netdev=net0,bus=pci.0,addr=0x12,id=net0,rx_queue_size=1024,tx_queue_size=256,bootindex=102 -device virtio-iommu-pci -machine type=q35+pve0
```

Or you might utilize nested virtualization as setting up a Proxmox (which is enough for testing purposes) is a matter "inserting ISO & pressing okay until a WebUI starts" which is possible in 3 to 5 minutes.

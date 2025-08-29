From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `talosctl cluster create --provisioner qemu` stuck at "waiting for API"
Date: Fri, 29 Aug 2025 11:05:12 +0000
Message-ID: <358185.c3236659908@nixpkgs.nixlore.dev>
In-Reply-To: <358185@nixpkgs.nixlore.dev>
References: <358185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358185#issuecomment-3236659908
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see an issue with the vmlinuz file not being found, and qemu failing to execute:
```
❯ tail .talos/clusters/talos-default/talos-default-{worker,controlplane}*.log
==> .talos/clusters/talos-default/talos-default-worker-1.log <==
starting /etc/profiles/per-user/flokli/bin/qemu-system-x86_64 with args:
-m 2048 -smp cpus=2 -cpu max -nographic -netdev tap,id=net0,ifname=tap0,script=no,downscript=no -device virtio-net-pci,netdev=net0,mac=3a:89:8a:6e:72:2d -device virtio-rng-pci -device virtio-balloon,deflate-on-oom=on -monitor unix:/home/flokli/.talos/clusters/talos-default/talos-default-worker-1.monitor,server,nowait -no-reboot -boot order=cd,reboot-timeout=5000 -smbios type=1,uuid=5f4cc125-9a7a-4b94-884d-fb0f6d7519ee -chardev socket,path=/home/flokli/.talos/clusters/talos-default/talos-default-worker-1.sock,server=on,wait=off,id=qga0 -device virtio-serial -device virtserialport,chardev=qga0,name=org.qemu.guest_agent.0 -device i6300esb,id=watchdog0 -watchdog-action pause -drive id=virtio0,format=raw,if=none,file=/home/flokli/.talos/clusters/talos-default/talos-default-worker-1-0.disk,cache=none -device virtio-blk-pci,drive=virtio0,logical_block_size=512,physical_block_size=512 -machine q35,accel=kvm,smm=on -drive file=/home/flokli/.talos/clusters/talos-default/talos-default-worker-1-flash0.img,format=raw,if=pflash -drive file=/home/flokli/.talos/clusters/talos-default/talos-default-worker-1-flash1.img,format=raw,if=pflash -kernel _out/vmlinuz-amd64 -initrd _out/initramfs-amd64.xz -append init_on_alloc=1 slab_nomerge pti=on consoleblank=0 nvme_core.io_timeout=4294967295 printk.devkmsg=on ima_template=ima-ng ima_appraise=fix ima_hash=sha512 selinux=1 console=ttyS0 reboot=k panic=1 talos.shutdown=halt talos.platform=metal talos.config=http://10.5.0.1:40017/config.yaml -smbios type=11,value=io.systemd.stub.kernel-cmdline-extra=console=ttyS0 talos.config=http://10.5.0.1:40017/config.yaml
qemu: could not open kernel file '_out/vmlinuz-amd64': No such file or directory
process exited with error exit status 1

==> .talos/clusters/talos-default/talos-default-controlplane-1.log <==
starting /etc/profiles/per-user/flokli/bin/qemu-system-x86_64 with args:
-m 2048 -smp cpus=2 -cpu max -nographic -netdev tap,id=net0,ifname=tap0,script=no,downscript=no -device virtio-net-pci,netdev=net0,mac=92:f4:b9:4c:01:87 -device virtio-rng-pci -device virtio-balloon,deflate-on-oom=on -monitor unix:/home/flokli/.talos/clusters/talos-default/talos-default-controlplane-1.monitor,server,nowait -no-reboot -boot order=cd,reboot-timeout=5000 -smbios type=1,uuid=778e115a-65e9-479a-949f-5b77a99039e9 -chardev socket,path=/home/flokli/.talos/clusters/talos-default/talos-default-controlplane-1.sock,server=on,wait=off,id=qga0 -device virtio-serial -device virtserialport,chardev=qga0,name=org.qemu.guest_agent.0 -device i6300esb,id=watchdog0 -watchdog-action pause -drive id=virtio0,format=raw,if=none,file=/home/flokli/.talos/clusters/talos-default/talos-default-controlplane-1-0.disk,cache=none -device virtio-blk-pci,drive=virtio0,logical_block_size=512,physical_block_size=512 -machine q35,accel=kvm,smm=on -drive file=/home/flokli/.talos/clusters/talos-default/talos-default-controlplane-1-flash0.img,format=raw,if=pflash -drive file=/home/flokli/.talos/clusters/talos-default/talos-default-controlplane-1-flash1.img,format=raw,if=pflash -kernel _out/vmlinuz-amd64 -initrd _out/initramfs-amd64.xz -append init_on_alloc=1 slab_nomerge pti=on consoleblank=0 nvme_core.io_timeout=4294967295 printk.devkmsg=on ima_template=ima-ng ima_appraise=fix ima_hash=sha512 selinux=1 console=ttyS0 reboot=k panic=1 talos.shutdown=halt talos.platform=metal talos.config=http://10.5.0.1:45749/config.yaml -smbios type=11,value=io.systemd.stub.kernel-cmdline-extra=console=ttyS0 talos.config=http://10.5.0.1:45749/config.yaml
qemu: could not open kernel file '_out/vmlinuz-amd64': No such file or directory
process exited with error exit status 1
```
I assume there's something going wrong with fetching the corresponding vmlinuz file, and the path to it. Do you want to dig further?

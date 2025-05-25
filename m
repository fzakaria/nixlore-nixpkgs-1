From: "lierdakil" <lierdakil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 25.05: failure to find GPT partitions during stage-1 boot
Date: Sun, 25 May 2025 03:02:53 +0000
Message-ID: <410697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410697
X-GitHub-Login: lierdakil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what category this bug report falls into, but I'm having trouble booting a system on 25.05 -- while 24.11 worked absolutely fine.

The system in question uses GRUB2 BIOS boot from GPT-partitioned drives. Additionally, it's using mdraid with v0.90 metadata on some of the partitions, including the last partition.

During stage-1 boot, only /dev/sda &c are detected, /dev/sd*{1,2,3} are not.

The issue is additionally compounded by v0.90 metadata, which assembles an array from raw drives.

Manually stopping the bogus mdadm array and running `partprobe /dev/sd*` from `debug1devices` shell does work, so I was ultimately able to work around the issue with the following:

```nix
{
  boot.initrd.preLVMCommands = ''
    mdadm --stop --scan
    partprobe /dev/sd*
    mdadm --assemble --scan
  '';
}
```

But this is obviously not ideal.

Not sure whose fault it ultimately is.

Other things I've tried that don't work:

 ```nix
{
  boot.initrd.systemd.enable = true;
  boot.initrd.systemd.root = "gpt-auto";
}
```

 ```nix
{
  boot.kernelParams = [ "systemd.gpt_auto=1" ];
}
```

Both together

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410697

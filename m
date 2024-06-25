From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing preLVM LUKS devices should not be a fatal error in initrd stage1
Date: Tue, 25 Jun 2024 00:17:40 +0000
Message-ID: <322295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322295
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My system's storage is configured as dm-raid on LVM on LUKS. Each of my physical disks contains a LUKS partition whose plaintext is an LVM PV. All of these PVs are collected into a single VG, and then I use LVM RAID to create LVs (including one for the root filesystem) that span all PVs using RAID6. My `configuration.nix` looks like this:

```nix
boot.initrd.kernelModules = [ "dm-snapshot" "dm-raid" ];

boot.initrd.luks.devices = {
  "crypt0" = {
    device = "/dev/disk/by-uuid/57306d20-0cea-47f4-a5e4-7a51737829cf";
    preLVM = true;
    allowDiscards = true;
  };
  "crypt1" = {
    device = "/dev/disk/by-uuid/b50f7a53-c56c-4050-b093-8da80be683df";
    preLVM = true;
    allowDiscards = true;
  };

  # ... and five more stanzas similar to the above for crypt2 through crypt6.
};

fileSystems."/" = { 
  device = "/dev/disk/by-uuid/ecbaded6-6118-455d-b48a-24a493dc6631";
  fsType = "ext4";
};

fileSystems."/boot" = { 
  device = "/dev/disk/by-uuid/B2FC-DB33";
  fsType = "vfat";
};
```

Recently one of my drives was throwing errors in dmesg, so I shut the system down, removed that drive, replaced it with an unformatted spare, and powered the system back on, expecting to be able to boot from the degraded array and then initialize the replacement drive and add it to the array. Instead, I found that the initrd script refused to continue past stage 1 on account of the missing disk. In order to unwedge my system, I had to boot from rescue media, repair the RAID array, edit my `configuration.nix` to update it to the new LUKS volume's UUID, and rebuild the initrd. None of this should have been necessary, since if the initrd script had simply continued past the error, it could have mounted the root volume without any trouble.


# Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.35, NixOS, 24.05 (Uakari), 24.05.2028.e4509b3a560c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(dfranke): `"nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322295

From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] limine: 9.0.1 -> 9.2.0, update licenses, enable BIOS, run NixOS tests, migrate to finalAttrs
Date: Mon, 17 Mar 2025 10:58:16 +0000
Message-ID: <389272.c2729068634@nixpkgs.nixlore.dev>
In-Reply-To: <389272@nixpkgs.nixlore.dev>
References: <389272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389272#issuecomment-2729068634
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to test this on a BIOS system, but wasn't successful. It's pretty close to working though I think!

Firstly, the test I performed:
 - MBR partition table (not GPT, which I think would work better)
 - MBR install
 - Replacing GRUB
 - NVME primary disk with a separate /boot on ext4 as the first partition
 - Installing as a replacement to GRUB, which was already installed to the MBR
 - BIOS is Coreboot with SeaBIOS as a payload, and it correctly loads the MBR and stage2
 - Stage3 however could not be loaded
 - Configuration files seem to have been generated correctly
 - BIOS bootloader `limine-bios.sys` seems to be installed in the correct place

In more detail: I managed to get the system to load stage 2 but not stage 3, as it couldn't find the `limine-bios.sys` on my `/boot` partition. I verified it was there in a location Limine should be able to find it (`/limine/limine-bios.sys`).

I did notice a bug in the `boot.loader.limine` module, in that the indentation of the python script doing the install seems to be indented too far for the `subprocess.Popen` to run, unless the `forceMbr` option is true. This seems like a bug, and as a result, I could only get Limine to install in a BIOS mode if I set `forceMbr`.

To address the stage3 not being able to load, I tried manually setting the partition index using `partitionIndex`, but this did not help. If I recall this setting correctly, this is to help with GPT partition embedding though. It's possible for MBR to work, the first partition might need some more padding before it starts, as IIRC Limine is larger than GRUB and requires some extra space before the boot partition to work correctly? But this is just a theory. I can test this some more tomorrow.

I'll also do a test with a GPT partition table tomorrow and see if that works better. But thought I'd just share the above as I think the bug with the install script is an easy fix:

```
        if config('forceMbr'):
            limine_deploy_args += '--force-mbr'
            try:
                subprocess.run(limine_deploy_args)
            except:
                raise Exception(
                    'Failed to deploy BIOS stage 1 Limine bootloader!\n' +
                    'You might want to try enabling the `boot.loader.limine.forceMbr` option.')
```

Should most likely be:
```
        if config('forceMbr'):
            limine_deploy_args += '--force-mbr'
        try:
            subprocess.run(limine_deploy_args)
        except:
            raise Exception(
                'Failed to deploy BIOS stage 1 Limine bootloader!\n' +
                'You might want to try enabling the `boot.loader.limine.forceMbr` option.')
```

Hope this helps, thanks for all of your work on packaging Limine for NixOS!

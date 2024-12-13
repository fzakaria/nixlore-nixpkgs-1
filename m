From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Systemd 257
Date: Fri, 13 Dec 2024 23:35:04 +0000
Message-ID: <356818.c2542548846@nixpkgs.nixlore.dev>
In-Reply-To: <356818@nixpkgs.nixlore.dev>
References: <356818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356818#issuecomment-2542548846
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It appears these fail on `master` as well

I just re-ran them on master now and they all pass. I don't think my machine is anything special...?

I included details on the failures.

`nixosTests.systemd-boot.basic` and `nixosTests.systemd-boot.basicXbootldr` failures on 257
It's because `efibootmgr` isn't returning "Linux Boot Manager"
```
machine: must succeed: efibootmgr | grep "Linux Boot Manager"
machine: output:
cleanup
```
It's actually returning this:
```
BootCurrent: 0001
Timeout: 0 seconds
BootOrder: 0001,0000,0002
Boot0000* UiApp FvVol(7cb8bdc9-f8eb-4f34-aaea-3ee4af6516a1)/FvFile(462caa21-7614-4503-836e-8ab6f4662331)
Boot0001* UEFI Misc Device      PciRoot(0x0)/Pci(0x7,0x0){auto_created_boot_option}
Boot0002* EFI Internal Shell    FvVol(7cb8bdc9-f8eb-4f34-aaea-3ee4af6516a1)/FvFile(7c04a583-9e3e-4f1c-ad65-e05268d0b4d1)
```
`nixosTests.systemd-repart.basic` and `nixosTests.systemd-repart.after-initrd`failure on 257
It's because there's an assertion triggered in `context_allocate_partitions`:
```
machine # [    2.149940] systemd-repart[144]: Assertion 'required % context->grain_size == 0' failed at src/repart/repart.c:1076, function context_allocate_partitions(). Aborting.
machine # [    2.152881] systemd[1]: systemd-repart.service: Main process exited, code=dumped, status=6/ABRT
machine # [    2.153723] systemd[1]: systemd-repart.service: Failed with result 'core-dump'.
machine # [    2.154577] systemd[1]: Failed to start Repartition Root Disk.
```

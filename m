From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Sun, 29 Dec 2024 04:30:00 +0000
Message-ID: <368739.c2564609262@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2564609262
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Umm this is again unexpected but maybe expected i suppose
> 
> ```
> sudo btrfs balance start /
> [sudo] password for Kihsir: 
> WARNING:
> 
> 	Full balance without filters requested. This operation is very
> 	intense and takes potentially very long. It is recommended to
> 	use the balance filters to narrow down the scope of balance.
> 	Use 'btrfs balance start --full-balance' option to skip this
> 	warning. The operation will start in 10 seconds.
> 	Use Ctrl-C to stop it.
> 10 9 8 7 6 5 4 3 2 1
> Starting balance without any filters.
> ERROR: error during balancing '/': No space left on device
> There may be more info in syslog - try dmesg | tail
> ```
> 
> If i remember correctly this is the command.. Am i doing it wrongly?

If incase this helps:
```
sudo dmesg | tail
[53392.970361] BTRFS info (device nvme0n1p10): found 7895 extents, stage: move data extents
[53393.534229] BTRFS info (device nvme0n1p10): relocating block group 22020096 flags system|dup
[53393.546039] BTRFS info (device nvme0n1p10): found 1 extents, stage: move data extents
[53393.556088] BTRFS info (device nvme0n1p10): relocating block group 13631488 flags data
[53393.588371] BTRFS info (device nvme0n1p10): found 7 extents, stage: move data extents
[53393.643833] BTRFS info (device nvme0n1p10): found 7 extents, stage: update data pointers
[53393.687454] BTRFS info (device nvme0n1p10): balance: ended with status: 0
[53480.128003] BTRFS info (device nvme0n1p9): balance: start -d -m -s
[53480.658869] BTRFS info (device nvme0n1p9): 28 enospc errors during balance
[53480.658875] BTRFS info (device nvme0n1p9): balance: ended with status: -28
```

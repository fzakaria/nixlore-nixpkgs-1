From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Sun, 29 Dec 2024 09:17:55 +0000
Message-ID: <368739.c2564662505@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2564662505
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

umm.. 😅
```
sudo btrfs balance start -dusage=5 -musage=5 /
[sudo] password for Kihsir: 
ERROR: error during balancing '/': No space left on device
There may be more info in syslog - try dmesg | tail
```

```
sudo btrfs balance start -dusage=1 -musage=1 /
ERROR: error during balancing '/': No space left on device
There may be more info in syslog - try dmesg | tail
```
Here is the log
```
sudo dmesg | tail
[70767.519748] BTRFS info (device nvme0n1p9): balance: start -dusage=1 -musage=1 -susage=1
[70767.530661] BTRFS info (device nvme0n1p9): 1 enospc errors during balance
[70767.530670] BTRFS info (device nvme0n1p9): balance: ended with status: -28
```

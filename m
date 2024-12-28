From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Sat, 28 Dec 2024 07:36:24 +0000
Message-ID: <368739.c2564247537@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2564247537
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @7c6f434c  thx for your immediate reply,
I don't think i have run out of inodes but are some of the values supposed to be 0?

```
df -i
Filesystem       Inodes IUsed   IFree IUse% Mounted on
devtmpfs        1965152   614 1964538    1% /dev
tmpfs           1967532     9 1967523    1% /dev/shm
tmpfs           1967532  2055 1965477    1% /run
/dev/nvme0n1p9        0     0       0     - /
efivarfs              0     0       0     - /sys/firmware/efi/efivars
tmpfs              1024     1    1023    1% /run/credentials/systemd-journald.service
tmpfs              1024     1    1023    1% /run/credentials/systemd-tmpfiles-setup-dev-early.service
tmpfs              1024     1    1023    1% /run/credentials/systemd-sysctl.service
tmpfs              1024     1    1023    1% /run/credentials/systemd-tmpfiles-setup-dev.service
tmpfs              1024     1    1023    1% /run/credentials/systemd-vconsole-setup.service
tmpfs           1967532    20 1967512    1% /run/wrappers
/dev/nvme0n1p4        0     0       0     - /boot
/dev/nvme0n1p10       0     0       0     - /home
/dev/nvme0n1p5        0     0       0     - /media/Arch-home
tmpfs              1024     1    1023    1% /run/credentials/systemd-tmpfiles-setup.service
tmpfs              1024     1    1023    1% /run/credentials/getty@tty1.service
tmpfs            393506    56  393450    1% /run/user/1000
```

I ran these to check if it doesn't exist
```
[Kihsir@NixOS:~]$ mount | grep /home
/dev/nvme0n1p10 on /home type btrfs (rw,noatime,compress=zstd:3,ssd,discard=async,space_cache=v2,autodefrag,subvolid=5,subvol=/)

[Kihsir@NixOS:~]$ df -h /home
Filesystem       Size  Used Avail Use% Mounted on
/dev/nvme0n1p10   60G   55G  2.9G  96% /home
```

But it clearly does appear

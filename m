From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Sat, 18 Jan 2025 11:40:44 +0000
Message-ID: <368739.c2599682243@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2599682243
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here i can do this for `/tmp`
```
sudo btrfs balance start -dusage=1 -musage=1 /tmp
Done, had to relocate 4 out of 4 chunks
```

But cant? for `/nix`
```
sudo btrfs balance start -dusage=1 -musage=1 /nix
ERROR: error during balancing '/nix': No space left on device
There may be more info in syslog - try dmesg | tail
```

My inodes are also free as well
```

df -ih
Filesystem                     Inodes IUsed IFree IUse% Mounted on
devtmpfs                         1.9M   630  1.9M    1% /dev
tmpfs                            1.9M     9  1.9M    1% /dev/shm
tmpfs                            1.9M  2.1K  1.9M    1% /run
/dev/dm-1                         66K  2.9K   63K    5% /
/dev/mapper/nixos-lv_nixos_nix      0     0     0     - /nix
/dev/dm-2                        320K   130  320K    1% /var
efivarfs                            0     0     0     - /sys/firmware/efi/efivars
tmpfs                            1.0K     1  1023    1% /run/credentials/systemd-journald.service
tmpfs                            1.0K     1  1023    1% /run/credentials/systemd-tmpfiles-setup-dev-early.service
tmpfs                            1.0K     1  1023    1% /run/credentials/systemd-sysctl.service
tmpfs                            1.0K     1  1023    1% /run/credentials/systemd-tmpfiles-setup-dev.service
tmpfs                            1.0K     1  1023    1% /run/credentials/systemd-vconsole-setup.service
tmpfs                            1.9M    20  1.9M    1% /run/wrappers
/dev/mapper/nixos-lv_nixos_tmp      0     0     0     - /tmp
/dev/nvme0n1p2                      0     0     0     - /boot
/dev/nvme0n1p5                      0     0     0     - /home
tmpfs                            1.0K     1  1023    1% /run/credentials/systemd-tmpfiles-setup.service
tmpfs                            1.0K     1  1023    1% /run/credentials/getty@tty1.service
tmpfs                            385K    66  385K    1% /run/user/1000
```

am i missing something?

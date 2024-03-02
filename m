From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vm build via linux-builder vm sometimes fails on macOS when copying files to nix-store-image
Date: Sat, 02 Mar 2024 11:29:00 +0000
Message-ID: <292737.c1974770691@nixpkgs.nixlore.dev>
In-Reply-To: <292737@nixpkgs.nixlore.dev>
References: <292737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292737#issuecomment-1974770691
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm guessing what is happening is that your Linux builder ran out of disk space. [..]

Ah, should have mentioned: That's what I thought first, but I checked during the build by logging into the linux-builder and running `df -h` several times during the build. This is the output with the highest disk usage, immediately before the error:
```
[builder@nixos:~]$ df -h
Filesystem                    Size  Used Avail Use% Mounted on
devtmpfs                      149M     0  149M   0% /dev
tmpfs                         1.5G     0  1.5G   0% /dev/shm
tmpfs                         742M  6.4M  736M   1% /run
tmpfs                         1.5G  2.5M  1.5G   1% /run/wrappers
/dev/disk/by-label/nixos       20G  5.7G   13G  31% /
certs                         461G  438G   24G  95% /etc/ssl/certs
/dev/disk/by-label/nix-store  1.3G  917M  247M  79% /nix/.ro-store
shared                        461G  438G   24G  95% /tmp/shared
xchg                          461G  438G   24G  95% /tmp/xchg
keys                          461G  438G   24G  95% /var/keys
overlay                        20G  5.7G   13G  31% /nix/store
tmpfs                         297M  4.0K  297M   1% /run/user/1000
```
So it seems there should be plenty of space left.

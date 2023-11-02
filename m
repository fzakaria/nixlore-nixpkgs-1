From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rsync segfaults with `*** buffer overflow detected ***: terminated `
Date: Thu, 02 Nov 2023 17:44:22 +0000
Message-ID: <265014.c1791249594@nixpkgs.nixlore.dev>
In-Reply-To: <265014@nixpkgs.nixlore.dev>
References: <265014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265014#issuecomment-1791249594
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried installing rsync with nix inside an archlinux container, which also works. So the issue seems to be NixOS specific
```
[root@arch-container tmp]# nix run --extra-experimental-features 'nix-command flakes' 'nixpkgs#rsync' -- --verbose -e ssh\ -l\ root\ -T -FD --checksum --times --perms --recursive --links --delete-excluded --mkpath  . .
sending incremental file list

sent 39 bytes  received 12 bytes  102.00 bytes/sec
total size is 0  speedup is 0.00
```
Same hash aswell:
```
[root@arch-container tmp]# nix build  --extra-experimental-features 'nix-command flakes' 'nixpkgs#rsync'

[root@arch-container tmp]# ls -l ./result
lrwxrwxrwx 1 root root 55 Nov  2 17:12 ./result -> /nix/store/i9dgn6ymv732q5gzw669y6y9zxsv3x2z-rsync-3.2.7
```

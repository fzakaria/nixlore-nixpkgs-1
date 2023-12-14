From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] waagent: cleanups
Date: Thu, 14 Dec 2023 13:43:48 +0000
Message-ID: <274220.c1855879557@nixpkgs.nixlore.dev>
In-Reply-To: <274220@nixpkgs.nixlore.dev>
References: <274220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274220#issuecomment-1855879557
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I booted a VM with this, and now correctly see symlinks in `/dev/disk/azure`:

```
$ ls -la /dev/disk/azure/
total 0
drwxr-xr-x  3 root root 140 Dec 14 13:38 .
drwxr-xr-x 10 root root 200 Dec 14 13:37 ..
lrwxrwxrwx  1 root root   9 Dec 14 13:37 resource -> ../../sda
lrwxrwxrwx  1 root root  10 Dec 14 13:38 resource-part1 -> ../../sda1
lrwxrwxrwx  1 root root   9 Dec 14 13:37 root -> ../../sdb
lrwxrwxrwx  1 root root  10 Dec 14 13:37 root-part1 -> ../../sdb1
drwxr-xr-x  2 root root  60 Dec 14 13:37 scsi1

$ ls -la /dev/disk/azure/scsi1/lun10 
lrwxrwxrwx 1 root root 12 Dec 14 13:37 /dev/disk/azure/scsi1/lun10 -> ../../../sdc
```

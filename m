From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stage-1: no longer able to mount multi-device btrfs
Date: Sun, 05 Nov 2023 17:44:12 +0000
Message-ID: <265668.c1793801360@nixpkgs.nixlore.dev>
In-Reply-To: <265668@nixpkgs.nixlore.dev>
References: <265668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265668#issuecomment-1793801360
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the boot fails to format devices as they are not ready yet:

```
machine # [    4.095032] Btrfs loaded, crc32c=crc32c-intel, zoned=no, fsverity=no
machine # ERROR: device scan failed on '/dev/vdb': No such file or directory
machine # ERROR: device scan failed on '/dev/vdc': No such file or directory
(finished: must succeed: mkfs.btrfs -d raid0 /dev/vdb /dev/vdc, in 10.31 seconds)
```

Upstream added an interesting `btrfs device ready` call to the CI as that also started failing for unavailable devices: https://github.com/kdave/btrfs-progs/commit/1faaa874a1263a4beb7d14b8ac2378526ac727eb

I'll try to bisect `btrfs-progs` itself.

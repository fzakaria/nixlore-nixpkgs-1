From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS fails to mount partitions with "label=partitionlabel" because it is wrongly using by-label instead of by-partlabel
Date: Sat, 02 Dec 2023 18:55:36 +0000
Message-ID: <271731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271731
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
NixOS can't find partitions via label because it tries to use the paths `/dev/disk/by-label/mypartition` whereas NixOS mounts via `/dev/disk/by-partlabel/partition`

### Steps To Reproduce
Steps to reproduce the behavior:

Use `swapDevices = [ { label = "myswap"; } ];` with "myswap" being the label set on on the swap partition

System then complains about "looking for /dev/disk/by-label/myswap"

### Expected behavior
System mounts the swap partition and boots without error

### Fix
`label =` should use `by-partlabel`, not `by-label`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271731

From: "anadon" <anadon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installer fails when shrinking partition then creating partition over freed space
Date: Thu, 05 Dec 2024 07:22:33 +0000
Message-ID: <361985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361985
X-GitHub-Login: anadon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When shrinking a partition so that another partition can be created over the created free space, it appears that the installer tries to create the new partition first then shrink the other partition.

Specifically as to what I am doing tonight, I had been planning to transition away from Ubuntu on either the next system corruption or free weekend.  Well, Ubuntu wanted to upgrade, disabled some ROCm drivers tied to the prior version, yada yada yada, system corruption.  So we're doing this.  My recovery plan is to nuke the non-personal files on the root partition, shrink that partition, reuse it as `/home`, and in the free space install `/`, and reusing `/boot` since it is there and there is nothing wrong with it.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Have a prior system with a disk with partitions `/boot`, and `/`.
2. Run the installer
3. At the Partitioning step, select manual configuration
4. Using the GUI, shrink the former `/` partition being mindful to adjust the amount shrunk at all in order to avoid the "default half" bug which causes a failure in case the partition is more than half full.
5. In the created free space, create a new partition for the new `/`.
6. Set `/home` and `/boot` as appropriate
7. Continue with the installer

## Expected behavior

Ordering of partition actions seems to be the issue, but I'm not sure.  Certainly, this shouldn't be a cause for an installation failure.  When I performed these actions outside of the installer and then went through the installer, it ran without issue.

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.710315.b681065d0919`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-24.11.710315.b681065d0919"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361985

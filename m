From: "Cal-Nine" <Cal-Nine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kernel: Consistent Naming of Kernel Versions
Date: Sat, 03 May 2025 00:24:47 +0000
Message-ID: <403788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403788
X-GitHub-Login: Cal-Nine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Request
Package multiple versions of all kernels as discrete packages where possible for consistency and convenience, using a consistent naming structure.

### Description
Currently each kernel has its own versioning convention, some providing discrete packages for different versions, some providing latest/lts options, some only providing a single package for the current version. I believe where possible there should be packages available for specific/numbered versions of all kernels in addition to "latest", "stable" "LTS" etc. packages, with a consistent naming structure. Terms like latest, stable, LTS, should still probably be accurate to the terminology used for that kernel.

Among those where multiple versions are already available, the naming structure is currently inconsistent. The hardened and libre variants of the linux kernel have the naming pattern `linux_<version>_<varient>` while linux_rt and linux_xanmod has the pattern `linux_<varient>_<version>`. This is unnecessary inconsistency, unless there is some sort of precedent here I don't know about.

### More Context
Currently it is not too difficult to override a kernel package to select a specific version, but for kernels that don't have dedicated packages for different versions, you would need to manually provide the hash for each version, which makes automated selection of versions difficult, or to not check the hash at all which is not ideal. At best it is an inconsistent process between different kernel options, at worst it inhibits functionality.

What prompted me to look into this was using ZFS with linux_lqx. There is a solution for selecting the latest mainline kernel version compatible with the zfs kernel module on https://wiki.nixos.org/wiki/ZFS but that won't work for zen/lqx which have relatively new kernel versions that might have compatibility issues but don't have discrete packages that could be selected using this method.

I would imagine there would be other cases where being able to select the version of any kernel using a standardised, consistent structure would be useful.

### Caveats
I'm not expert on licensing, best-practices etc. in this area so I wouldn't know if there was some reason not to do this for certain kernels. For example, zen/lqx do maintain multiple versions but it is unclear to me when they become EOL – perhaps somebody more knowledgable than me will know.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/403788

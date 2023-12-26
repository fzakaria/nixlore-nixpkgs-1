From: "felixonmars" <felixonmars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dependencies of initrd-fstab entries are ignored
Date: Tue, 26 Dec 2023 11:26:03 +0000
Message-ID: <276902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276902
X-GitHub-Login: felixonmars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When there are multiple neededForBoot fileSystems that have internal dependencies, setting "depends" takes no effect because no related info was generated into the `initrd-fstab` file, resulting in wrong order of mounts and a boot failure.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up an nfs or nbd device and mark them neededForBoot
2. Set up additional neededForBoot mount that depends on the above one, for example an overlayfs providing `/nix` that uses the above device as lowerdir/upperdir etc.
3. See a boot failure because overlayfs was attempted in prior to even networking finished setup, even if the first device has been defined as "depends" entries of the second one.

### Expected behavior
`x-systemd.requires` entries should be generated into `initrd-fstab` to set up proper dependencies according to `depends` array. This may only supports mount points though.

### Notify maintainers

@NickCao

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276902

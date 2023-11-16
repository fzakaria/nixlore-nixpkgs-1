From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bcachefs: soft-deprecate 'linuxPackages_testing_bcachefs'
Date: Thu, 16 Nov 2023 10:26:09 +0000
Message-ID: <267640.c1814169027@nixpkgs.nixlore.dev>
In-Reply-To: <267640@nixpkgs.nixlore.dev>
References: <267640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267640#issuecomment-1814169027
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Madouura  Oh I thought you had my PR running, the ordering of your comments had me thinking that.

There's a few misconceptions you seem to have:

1. `cryptsetup` breaking is a bug triggered by building and running the cryptsetup tests on a bcachefs file system, moving /tmp off bcachefs, or use another system to build it fixed the issue for me.

3. updating `util-linux` **fixes the failing test**, somewhere between 23.05 and 2.11 util-linux was updated, with broken bcachefs UUID support, nixos-generate-config output  started generating  `/dev/disks/by-uuid` paths, but a bug in util-linux *only* detects UUIDs with a freshly formatted FS (when running nixos-generate-config), once the superblock has grown (after installation) `util-linux` fails to read the UUID from the super block and setup `/dev/disks/by-uuid`. That is why the test fails, because the kernel can't find the device, and panics (panic on error).
4.  The changes in `util-linux` and the changes in `bcachefs.nix` are both required for unlocking an encrypted multi-disk system using UUID= syntax, by-uuid symlinks don't work for multi device systems, the current tests fail to account for this scenario, and we have no `boot.initrd.luks.devices.<name>.device` equivalent for bcachefs file systems, the included dynamic script that works directly on the UUID using the patched util-linux, is also far more robust to reboot reordered device paths (something driving me nuts for ages) and adding/removing devices from the bcachefs file system.
6. The `util-linux` patches are official patches that are from the `2.39` branch, they plan on releasing a `.3` release with a few other bug fixes.
7. This PR was pushed in to staging due to the fact that `util-linux` is a system wide dependency, and requires a huge subset of Nixpkgs to be rebuilt.

5. The reason why it works on your system is because you're using a single device, and ran nixos-generate-config  with an old util-linux.

From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_rpi4.kernel for zfs or any kernel with overrides
Date: Sun, 26 Jan 2025 01:29:17 +0000
Message-ID: <376820.c2614163739@nixpkgs.nixlore.dev>
In-Reply-To: <376820@nixpkgs.nixlore.dev>
References: <376820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376820#issuecomment-2614163739
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be caused by interaction of https://github.com/NixOS/nixpkgs/pull/376078 with the Raspberry Pi 4 kernel + ZFS: reverting those two commits removes the error.

Without the revert:
```
nix-repl> nixosConfigurations.<redacted>.config.boot.zfs.modulePackage.configureFlags
[
  "--with-config=kernel"
  "--with-tirpc=1"
  "--without-python"
  "--with-linux=/nix/store/pipc7wz36dw23nqy40gl84p0ak469k69-linux-rpi-6.6.51-stable_20241008-dev/lib/modules/6.6.51/source"
  "--with-linux-obj=/nix/store/pipc7wz36dw23nqy40gl84p0ak469k69-linux-rpi-6.6.51-stable_20241008-dev/lib/modules/6.6.51/build"
  "KBUILD_OUTPUT=/nix/store/njfs962d4757jvpagxx35r3wq9i7i3v8-linux-rpi-6.6.51-stable_20241008-dev/lib/modules/6.6.51/build"
  "ARCH=arm64"
  "CROSS_COMPILE="
]
```
`KBUILD_OUTPUT` is asking for the derivation that fails. As mentioned above, the Raspberry Pi kernel has some required overrides, maybe those got lost?

@K900 , thoughts?

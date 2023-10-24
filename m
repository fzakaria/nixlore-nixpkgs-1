From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: fix --install-bootloader flag with systemd-run
Date: Tue, 24 Oct 2023 08:34:57 +0000
Message-ID: <262724.c1776765188@nixpkgs.nixlore.dev>
In-Reply-To: <262724@nixpkgs.nixlore.dev>
References: <262724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262724#issuecomment-1776765188
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the real culprit is missing dependencies to rebuild initrd from within a VM (if we flip back to `system.includeBuildDependencies = false;`):

$ nix build --no-link -f. nixosTests.nixos-rebuild-install-bootloader -L
```
vm-test-run-nixos-rebuild-install-bootloader> machine # building '/nix/store/48kwl0adwbwlzw7x261v7w846pq48m3v-users-groups.json.drv'...
vm-test-run-nixos-rebuild-install-bootloader> machine # Checking that Nix store paths of all wrapped programs exist... OK
vm-test-run-nixos-rebuild-install-bootloader> machine # building '/nix/store/x30m3rvz7j39imcm6i25mf444kiavlbp-acl-2.3.1.tar.gz.drv'...
vm-test-run-nixos-rebuild-install-bootloader> machine # building '/nix/store/hbd9bkhy0x7qfnl8p85793hh45yzdzsy-attr-2.5.1.tar.gz.drv'...
vm-test-run-nixos-rebuild-install-bootloader> machine # warning: error: unable to download 'https://mirror.easyname.at/nongnu/acl/acl-2.3.1.tar.gz': Couldn't resolve host name (6); retrying in 311 ms
vm-test-run-nixos-rebuild-install-bootloader> machine # warning: error: unable to download 'https://mirror.easyname.at/nongnu/attr/attr-2.5.1.tar.gz': Couldn't resolve host name (6); retrying in 301 ms
vm-test-run-nixos-rebuild-install-bootloader> machine # warning: error: unable to download 'https://mirror.easyname.at/nongnu/acl/acl-2.3.1.tar.gz': Couldn't resolve host name (6); retrying in 550 ms
vm-test-run-nixos-rebuild-install-bootloader> machine # warning: error: unable to download 'https://mirror.easyname.at/nongnu/attr/attr-2.5.1.tar.gz': Couldn't resolve host name (6); retrying in 540 ms
vm-test-run-nixos-rebuild-install-bootloader> machine # warning: error: unable to download 'https://mirror.easyname.at/nongnu/acl/acl-2.3.1.tar.gz': Couldn't resolve host name (6); retrying in 1250 ms
vm-test-run-nixos-rebuild-install-bootloader> machine # warning: error: unable to download 'https://mirror.easyname.at/nongnu/attr/attr-2.5.1.tar.gz': Couldn't resolve host name (6); retrying in 1090 ms
vm-test-run-nixos-rebuild-install-bootloader> machine # warning: error: unable to download 'https://mirror.easyname.at/nongnu/acl/acl-2.3.1.tar.gz': Couldn't resolve host name (6); retrying in 2201 ms
vm-test-run-nixos-rebuild-install-bootloader> machine # warning: error: unable to download 'https://mirror.easyname.at/nongnu/attr/attr-2.5.1.tar.gz': Couldn't resolve host name (6); retrying in 2341 ms
vm-test-run-nixos-rebuild-install-bootloader> machine # error:
vm-test-run-nixos-rebuild-install-bootloader> machine #        … writing file '/nix/store/y3yiminrckvhf35fh9q42vjwi0npznji-acl-2.3.1.tar.gz'
vm-test-run-nixos-rebuild-install-bootloader> machine #
vm-test-run-nixos-rebuild-install-bootloader> machine #        error: unable to download 'https://mirror.easyname.at/nongnu/acl/acl-2.3.1.tar.gz': Couldn't resolve host name (6)
vm-test-run-nixos-rebuild-install-bootloader> machine # error: builder for '/nix/store/x30m3rvz7j39imcm6i25mf444kiavlbp-acl-2.3.1.tar.gz.drv' failed with exit code 1
vm-test-run-nixos-rebuild-install-bootloader> machine # error: 1 dependencies of derivation '/nix/store/61ldkx9h66hvmfyksplgks3080dp2m3g-acl-2.3.1.drv' failed to build
vm-test-run-nixos-rebuild-install-bootloader> machine # building '/nix/store/c99ihlhb2lh875spzsl6rnc4058grxvn-autoconf-2.71.tar.xz.drv'...
vm-test-run-nixos-rebuild-install-bootloader> machine # error: 1 dependencies of derivation '/nix/store/ywar7rckmkvkdn7yiw52kh31k4vnyv8p-libarchive-3.7.2.drv' failed to build
vm-test-run-nixos-rebuild-install-bootloader> machine # error: 1 dependencies of derivation '/nix/store/rjk5kgwkr7d51s41kcbvz5q0rpq5vrq0-cmake-3.26.4.drv' failed to build
vm-test-run-nixos-rebuild-install-bootloader> machine # error: 1 dependencies of derivation '/nix/store/myqqk3a5av187qavd79ba61qcl06113r-initrd-linux-6.1.59.drv' failed to build
vm-test-run-nixos-rebuild-install-bootloader> machine # error: 1 dependencies of derivation '/nix/store/nly2ma5j7dksc2c6nb9zccgdwy6a898k-nixos-system-nixos-23.11pre-git.drv' failed to build
```
Perhaps it's worth adding `systemdMinimal` (and friends) to `installation-device`? (Or base?)

From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 256.8 -> 256.9
Date: Thu, 12 Dec 2024 18:30:46 +0000
Message-ID: <361862.c2539737001@nixpkgs.nixlore.dev>
In-Reply-To: <361862@nixpkgs.nixlore.dev>
References: <361862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361862#issuecomment-2539737001
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following tests don't eval on master:

1. `nixosTests.systemd-initrd-bridge`
2. `nixosTests.systemd-repart.create-root`

The following tests are failing on master for me:

1. `nixosTests.systemd-initrd-vconsole` (hangs with 100% CPU use)
2. `nixosTests.systemd-journal-gateway` (fails with error about the service not starting)

The rest of the tests pass, so these are what I ran on this PR:

```
nixosTests.systemd
nixosTests.systemd-analyze
nixosTests.systemd-binfmt.basic
nixosTests.systemd-binfmt.chroot
nixosTests.systemd-binfmt.ldPreload
nixosTests.systemd-binfmt.preserveArgvZero
nixosTests.systemd-boot.basic
nixosTests.systemd-boot.basicXbootldr
nixosTests.systemd-boot.edk2-uefi-shell
nixosTests.systemd-boot.entryFilenameXbootldr
nixosTests.systemd-boot.extraEntries
nixosTests.systemd-boot.extraFiles
nixosTests.systemd-boot.fallback
nixosTests.systemd-boot.garbage-collect-entry
nixosTests.systemd-boot.memtest86
nixosTests.systemd-boot.memtestSortKey
nixosTests.systemd-boot.netbootxyz
nixosTests.systemd-boot.no-bootspec
nixosTests.systemd-boot.secureBoot
nixosTests.systemd-boot.specialisation
nixosTests.systemd-boot.switch-test
nixosTests.systemd-boot.update
nixosTests.systemd-boot.windows
nixosTests.systemd-bpf
nixosTests.systemd-confinement
nixosTests.systemd-coredump
nixosTests.systemd-credentials-tpm2
nixosTests.systemd-cryptenroll
nixosTests.systemd-escaping
nixosTests.systemd-homed
nixosTests.systemd-initrd-btrfs-raid
nixosTests.systemd-initrd-luks-empty-passphrase
nixosTests.systemd-initrd-luks-fido2
nixosTests.systemd-initrd-luks-keyfile
nixosTests.systemd-initrd-luks-password
nixosTests.systemd-initrd-luks-tpm2
nixosTests.systemd-initrd-luks-unl0kr
nixosTests.systemd-initrd-modprobe
nixosTests.systemd-initrd-networkd.basic
nixosTests.systemd-initrd-networkd.doFlush
nixosTests.systemd-initrd-networkd.dontFlush
nixosTests.systemd-initrd-networkd-openvpn
nixosTests.systemd-initrd-networkd-ssh
nixosTests.systemd-initrd-shutdown
nixosTests.systemd-initrd-simple
nixosTests.systemd-initrd-swraid
nixosTests.systemd-initrd-vlan
nixosTests.systemd-journal
nixosTests.systemd-journal-upload
nixosTests.systemd-lock-handler
nixosTests.systemd-machinectl
nixosTests.systemd-misc
nixosTests.systemd-networkd
nixosTests.systemd-networkd-bridge
nixosTests.systemd-networkd-dhcpserver
nixosTests.systemd-networkd-dhcpserver-static-leases
nixosTests.systemd-networkd-ipv6-prefix-delegation
nixosTests.systemd-networkd-vrf
nixosTests.systemd-no-tainted
nixosTests.systemd-nspawn
nixosTests.systemd-nspawn-configfile
nixosTests.systemd-oomd
nixosTests.systemd-portabled
nixosTests.systemd-repart.after-initrd
nixosTests.systemd-repart.basic
nixosTests.systemd-resolved
nixosTests.systemd-shutdown
nixosTests.systemd-sysupdate
nixosTests.systemd-sysusers-immutable
nixosTests.systemd-sysusers-mutable
nixosTests.systemd-timesyncd
nixosTests.systemd-timesyncd-nscd-dnssec
nixosTests.systemd-user-linger
nixosTests.systemd-user-tmpfiles-rules
nixosTests.systemd-userdbd
```

I'm starting this test run now.

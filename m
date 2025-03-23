From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xrdp: use --replace-fail with substituteInPlace, try #2
Date: Sun, 23 Mar 2025 21:56:45 +0000
Message-ID: <392512.c2746485608@nixpkgs.nixlore.dev>
In-Reply-To: <392512@nixpkgs.nixlore.dev>
References: <392512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392512#issuecomment-2746485608
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```log
$ nix-env -p /nix/var/nix/profiles/system --set /nix/store/9jc8ic27qpfcbpbz148vpaghdn02q2x2-nixos-system-a7-25.05.20250323.8fd6f73
$ systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER= --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration --wait true
Using systemd-run to switch configuration.
$ systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER= --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration --wait /nix/store/9jc8ic27qpfcbpbz148vpaghdn02q2x2-nixos-system-a7-25.05.20250323.8fd6f73/bin/switch-to-configuration switch
stopping the following units: accounts-daemon.service, systemd-tmpfiles-resetup.service, udisks2.service, xrdp.service
NOT restarting the following changed units: libvirtd.service, systemd-fsck@dev-disk-by\x2duuid-42EA\x2d18D7.service, xrdp-sesman.service
activating the configuration...
setting up /etc...
restarting systemd...
reloading user units for spiage...
restarting sysinit-reactivation.target
reloading the following units: dbus.service
restarting the following units: polkit.service, systemd-udevd.service
starting the following units: accounts-daemon.service, systemd-tmpfiles-resetup.service, udisks2.service, xrdp.service
the following new units were started: NetworkManager-dispatcher.service
Done. The new configuration is /nix/store/9jc8ic27qpfcbpbz148vpaghdn02q2x2-nixos-system-a7-25.05.20250323.8fd6f73
```

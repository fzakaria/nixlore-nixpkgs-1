From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Revert_"gnu-efi:_3.0.15_=E2=86=92_3.0.18"?=
Date: Fri, 10 May 2024 17:01:04 +0000
Message-ID: <308502.c2104951782@nixpkgs.nixlore.dev>
In-Reply-To: <308502@nixpkgs.nixlore.dev>
References: <308502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308502#issuecomment-2104951782
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While looking upstream and at some other distros for a fix for the aarch64 issue that we currently have with the combination of gnu-efi 3.0.18 / sbsigntool / efitools, I came across this patch at opensuse:
https://build.opensuse.org/projects/Base:System/packages/efitools/files/efitools-disable-efisigned.patch?expand=1

That patch simply drops the part of the efitools build which currently fails for us. Not sure why they did this but they seem to be doing that with gnu-efi 3.0.15, with which we don't have a problem.

Result of `nixpkgs-review pr 308502` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  31 packages built:

- efitools
- fwupd
- fwupd-efi
- fwupd.debug
- fwupd.dev
- fwupd.devdoc
- fwupd.installedTests
- fwupd.lib
- fwupd.man
- gnome-firmware
- gnome.gnome-software
- gnu-efi
- ipxe
- kdePackages.discover
- kdePackages.discover.debug
- kdePackages.discover.dev
- kdePackages.discover.devtools
- lanzaboote-tool
- libsForQt5.discover (plasma5Packages.discover)
- libsForQt5.kinfocenter (plasma5Packages.kinfocenter)
- pantheon.elementary-greeter
- pantheon.elementary-onboarding
- pantheon.elementary-settings-daemon
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- refind
- sbsigntool

Result of `nixpkgs-review pr 308502` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  29 packages built:

- efitools
- fwupd
- fwupd-efi
- fwupd.debug
- fwupd.dev
- fwupd.devdoc
- fwupd.installedTests
- fwupd.lib
- fwupd.man
- gnome-firmware
- gnu-efi
- ipxe
- kdePackages.discover
- kdePackages.discover.debug
- kdePackages.discover.dev
- kdePackages.discover.devtools
- libsForQt5.discover (plasma5Packages.discover)
- libsForQt5.kinfocenter (plasma5Packages.kinfocenter)
- pantheon.elementary-greeter
- pantheon.elementary-onboarding
- pantheon.elementary-settings-daemon
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- refind
- sbsigntool

Looks good on both x86_64 and aarch64, so I'd be in favor of merging this to get efitools working again for aarch64 until there's a response on the upstream gnu-efi issue :)

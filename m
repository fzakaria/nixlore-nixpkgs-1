From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sd-image: remove populateFirmwareCommands in favor of firmwarePartitionContents
Date: Sun, 22 Oct 2023 11:42:47 +0000
Message-ID: <261857.c1774071213@nixpkgs.nixlore.dev>
In-Reply-To: <261857@nixpkgs.nixlore.dev>
References: <261857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261857#issuecomment-1774071213
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just FYI, I have now actually deployed the result of this derivation to my Pi and I'm now succesfully booting with U-Boot (and the device overlays that started the whole journey for me indeed work).

One more question though: `nixos-init`, `kernel.img`, `initrd`, `cmdline.nix` are files that are still sitting in my `/boot` and they are not included in this firmware, and they have not been updated by the system rebuild with `boot.loader.generic-extlinux-compatible` (also a folder `/boot/old`). Am I right in assuming these were only necessary for `boot.loader.raspberryPi` and they are now safe to remove? I see that different initrd and image files are referenced by `/boot/extlinux/extlinux.conf` but I'm not sure what the other two do exactly.

Sorry if this is a stupid question, but I'd rather not mess up my migration/cleanup at the last hurdle.

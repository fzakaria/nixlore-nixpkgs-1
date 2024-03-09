From: "ChanceHarrison" <ChanceHarrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fwupd: fix silent failure for uefiCapsuleSettings to ever be added
Date: Sat, 09 Mar 2024 20:42:27 +0000
Message-ID: <294544.c1986971682@nixpkgs.nixlore.dev>
In-Reply-To: <294544@nixpkgs.nixlore.dev>
References: <294544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294544#issuecomment-1986971682
X-GitHub-Login: ChanceHarrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry-picked 18015838550d57f525518568e75ef9e986fd9af7 onto `nixos-unstable` (9df3e30ce24fd28c7b3e2de0d986769db5d6225d) and rebuilt my system (and rebooted for good measure) to see if I could update my system UEFI with `fwupdmgr` without running into `Secure boot is enabled, but shim isn't installed to EFI/nixos/shimx64.efi`, but that error still occurs which makes me concerned that this change does not have the intended effect.

Specifically, using a `nix repl` to load my system flake and checking `nixosConfigurations.<hostname>.config.services.fwupd.uefiCapsuleSettings` shows that it is set to a meaningful value `DisableShimForSecureBoot = true` but yet `/etc/fwupd/fwupd.conf` does not reflect this (i.e., there is no `uefi_capsule` value in the file).

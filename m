From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extraStructuredConfig seems to be ignored when using linuxManualConfig
Date: Sun, 01 Nov 2026 18:27:05 +0000
Message-ID: <307014.c6562058716@nixpkgs.nixlore.dev>
In-Reply-To: <307014@nixpkgs.nixlore.dev>
References: <307014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307014#issuecomment-6562058716
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The specific assertion is `(config.boot.kernelPackages.kernel.features or { efiBootStub = true; }) ? efiBootStub`. IIRC you're not supposed to have `features` at all set when specifying a kconfig by hand. How do you build your kernel?

> Also note, boot.initrd.availableKernelModules isn't account for anything in the configfile either. So you may need to edit yours or even add lib.mkForce in some cases. (such as if you omitted ata_piix in your configfile)

Yeah, all of this is built around the assumption of using the distro-kernel. Building custom kernels is a little bit of a bumpy road currently, though I'm trying to finish some improvements I've been working on for a while.

> In fairness, linuxManualConfig and linuxPackages_custom are expected to be given a complete config file directly, so storing the entire config within one's repo would probably be better than using the prior options in this context. Some notification that the options aren't read would still be ideal though.

IMHO the scope of this issue should be to exactly produce this warning. `extraConfig` et al. shouldn't be read in `build.nix`, I don't think it's wise to merge values in any capacity at this stage of the kernel build.

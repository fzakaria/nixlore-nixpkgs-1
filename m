From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot/kernel: allow kernel without MODULES support
Date: Tue, 10 Jun 2025 19:15:34 +0000
Message-ID: <411792.r2914791775@nixpkgs.nixlore.dev>
In-Reply-To: <411792@nixpkgs.nixlore.dev>
References: <411792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411792#pullrequestreview-2914791775
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm not sure this is a great idea, because of how spaghettified our kernel expressions are. The only reason this works for kernels built with `buildLinux` is because of this hardcoded line: https://github.com/NixOS/nixpkgs/blob/a9f01fab6784cbae1690d37dd1c2a1d38bd8833a/pkgs/os-specific/linux/kernel/generic.nix#L288-L292

Meanwhile, if you use `manualConfig`, there's a good chance you'll get a false negative and your initrd won't have kernel modules.

https://github.com/NixOS/nixpkgs/blob/a9f01fab6784cbae1690d37dd1c2a1d38bd8833a/pkgs/os-specific/linux/kernel/manual-config.nix#L66-L82

In `manual-config.nix`, you must pass a `configfile`. You *may* also pass a `config`, or enable `allowImportFromDerivation` to parse it from your `configfile`, but if you don't then your `kernel.config.isYes "MODULES"` will return `false`, regardless of whether modules are enabled.

At the very least, if we do want to merge this, the failure mode in the situation I described needs to be reversed. When we can't tell, we must default to assuming modules are enabled. Possibly we could do `mkIf (isSet "MODULES" -> isYes "MODULES")` instead.

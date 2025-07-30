From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: check kernel config if TCG_CRB is available
Date: Wed, 30 Jul 2025 03:58:13 +0000
Message-ID: <423032.r3069813662@nixpkgs.nixlore.dev>
In-Reply-To: <423032@nixpkgs.nixlore.dev>
References: <423032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423032#pullrequestreview-3069813662
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`config.boot.kernelPackages.kernel.config.isEnabled` is not as functional as you think it is. e.g. It returns false on stock NixOS x86_64 kernels that clearly do have `TCG_CRB` enabled. That's because it's from these functions: https://github.com/NixOS/nixpkgs/blob/2a7f73618cac6d4ce9f4d6fd1f7467544694ea2c/pkgs/os-specific/linux/kernel/manual-config.nix#L136-L155

Where the input config is simply this: https://github.com/NixOS/nixpkgs/blob/2a7f73618cac6d4ce9f4d6fd1f7467544694ea2c/pkgs/os-specific/linux/kernel/generic.nix#L285-L289

The exception where this would work is if a full Nix-based `config` were given to `manualConfig`, or where `allowImportFromDerivation = true`.

So no, we actually can't detect at eval time which modules a kernel supports.

We also have the `system.requiredKernelConfig` option, but that's similarly not as functional as one would hope: https://github.com/NixOS/nixpkgs/blob/2a7f73618cac6d4ce9f4d6fd1f7467544694ea2c/nixos/modules/system/boot/kernel.nix#L503-L513

Those requirements are essentially not checked at all unless this `? features` heuristic indicates that the `config` value might actually be useful, which is of course not a reliable measuring stick but oh well. Point remains, there's no way to do what this PR wishes to do using the eval-level tools currently available.

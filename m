From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Fix incorrect options in Linux kernel overriding example
Date: Sat, 08 Mar 2025 21:25:35 +0000
Message-ID: <388205.r2669266761@nixpkgs.nixlore.dev>
In-Reply-To: <388205@nixpkgs.nixlore.dev>
References: <388205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388205#pullrequestreview-2669266761
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello,

Thank you for your first contribution to the `nixpkgs` repository! Upon reviewing your pull request, I observed the following:

```bash
❯ rg 'kernelPreferBuiltin' .
./doc/packages/linux.section.md
27:  kernelPreferBuiltin = true;
```

It appears that `kernelPreferBuiltin` is referenced only once in the documentation, suggesting it might be a candidate for removal or correction.

However, regarding `extraStructuredConfig`, here's what I found:

```bash
❯ rg 'extraStructuredConfig' .
./doc/packages/linux.section.md
28:  extraStructuredConfig = with lib.kernel; {

./nixos/modules/system/boot/kernel.nix
81:            extraStructuredConfig.FOO = lib.kernel.yes;
106:          extraStructuredConfig = {     # attrset of extra configuration parameters without the CONFIG_ prefix
117:                                        # (deprecated, use extraStructuredConfig instead)

./pkgs/os-specific/linux/kernel/generic.nix
127:        map ({extraStructuredConfig ? {}, ...}: {settings=extraStructuredConfig;}) kernelPatches;
```

The attribute `extraStructuredConfig` is used in multiple locations within the codebase. Notably, in `nixos/modules/system/boot/kernel.nix`, there's a comment indicating that a previous attribute is deprecated in favour of `extraStructuredConfig`. This suggests that `extraStructuredConfig` is the current standard for adding structured kernel configurations.

Therefore, it would be advisable to retain `extraStructuredConfig` as it is used and recommended in the codebase.

Thank you again for your contribution!

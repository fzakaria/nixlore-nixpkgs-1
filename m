From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extraStructuredConfig seems to be ignored when using linuxManualConfig
Date: Tue, 11 Nov 2025 10:00:01 +0000
Message-ID: <307014.c3515969028@nixpkgs.nixlore.dev>
In-Reply-To: <307014@nixpkgs.nixlore.dev>
References: <307014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307014#issuecomment-3515969028
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@boomshroom](https://github.com/boomshroom) on which nixpkgs version?
> 
> `extraStructuredConfig` throws while `structuredExtraConfig` works.

The "outdated" part of the title I mentioned was "extraStructuredConfig". "linuxManualConfig" however is still _very_ relevant.  `extraStructuredConfig` and `structuredExtraConfig` are only read in [pkgs/os-specific/linux/kernel/generic.nix](https://github.com/NixOS/nixpkgs/tree/master/pkgs/os-specific/linux/kernel/generic.nix), which is used for `linuxConfig`. `linuxManualConfig` and `linuxPackages_custom` however use [pkgs/os-specific/linux/kernel/build.nix](https://github.com/NixOS/nixpkgs/tree/master/pkgs/os-specific/linux/kernel/build.nix), which silently ignores all three of `extraConfig`, `extraStructuredConfig`, and `structuredExtraConfig`. (The only reference to any of them in that file as a mention of `extraConfig` within a comment on the `kernelPatches` argument, though only the actual patch files included are used from them.)

In fairness, `linuxManualConfig` and `linuxPackages_custom` are expected to be given a complete config file directly, so storing the entire config within one's repo would probably be better than using the prior options in this context. Some notification that the options aren't read would still be ideal though.

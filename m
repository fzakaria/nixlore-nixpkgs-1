From: "jkasten2" <jkasten2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extraStructuredConfig seems to be ignored when using linuxManualConfig
Date: Sun, 01 Nov 2026 20:30:12 +0000
Message-ID: <307014.c6563474569@nixpkgs.nixlore.dev>
In-Reply-To: <307014@nixpkgs.nixlore.dev>
References: <307014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307014#issuecomment-6563474569
X-GitHub-Login: jkasten2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The specific assertion is (config.boot.kernelPackages.kernel.features or { efiBootStub = true; }) ? efiBootStub. IIRC you're not supposed to have features at all set when specifying a kconfig by hand. How do you build your kernel?

@Ma27 I just tested `extraStructuredConfig`, `structuredExtraConfig`, and `extraConfig` on both `pkgs.linuxManualConfig` and `kernelPatches` and it either errors or it is ignored. (This is the bug the issue is tracking)

I am not sure why there are no reports of the "This kernel does not support the EFI boot stub" error but the only work around I have found is to set `features.efiBootStub = true`. As you noted @Ma27, `features` probably not a public interface (shouldn't be setting) and could break later, but it seems like something that can be used for now.

```nix
    boot.kernelPackages = pkgs.linuxPackagesFor (
      pkgs.linuxManualConfig {
        version = "7.3.0-next-20261030";
        src = pkgs.fetchurl {
          url = "https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/snapshot/linux-next-next-20261030.tar.gz";
          sha256 = "sha256-M4LDl50ks78j4Usz+jBWLDl+M/0NddbrRlpNjsNPTD0=";
        };
        configfile = ./kernel_only_needed_modules_for_MY-SYSTEM.config;
        features = {                            
          efiBootStub = true; # NOTE: Nix doesn’t read this from our .config file so we must manually add it
        };                                      
      }                                          
    );
```

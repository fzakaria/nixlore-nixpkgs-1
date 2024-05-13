From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.kernels.linux_lqx
Date: Mon, 13 May 2024 14:40:11 +0000
Message-ID: <311365.c2107800178@nixpkgs.nixlore.dev>
In-Reply-To: <311365@nixpkgs.nixlore.dev>
References: <311365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311365#issuecomment-2107800178
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, all I have is `boot.kernelPackages` set to `pkgs.linuxPackages_lqx` in my [config](https://github.com/GGG-KILLER/nixos-configs/blob/master/hosts/sora/configuration.nix):
![image](https://github.com/NixOS/nixpkgs/assets/5892127/3dd573da-077a-4522-90b2-2ec4a8632a48)

I tried to switch to
```nix
  boot.kernelPackages = pkgs.linuxPackagesFor (pkgs.linux_lqx.override {
    structuredExtraConfig = with lib.kernel; {
      ZSWAP_COMPRESSOR_DEFAULT = lib.mkForce (freeform "lz4");
      ZSWAP_COMPRESSOR_DEFAULT_LZ4 = lib.mkForce (option yes);
    };
  });
```
but it keeps trying to use zstd for some reason

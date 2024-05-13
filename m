From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.kernels.linux_lqx
Date: Mon, 13 May 2024 15:05:58 +0000
Message-ID: <311365.c2107908468@nixpkgs.nixlore.dev>
In-Reply-To: <311365@nixpkgs.nixlore.dev>
References: <311365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311365#issuecomment-2107908468
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, LQX seems to be the only one with the lz4 tweaks (since the ZSWAP stuff is behind a `optionalAttrs (isLqx)`), I've done the following and got LQX to build as well:
```nix
  boot.kernelPackages = pkgs.linuxPackagesFor (pkgs.linux_lqx.override {
    structuredExtraConfig = with lib.kernel; {
      ZSWAP_COMPRESSOR_DEFAULT_ZSTD = lib.mkForce (option no);
    };
  });
```

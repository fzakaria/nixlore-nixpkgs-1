From: "blakeashleyjr" <blakeashleyjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NVIDIA proprietary drivers fail on Wayland with the latest Linux kernel in NixOS unstable (24.11)
Date: Tue, 24 Sep 2024 22:09:50 +0000
Message-ID: <343774.c2372474621@nixpkgs.nixlore.dev>
In-Reply-To: <343774@nixpkgs.nixlore.dev>
References: <343774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343774#issuecomment-2372474621
X-GitHub-Login: blakeashleyjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those looking for a working system until this is fixed without going back too far in kernel versions, pinning to kernel version 6.10.11 resolves the issue for me:

```    
boot.kernelPackages = pkgs.linuxPackagesFor (pkgs.linux_5_10.override {
    argsOverride = rec {
      src = pkgs.fetchurl {
            url = "mirror://kernel/linux/kernel/v6.x/linux-${version}.tar.xz";
            sha256 = "+02gRvjBhRWfRTfe2IejCsxp2RxVWg/3+rxFIPWaMJY=";
      };
      version = "6.10.11";
      modDirVersion = "6.10.11";
      };
  });
```

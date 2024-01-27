From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_rpi3: fix build failure due to wrong Kconfig
Date: Sat, 27 Jan 2024 05:48:58 +0000
Message-ID: <284035.c1913015802@nixpkgs.nixlore.dev>
In-Reply-To: <284035@nixpkgs.nixlore.dev>
References: <284035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284035#issuecomment-1913015802
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The initial error is gone, but I'm now getting:
```
/nix/store/nmdqydqrbdz9y8161b9n0xjf7hsp3yy0-binutils-2.40/bin/ld: warning: -z relro ignored
  OBJCOPY modules.builtin.modinfo
  GEN     modules.builtin
  GEN     .vmlinux.objs
  MODPOST Module.symvers
ERROR: modpost: missing MODULE_LICENSE() in drivers/iommu/bcm2712-iommu.o
ERROR: modpost: missing MODULE_LICENSE() in drivers/iommu/bcm2712-iommu-cache.o
ERROR: modpost: "bcm2712_iommu_cache_flush" [drivers/iommu/bcm2712-iommu.ko] undefined!
make[1]: *** [../scripts/Makefile.modpost:126: Module.symvers] Error 1
make: *** [../Makefile:1966: modpost] Error 2
```

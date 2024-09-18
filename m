From: "nikolajsheller" <nikolajsheller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: framework-laptop-kmod with kernel 6.11-rc7 aka testing
Date: Wed, 18 Sep 2024 21:59:59 +0000
Message-ID: <342261.c2359478747@nixpkgs.nixlore.dev>
In-Reply-To: <342261@nixpkgs.nixlore.dev>
References: <342261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342261#issuecomment-2359478747
X-GitHub-Login: nikolajsheller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same problem is present in 6.11.0:
```
building '/nix/store/vywwkr597kgdabjp9pp2wayr00lyf5wl-etc.drv'...
/build/source/framework_laptop.c:358:19: error: initialization of 'void (*)(struct platform_device *)' from incompatible pointer type 'int (*)(struct platform_device *)' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Werror=incompatible-pointer-types8;;]
  358 |         .remove = framework_remove,
      |                   ^~~~~~~~~~~~~~~~
/build/source/framework_laptop.c:358:19: note: (near initialization for 'framework_driver.<anonymous>.remove')
cc1: some warnings being treated as errors
make[3]: *** [/nix/store/1781j66py0gf7mynqhh0wavdpvgrry4y-linux-6.11-dev/lib/modules/6.11.0/source/scripts/Makefile.build:244: /build/source/framework_laptop.o] Error 1
```

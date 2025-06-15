From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.packages.new-lg4ff: 0-unstable-2024-11-25 -> 0.5.0
Date: Sun, 15 Jun 2025 15:35:18 +0000
Message-ID: <411809.c2974093190@nixpkgs.nixlore.dev>
In-Reply-To: <411809@nixpkgs.nixlore.dev>
References: <411809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411809#issuecomment-2974093190
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm not sure how else to solve this. The kernel needs to be built with CONFIG_LOGIWHEELS_FF. I'm not sure what changed, since this used to be the case prior to 6.15.
> 
> Are you sure adding `CONFIG_LOGIWHEELS_FF` to kernel configs is necessary? Now that the flags are in the package file `KCFLAGS...`, I think you can remove the `kernelPatch` section. I tried building it with and without the `kernelPatch`. With the `kernelPatch` it obviously tries to recompile it. Without the `kernelPatch` it downloads the kernel from binary cache and the lg4ff module is copied to here: `./result/system/kernel-modules/lib/modules/6.15.0/updates/hid-logitech-new.ko.xz` Which I think is getting loaded as an out of tree module. And It's working just fine with my wheel.
> checking kernel derivation hash is in cache:
> ``` ❯ curl https://cache.nixos.org/0l5f2d1zx8zv60xkn5qf3d91dma07zqs.narinfo StorePath: /nix/store/0l5f2d1zx8zv60xkn5qf3d91dma07zqs-linux-6.15 URL: nar/14ddmhrinhym9x5rjnkj8pgqyn04zbc3lw335s2ha3vcyldn3a2k.nar.xz Compression: xz FileHash: sha256:14ddmhrinhym9x5rjnkj8pgqyn04zbc3lw335s2ha3vcyldn3a2k FileSize: 228179056 NarHash: sha256:0qsbysihjlcv8zkf9jkf56y77h4f9zk62qpfz990ji9psr96lf3d NarSize: 244176880 References: Deriver: 9ll2gfsvkl18arpxs1d127dy0fbzqfgv-linux-6.15.drv Sig: cache.nixos.org-1:w8h7f73UNM3owkOzAJmL5AqazlkDoliedZK27HpIqVPpdKc73b+uPzT8y2Qa89WyrSOkdLSpgr3x0dOLAdRrAQ== ```

I was under the impression that the module needs the kernel to be compiled with CONFIG_LOGIWHEELS_FF. I can't really try with my wheel atm, since I borrowed it, but I'll remove it from module, if it works for you.

From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.beta.open: fix compatibility with linux 6.12
Date: Sat, 23 Nov 2024 15:40:27 +0000
Message-ID: <358047.c2495517463@nixpkgs.nixlore.dev>
In-Reply-To: <358047@nixpkgs.nixlore.dev>
References: <358047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358047#issuecomment-2495517463
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This patch also needs to be applied to `latest` and `vulkan_beta`, they are affected by the same issue. Only `production` is not affected.

These versions don't compile on 6.12 and I didn't find a patch for the issue yet.

```
/build/source/kernel-open/nvidia-uvm/uvm_hmm.c: In function 'dmamap_src_sysmem_pages':
/build/source/kernel-open/nvidia-uvm/uvm_hmm.c:2697:17: error: implicit declaration of function 'PageSwapCache' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
 2697 |             if (PageSwapCache(src_page)) {
      |                 ^~~~~~~~~~~~~
```

Why is production not affected?

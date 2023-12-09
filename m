From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Kernel updates for 2023-12-08
Date: Sat, 09 Dec 2023 15:17:52 +0000
Message-ID: <272839.c1848437398@nixpkgs.nixlore.dev>
In-Reply-To: <272839@nixpkgs.nixlore.dev>
References: <272839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272839#issuecomment-1848437398
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke i686 build and thus is blocking channels, e.g.
https://hydra.nixos.org/build/243596962/nixlog/1
```
In function 'xen_vcpu_setup',
    inlined from 'xen_vcpu_setup_restore' at ../arch/x86/xen/enlighten.c:111:3,
    inlined from 'xen_vcpu_restore' at ../arch/x86/xen/enlighten.c:141:3:
./../include/linux/compiler_types.h:357:45: error: call to '__compiletime_assert_379' declared with attribute error: BUILD_BUG_ON failed: sizeof(*vcpup) > SMP_CACHE_BYTES
  357 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
      |                                             ^
```
(verified by bisecting nixpkgs)

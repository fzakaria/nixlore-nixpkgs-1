From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Excessive CPU/Memory utilization evaluating cross-compiled packages causing OOMs during evaluation
Date: Sat, 05 Oct 2024 20:56:20 +0000
Message-ID: <338231.c2395195117@nixpkgs.nixlore.dev>
In-Reply-To: <338231@nixpkgs.nixlore.dev>
References: <338231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338231#issuecomment-2395195117
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, Just ran into this issue with `nix build .#pkgsCross.aarch64-multiplatform.azure-cli` (which is a Python package). Got to 30GB+ memory usage and no visible progress before I killed it and started looking at the issue tracker. Patching out the override function indeed bypasses this issue for me.

Edit: Not sure if this is related (or related to the workaround), but although eval is "fixed", the memory usage blows up completely during the `installPhase` of `azure-cli` in this cross configuration - `default-builder.sh` is calling itself recursively (and maybe even exponentially - note the downward line below - that one eventually spawns even more subtrees).

```
$ ps faux | grep default
nixbld1   255888  1.0  0.0   6020  5148 ?        Ss   23:15   0:00      \_ bash -e /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
nixbld1   256114  0.0  0.0   5968  4256 ?        S    23:16   0:00          \_ bash -e /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
nixbld1   256127  0.0  0.0   5968  4236 ?        S    23:16   0:00          |   \_ bash -e /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
nixbld1   256134  0.0  0.0   5968  4236 ?        S    23:16   0:00          |       \_ bash -e /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
nixbld1   256146  0.0  0.0   5968  4236 ?        S    23:16   0:00          |           \_ bash -e /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
nixbld1   256154  0.0  0.0   5968  4236 ?        S    23:16   0:00          |               \_ bash -e /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
nixbld1   256163  0.0  0.0   5968  4236 ?        S    23:16   0:00          |                   \_ bash -e /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
nixbld1   256171  0.0  0.0   5968  4236 ?        S    23:16   0:00          |                       \_ bash -e /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
nixbld1   256178  0.0  0.0   5968  4236 ?        S    23:16   0:00          |                           \_ bash -e /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
nixbld1   256186  0.0  0.0   5968  4236 ?        S    23:16   0:00          |                               \_ bash -e /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
nixbld1   256196  0.0  0.0   5968  4236 ?        S    23:16   0:00          |                                   \_ bash -e /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
nixbld1   256205  0.0  0.0   6104  4236 ?        S    23:16   0:00          |                                       \_ bash -e /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
nixbld1   256214  0.0  0.0   6104  4268 ?        S    23:16   0:00          |                                           \_ bash -e /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
nixbld1   256223  0.0  0.0   6104  4208 ?        S    23:16   0:00          |                                               \_ bash -e /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
nixbld1   256231  0.0  0.0   6104  4208 ?        S    23:16   0:00          |                                                   \_ bash -e /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
nixbld1   256242  0.0  0.0   6240  4364 ?        S    23:16   0:00          |                                                       \_ bash -e /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
nixbld1   256251  0.0  0.0   6240  4396 ?        S    23:16   0:00          |                                                           \_ bash -e /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
nixbld1   256260  0.0  0.0   6240  4344 ?        S    23:16   0:00          |                                                               \_ bash -e /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
nixbld1   256269  0.0  0.0   6240  4360 ?        S    23:16   0:00          |                                                                   \_ bash -e /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
nixbld1   256278  0.0  0.0   6376  4496 ?        S    23:16   0:00          |                                                                       \_ bash -e /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
nixbld1   256287  0.0  0.0   6376  4524 ?        S    23:16   0:00          |                                                                           \_ bash -e /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
nixbld1   256296  0.0  0.0   6376  4480 ?        S    23:16   0:00          |                                                                               \_ bash -e /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
nixbld1   256305  0.0  0.0   6376  4488 ?        S    23:16   0:00          |                                                                                   \_ bash -e /nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh
[...]
```

Edit2: This was actually related to https://github.com/NixOS/nixpkgs/pull/346715 , it doesn't explode like this with only the workaround on master.

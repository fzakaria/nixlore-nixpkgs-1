From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thrift: fix python3 nativeBuildInputs
Date: Thu, 26 Dec 2024 11:38:44 +0000
Message-ID: <368304.c2562527590@nixpkgs.nixlore.dev>
In-Reply-To: <368304@nixpkgs.nixlore.dev>
References: <368304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368304#issuecomment-2562527590
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-diff` indicates that switching to `withPackages` doesn't help:
```
nix-diff /nix/store/whkcs0mgfgsczdkb0ihpqvng4lvrq2i2-thrift-stat
ic-x86_64-unknown-linux-musl-0.18.1.drv /nix/store/x4l7zvj9rsl21gnjkc6dlhifdirzsii9-thrift-static-x86_64-unknown-linux-musl-0.
18.1.drv
- /nix/store/whkcs0mgfgsczdkb0ihpqvng4lvrq2i2-thrift-static-x86_64-unknown-linux-musl-0.18.1.drv:{out}
+ /nix/store/x4l7zvj9rsl21gnjkc6dlhifdirzsii9-thrift-static-x86_64-unknown-linux-musl-0.18.1.drv:{out}
• The set of input derivation names do not match:
    - python3-3.12.8
    - python3.12-setuptools-75.3.0-x86_64-unknown-linux-musl
    + python3-static-x86_64-unknown-linux-musl-3.12.8-env
• The environments do not match:
    nativeBuildInputs=''
    /nix/store/divlf5r1szymxm91idm9v76nmawjsplz-bison-3.8.2 /nix/store/38cffsqqx823crf1i4bcf6zz1qz1hgpd-cmake-3.30.5 /nix/store/gmhlgmbc9fdkyq68w601vnv9l09899hb-flex-2.6.4 /nix/store/01rcbfq8pmkk8nxxia2jwgrp2g0w4fmf-x86_64-unknown-linux-musl-pkg-config-wrapper-0.29.2 /nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8 /nix/store/m3gsnx49mnpzkmp56pysrc64106cai1r-python3.12-setuptools-75.3.0-x86_64-unknown-linux-musl/nix/store/sgpmz9cvgp0j9sfdi7q2p8jbid93ia7b-python3-static-x86_64-unknown-linux-musl-3.12.8-env
''
```
:face_with_diagonal_mouth:

From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] itstool: fix cross
Date: Sun, 15 Sep 2024 21:37:11 +0000
Message-ID: <341556.c2351799715@nixpkgs.nixlore.dev>
In-Reply-To: <341556@nixpkgs.nixlore.dev>
References: <341556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341556#issuecomment-2351799715
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I don't understand - how can I tell that that is the build python (and not the host python) when not cross-compilling? If I build it for `aarch64` the script references the `aarch64` Python, which is not the build Python, but the host (?) Python?

You can't since they'll be identical when build == host == target

> ```
> $ nix build .#pkgsCross.aarch64-multiplatform.itstool -L
> $ nix path-info -r ./result
> /nix/store/0j9r1vfz5izd8d1kn7gfjlwsnk1xlyad-tzdata-aarch64-unknown-linux-gnu-2024a
> /nix/store/72ra208yzk1sisi0f9kgav4k4686r2p5-libgcc-aarch64-unknown-linux-gnu-13.3.0
> /nix/store/qa51m8r8rjnigk5hf7sxv0hw7qr7l4bc-glibc-aarch64-unknown-linux-gnu-2.39-52
> /nix/store/2rdds31371m6x27dvdrm8pc3hmrg25i6-bash-aarch64-unknown-linux-gnu-5.2p32
> /nix/store/dvjmqzjcf4y93x4hfxghfrv71rzbh71i-find-xml-catalogs-hook
> /nix/store/wljxp6bag5nfffy8rv2j46c7x2a86896-libxml2-aarch64-unknown-linux-gnu-2.13.3
> /nix/store/xkjsjqp9wi1fss88zlvky0kl3x2bg170-libxml2-aarch64-unknown-linux-gnu-2.13.3-bin
> /nix/store/2wzz79ffjy4virjsmzzam4ppfdbwpail-libxml2-aarch64-unknown-linux-gnu-2.13.3-dev
> /nix/store/5nfb5ir6bjpfi0g3pbas1lz3m0ln4hdr-libxcrypt-aarch64-unknown-linux-gnu-4.4.36
> /nix/store/7r4sjncjs4m7ppbb7zk2s8ygrpfwm828-ncurses-aarch64-unknown-linux-gnu-6.4.20221231
> /nix/store/7sxq0qszphhcwfrd5qa178qfqp0xr959-gdbm-aarch64-unknown-linux-gnu-1.24-lib
> /nix/store/ak1s71zikj63ly0b580r4kvms5av3hm0-aarch64-unknown-linux-gnu-gcc-13.3.0-lib
> /nix/store/fvjy3a1xmykqqx3irhxnni9wb3ngxc16-libxml2-aarch64-unknown-linux-gnu-2.13.3-py
> /nix/store/h24ricq8f5qv7qlafjyhcmrkm2lqnc1b-mpdecimal-aarch64-unknown-linux-gnu-4.0.0
> /nix/store/hy4ivd204zf9f9gh29vkpyw25qia375c-expat-aarch64-unknown-linux-gnu-2.6.2
> /nix/store/icklqsfn341r0mgb45gqpkdpwxpkcgf8-zlib-aarch64-unknown-linux-gnu-1.3.1
> /nix/store/jns7ynilqnibykg7465hc8ppzwlrz1bs-libffi-aarch64-unknown-linux-gnu-3.4.6
> /nix/store/mpn223f5bljipm7ry0zlzvgnf3lkx726-xz-aarch64-unknown-linux-gnu-5.6.2
> /nix/store/n1dyczka2rhhiadlaygrcv80sqwk36f2-mailcap-aarch64-unknown-linux-gnu-2.1.54
> /nix/store/sgzcv86wwc0z46z8p1g0dchsd9npxzdp-bzip2-aarch64-unknown-linux-gnu-1.0.8
> /nix/store/xf2i6hcgvnl2gv3cdyiv9w6ccj5z4608-sqlite-aarch64-unknown-linux-gnu-3.46.0
> /nix/store/yxvg4kanwz0q9gdxh6y107gzyxc15shd-readline-aarch64-unknown-linux-gnu-8.2p10
> /nix/store/zy5hqwkbiicpxynqsgxmgi68vfqf0axc-openssl-aarch64-unknown-linux-gnu-3.0.14
> /nix/store/vc4xlrlswjpwfjcd1f018ykpdd3rla8i-python3-aarch64-unknown-linux-gnu-3.12.5   <--
> /nix/store/xyz3fwvc0gn2p5s3a4b43lmqlm7vsprm-itstool-aarch64-unknown-linux-gnu-2.0.7
> ```
>
> As far as I can tell the final package is a Python script so we need an interpreter, no?

I applied the changes in the first commit to master and what's in my previous comment is what I see, do you have binfmt enabled? because that can hide cross issues so it shouldn't be used when working on nixpkgs.

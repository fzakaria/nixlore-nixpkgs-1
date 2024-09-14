From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] itstool: fix cross
Date: Sat, 14 Sep 2024 21:54:33 +0000
Message-ID: <341556.c2351171504@nixpkgs.nixlore.dev>
In-Reply-To: <341556@nixpkgs.nixlore.dev>
References: <341556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341556#issuecomment-2351171504
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Output depends on the build python

```
$ nix path-info -r ./result
/nix/store/lw2macnzp3av47m41qv6vcnq2daibgl1-libunistring-1.2
/nix/store/8hq38sx1hjgganlj6dn0fvvba0g7gcpi-libidn2-2.3.7
/nix/store/x45xiwvk2v97bw1yp1vb6rnmvhagpgyz-xgcc-13.3.0-libgcc
/nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52
/nix/store/1w90l4fm5lzhlybipfilyjij2das6w98-openssl-3.0.14
/nix/store/q0iz2x35ki1aaqpjagjfi8s7q053cmc5-gcc-13.3.0-libgcc
/nix/store/22nxhmsfcv2q2rpkmfvzwg2w5z1l231z-gcc-13.3.0-lib
/nix/store/dvjmqzjcf4y93x4hfxghfrv71rzbh71i-find-xml-catalogs-hook
/nix/store/72ra208yzk1sisi0f9kgav4k4686r2p5-libgcc-aarch64-unknown-linux-gnu-13.3.0
/nix/store/qa51m8r8rjnigk5hf7sxv0hw7qr7l4bc-glibc-aarch64-unknown-linux-gnu-2.39-52
/nix/store/wljxp6bag5nfffy8rv2j46c7x2a86896-libxml2-aarch64-unknown-linux-gnu-2.13.3
/nix/store/xkjsjqp9wi1fss88zlvky0kl3x2bg170-libxml2-aarch64-unknown-linux-gnu-2.13.3-bin
/nix/store/2wzz79ffjy4virjsmzzam4ppfdbwpail-libxml2-aarch64-unknown-linux-gnu-2.13.3-dev
/nix/store/3hxxbbjc8r66nravvjind6ixhz7cpij1-mpdecimal-4.0.0
/nix/store/3zrkasqf3sqr9ff6sv5fddhlbf072a36-mailcap-2.1.54
/nix/store/4w3c2c11j2kmwxrznji2i7is53z5aldi-xz-5.6.2
/nix/store/4ybgqxv43z9sk9lccwq6dgmz6j32syr1-libffi-3.4.6
/nix/store/897xqnq52vw76991r5m80h9j91370vj9-tzdata-2024a
/nix/store/8ad0k7rbn3rr9qiya29464g52asndxqi-gdbm-1.24-lib
/nix/store/f0dmadrh535bpayz2r4q5lslg0m17lnw-expat-2.6.2
/nix/store/fvjy3a1xmykqqx3irhxnni9wb3ngxc16-libxml2-aarch64-unknown-linux-gnu-2.13.3-py
/nix/store/rqs1zrcncqz3966khjndg1183cpdnqxs-zlib-1.3.1
/nix/store/g2i5j8i0bwfih7hg2wbc15k2969bckn3-sqlite-3.46.0
/nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32
/nix/store/lhfgwjwwdacygiq702yvbahvpqmxivpx-libxcrypt-4.4.36
/nix/store/qhf8n3srrg0vdd44k7q71fb0p5az15b5-bzip2-1.0.8
/nix/store/z7nr6aqlzv51pk5ar8bgzg2alfqvi8fd-ncurses-6.4.20221231
/nix/store/xxcf5gwyn5pldv4b4wa2jw6vqg7v55y6-readline-8.2p10
/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5
/nix/store/h1ip4jlifkwfvcdi3vz5k9vgcsj9n86c-itstool-aarch64-unknown-linux-gnu-2.0.7
```

```
$ nix why-depends ./result "/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5" --all --precise
/nix/store/h1ip4jlifkwfvcdi3vz5k9vgcsj9n86c-itstool-aarch64-unknown-linux-gnu-2.0.7
└───bin/.itstool-wrapped: …#!/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python -s.#.…
    bin/itstool: …':'}.PATH=${PATH/':''/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin'':'/':'}.PAT…
    → /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5
```

In addition to the build script checking the python wrong there's also a bug in wrapPython related to the python splicing which https://github.com/NixOS/nixpkgs/pull/228139 will fix one day


Simplest fix would be to replace the build python references because the other paths are correct.

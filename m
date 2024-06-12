From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] freebsd: various improvements and new packages
Date: Wed, 12 Jun 2024 05:38:27 +0000
Message-ID: <315176.c2162145798@nixpkgs.nixlore.dev>
In-Reply-To: <315176@nixpkgs.nixlore.dev>
References: <315176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315176#issuecomment-2162145798
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `freebsd.libcxxrt` closure seems like it contains the whole llvm toolchain

nix-store --query --tree $(nix-build -A pkgsCross.x86_64-freebsd.freebsd.libcxxrt)
```
/nix/store/9a0k2rrpyiwxbgqb3a0v1gmvs0z7n95c-libcxxrt-x86_64-unknown-freebsd-14.0.0
├───/nix/store/9lzbpwsl4wqg7x10mdni6gy120smlmmy-libc-x86_64-unknown-freebsd-14.0.0
│   └───/nix/store/9lzbpwsl4wqg7x10mdni6gy120smlmmy-libc-x86_64-unknown-freebsd-14.0.0 [...]
└───/nix/store/90i7wmzlkv7rfgnd0ij2d78sy3s14bki-x86_64-unknown-freebsd-clang-wrapper-17.0.6
    ├───/nix/store/28gpmx3z6ss3znd7fhmrzmvk3x5lnfbk-gnugrep-3.11
    │   ├───/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52
    │   │   ├───/nix/store/1q9vc0lq7qjlfjz47mfmlzdf86c543jy-xgcc-13.2.0-libgcc
    │   │   ├───/nix/store/ic63ay0py10fyryaw7345k4ps32da33w-libidn2-2.3.7
    │   │   │   ├───/nix/store/yfp7dr8m7zi7kxk49wd714gwvhb105hf-libunistring-1.1
    │   │   │   │   └───/nix/store/yfp7dr8m7zi7kxk49wd714gwvhb105hf-libunistring-1.1 [...]
    │   │   │   └───/nix/store/ic63ay0py10fyryaw7345k4ps32da33w-libidn2-2.3.7 [...]
    │   │   └───/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52 [...]
    │   ├───/nix/store/g3vi60zgyjsvij7xkk6dxky1hkwh0ynd-pcre2-10.43
    │   │   ├───/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52 [...]
    │   │   └───/nix/store/g3vi60zgyjsvij7xkk6dxky1hkwh0ynd-pcre2-10.43 [...]
    │   └───/nix/store/28gpmx3z6ss3znd7fhmrzmvk3x5lnfbk-gnugrep-3.11 [...]
    ├───/nix/store/306znyj77fv49kwnkpxmb0j2znqpa8bj-bash-5.2p26
    │   ├───/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52 [...]
    │   └───/nix/store/306znyj77fv49kwnkpxmb0j2znqpa8bj-bash-5.2p26 [...]
    ├───/nix/store/30gv8ad6a58cjkhsg8f24id4bjdzpcsg-compiler-rt-x86_64-unknown-freebsd-17.0.6
    ├───/nix/store/9lzbpwsl4wqg7x10mdni6gy120smlmmy-libc-x86_64-unknown-freebsd-14.0.0 [...]
    ├───/nix/store/gnjp969f02l4fp2bj6vxibnb6c0qfqb5-expand-response-params
    │   └───/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52 [...]
    ├───/nix/store/php4qidg2bxzmm79vpri025bqi0fa889-coreutils-9.5
    │   ├───/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52 [...]
    │   ├───/nix/store/5nk2ga7i2f030am4qpcdsd8qlk6i3z83-attr-2.5.2
    │   │   ├───/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52 [...]
    │   │   └───/nix/store/5nk2ga7i2f030am4qpcdsd8qlk6i3z83-attr-2.5.2 [...]
    │   ├───/nix/store/7ivacs3m2fm19hyxdmrs05xisj82v6y5-gmp-with-cxx-6.3.0
    │   │   ├───/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52 [...]
    │   │   ├───/nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib
    │   │   │   ├───/nix/store/0rxb3ixzk4zaqivc9s795m0a3679wbw2-gcc-13.2.0-libgcc
    │   │   │   ├───/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52 [...]
    │   │   │   └───/nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib [...]
    │   │   └───/nix/store/7ivacs3m2fm19hyxdmrs05xisj82v6y5-gmp-with-cxx-6.3.0 [...]
    │   ├───/nix/store/mjgi65m3hgzqqvqcix848gskkw5zzwi9-acl-2.3.2
    │   │   ├───/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52 [...]
    │   │   ├───/nix/store/5nk2ga7i2f030am4qpcdsd8qlk6i3z83-attr-2.5.2 [...]
    │   │   └───/nix/store/mjgi65m3hgzqqvqcix848gskkw5zzwi9-acl-2.3.2 [...]
    │   └───/nix/store/php4qidg2bxzmm79vpri025bqi0fa889-coreutils-9.5 [...]
    ├───/nix/store/9mr86gvjgm254jmbw285f3vn1ic6z4iv-x86_64-unknown-freebsd-llvm-binutils-wrapper-17.0.6
    │   ├───/nix/store/306znyj77fv49kwnkpxmb0j2znqpa8bj-bash-5.2p26 [...]
    │   ├───/nix/store/9lzbpwsl4wqg7x10mdni6gy120smlmmy-libc-x86_64-unknown-freebsd-14.0.0 [...]
    │   ├───/nix/store/ar57w399dhm6rvc1v3zdnd1qdba04fc4-llvm-binutils-17.0.6
    │   │   ├───/nix/store/2a9v95z4v1jlmyzzpkiq78y4vf1b3nq6-llvm-17.0.6
    │   │   │   ├───/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52 [...]
    │   │   │   ├───/nix/store/j4m3lwhh4x0bzilvi77d512ahry775nq-ncurses-6.4
    │   │   │   │   ├───/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52 [...]
    │   │   │   │   └───/nix/store/j4m3lwhh4x0bzilvi77d512ahry775nq-ncurses-6.4 [...]
    │   │   │   ├───/nix/store/lv6nackqis28gg7l2ic43f6nk52hb39g-zlib-1.3.1
    │   │   │   │   └───/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52 [...]
    │   │   │   ├───/nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib [...]
    │   │   │   ├───/nix/store/3dw83mb8zpmfgdywlddmy6py661x9z9b-llvm-17.0.6-lib
    │   │   │   │   ├───/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52 [...]
    │   │   │   │   ├───/nix/store/j4m3lwhh4x0bzilvi77d512ahry775nq-ncurses-6.4 [...]
    │   │   │   │   ├───/nix/store/kbg5m7fyi1w23fyfmxjhhzcbd577rpg0-libffi-3.4.6
    │   │   │   │   │   ├───/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52 [...]
    │   │   │   │   │   └───/nix/store/kbg5m7fyi1w23fyfmxjhhzcbd577rpg0-libffi-3.4.6 [...]
    │   │   │   │   ├───/nix/store/lv6nackqis28gg7l2ic43f6nk52hb39g-zlib-1.3.1 [...]
    │   │   │   │   ├───/nix/store/kf7fzax0av9him9m4zcmbqmihh5108wq-libxml2-2.12.7
    │   │   │   │   │   ├───/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52 [...]
    │   │   │   │   │   ├───/nix/store/lv6nackqis28gg7l2ic43f6nk52hb39g-zlib-1.3.1 [...]
    │   │   │   │   │   └───/nix/store/kf7fzax0av9him9m4zcmbqmihh5108wq-libxml2-2.12.7 [...]
    │   │   │   │   ├───/nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib [...]
    │   │   │   │   └───/nix/store/3dw83mb8zpmfgdywlddmy6py661x9z9b-llvm-17.0.6-lib [...]
    │   │   │   └───/nix/store/5jd2n4igjfag33424vn8lyzwy3c6zvf7-libpfm-4.13.0
    │   │   │       └───/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52 [...]
    │   │   └───/nix/store/5bmxfn5qdigwh019miq0yqaafjpvbywk-lld-17.0.6
    │   │       ├───/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52 [...]
    │   │       ├───/nix/store/lv6nackqis28gg7l2ic43f6nk52hb39g-zlib-1.3.1 [...]
    │   │       ├───/nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib [...]
    │   │       ├───/nix/store/3dw83mb8zpmfgdywlddmy6py661x9z9b-llvm-17.0.6-lib [...]
    │   │       └───/nix/store/zdz0gqraaqi0dczwcl6mn5vk3zfjjxl3-lld-17.0.6-lib
    │   ├───/nix/store/gnjp969f02l4fp2bj6vxibnb6c0qfqb5-expand-response-params [...]
    │   ├───/nix/store/php4qidg2bxzmm79vpri025bqi0fa889-coreutils-9.5 [...]
    │   └───/nix/store/9mr86gvjgm254jmbw285f3vn1ic6z4iv-x86_64-unknown-freebsd-llvm-binutils-wrapper-17.0.6 [...]
    ├───/nix/store/g65yzxk9vggn3s55svvl7370yqlgpblj-compiler-rt-x86_64-unknown-freebsd-17.0.6-dev
    │   └───/nix/store/30gv8ad6a58cjkhsg8f24id4bjdzpcsg-compiler-rt-x86_64-unknown-freebsd-17.0.6 [...]
    ├───/nix/store/xsrgnv6hbx1fhr8wmpaqpnh6vpkxxjy5-clang-17.0.6-lib
    │   ├───/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52 [...]
    │   ├───/nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib [...]
    │   ├───/nix/store/3dw83mb8zpmfgdywlddmy6py661x9z9b-llvm-17.0.6-lib [...]
    │   └───/nix/store/xsrgnv6hbx1fhr8wmpaqpnh6vpkxxjy5-clang-17.0.6-lib [...]
    ├───/nix/store/hwdd1q4h8vc6d27r1ppvq9xxg8k2d362-clang-17.0.6
    │   ├───/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52 [...]
    │   ├───/nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib [...]
    │   ├───/nix/store/3dw83mb8zpmfgdywlddmy6py661x9z9b-llvm-17.0.6-lib [...]
    │   └───/nix/store/xsrgnv6hbx1fhr8wmpaqpnh6vpkxxjy5-clang-17.0.6-lib [...]
    └───/nix/store/90i7wmzlkv7rfgnd0ij2d78sy3s14bki-x86_64-unknown-freebsd-clang-wrapper-17.0.6 [...]
```

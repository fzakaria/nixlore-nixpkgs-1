From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: expose script as top level package
Date: Sat, 07 Sep 2024 20:16:59 +0000
Message-ID: <340162.c2336429086@nixpkgs.nixlore.dev>
In-Reply-To: <340162@nixpkgs.nixlore.dev>
References: <340162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340162#issuecomment-2336429086
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the aarch64-Darwin review:
```sh
error: builder for '/nix/store/m6x5zc5i224ind4r0ls17dxxrh7w7y7f-tzdata-2024b.drv' failed with exit code 2;
       last 10 log lines:
       > ./zdump -i -c 2050 "$PWD/tzs2050.dir/Pacific/Palau" >tzs2050.dir/Pacific/Palau.zd
       > ./zdump -i -c 2050 "$PWD/tzs2050.dir/Pacific/Pitcairn" >tzs2050.dir/Pacific/Pitcairn.zd
       > ./zdump -i -c 2050 "$PWD/tzs2050.dir/Pacific/Port_Moresby" >tzs2050.dir/Pacific/Port_Moresby.zd
       > ./zdump -i -c 2050 "$PWD/tzs2050.dir/Pacific/Rarotonga" >tzs2050.dir/Pacific/Rarotonga.zd
       > ./zdump -i -c 2050 "$PWD/tzs2050.dir/Pacific/Tahiti" >tzs2050.dir/Pacific/Tahiti.zd
       > ./zdump -i -c 2050 "$PWD/tzs2050.dir/Pacific/Tarawa" >tzs2050.dir/Pacific/Tarawa.zd
       > ./zdump -i -c 2050 "$PWD/tzs2050.dir/Pacific/Tongatapu" >tzs2050.dir/Pacific/Tongatapu.zd
       > make[1]: Leaving directory '/private/tmp/nix-build-tzdata-2024b.drv-0'
       > rm -fr tzs2050.dir
       > mv to2050new.tzs.out to2050new.tzs
       For full logs, run 'nix log /nix/store/m6x5zc5i224ind4r0ls17dxxrh7w7y7f-tzdata-2024b.drv'.
error: 1 dependencies of derivation '/nix/store/r574j91mjhf86wid804d6n3cqx1djrgb-python3-3.12.5.drv' failed to build
building '/nix/store/aqq9ipnrqim5qnfiim6dqxn72vximyqf-autoreconf-hook.drv'...
error: 1 dependencies of derivation '/nix/store/3d5m1qk6jc6wkkb1cz62lak86rdmlkss-clang-16.0.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gfbfvid3shiibyi2fg6hp9cvnzk96c1x-clang-16.0.6.drv' failed to build
error (ignored): error: cannot unlink '/private/tmp/nix-build-cmake-minimal-3.29.6.drv-0/cmake-3.29.6/Tests/RunCMake/Cpplint': Directory not empty
error (ignored): error: cannot unlink '/private/tmp/nix-build-gnum4-1.4.19.drv-0/m4-1.4.19': Directory not empty
building '/nix/store/vyl060wkn7jclyyg3xr36n8671jmb8pw-die-hook.drv'...
building '/nix/store/aismd906v0man4lnngm2gk8yksirq73y-e2fsprogs-1.47.1.drv'...
building '/nix/store/a3ldz26dj8p7fadm0ggxhdk3yw9nz0gw-expand-response-params.drv'...
building '/nix/store/4i8and5yc22b4xgh4750vwjji8z3jvir-gnu-config-2024-01-01.drv'...
error: 1 dependencies of derivation '/nix/store/79lvvnhczswxxhjz0l54hy6b70yzmv6s-llvm-16.0.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/813f19l6i9jgd1fsd76hhx094q1bdf70-meson-1.5.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9y30lci7c6jp933z5g2v5vv89v41ccla-python3-3.12.5-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lagps4k9zkm6y67lasa9fzrkd2kyv44m-python3.12-recommonmark-0.7.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/73jhx2bdvslq94qqsn9igc8rqvl5z7yg-python3.12-sphinx-7.3.7.drv' failed to build
building '/nix/store/bja0qmqp676bibh7yyplibwpmpwfmi4q-readline-8.2p13.drv'...
error: 1 dependencies of derivation '/nix/store/w7jlvgzd1cdqs9cbfip17qq348rs7dz7-bootstrap-stage3-clang-wrapper-16.0.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g7ims7qlknxs4a3phqz3i8mw7w2q78cf-bootstrap-stage4-clang-wrapper-16.0.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/20w459f19lq1y4kdn1lmaa30jyrj1d5i-cctools-binutils-darwin-1010.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mbl4hpyq3m5d2jawj8a6rm5nsaq2w1rh-cctools-binutils-darwin-1010.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/01ynygdkngbdq86b88vndwdxsysl44ys-clang-wrapper-16.0.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4d3c80i9czmdrqhgxygqyxp83kr0r4h8-clang-wrapper-16.0.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pyjyvnsdm538inmh2arrkny9spiqzmwp-libiconv-99.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s8kx3kqvhcqslzm3jcgn6g3i3shsw61q-libiconv-99.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c449ah7zrw8pqfzql228zpi78h2xpi1k-perl-5.38.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nzij7nh9ksvc56yswyfrpzppxc5dnic0-stdenv-darwin.drv' failed to build
error: build of '/nix/store/0rrcrrbmpfg1g747v6dbww12172v7ff3-bash-5.2p32.drv', '/nix/store/7v76719hjb8vlwwhxslwvlrfrci5a0c0-bash-interactive-5.2p32.drv', '/nix/store/nzij7nh9ksvc56yswyfrpzppxc5dnic0-stdenv-darwin.drv' failed
```

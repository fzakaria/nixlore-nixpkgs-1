From: "sukhmel" <sukhmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: condition doFakeLibgcc on !stdenv.hostPlatform.isStatic
Date: Sat, 19 Jul 2025 18:33:13 +0000
Message-ID: <417354.c3092503228@nixpkgs.nixlore.dev>
In-Reply-To: <417354@nixpkgs.nixlore.dev>
References: <417354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417354#issuecomment-3092503228
X-GitHub-Login: sukhmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We don't support this on Darwin, please use a Linux system.

this doesn't work on my linux CI either, but it takes forever to push to CI and wait for it to break, trying to guess what is the correct package name to try building. On Linux, we still run a cross compilation build, because it's set up that way and I am not really up to changing this.

Upd: this is the output of the initial whole broken build on Linux machine:

```shell
ERROR: noBrokenSymlinks: the symlink /nix/store/3lybj15xkhmnwijflvyfahki2y8ckica-libunwind-static-x86_64-unknown-linux-musl-19.1.7/lib/libgcc_s.so points to a missing target: /nix/store/3lybj15xkhmnwijflvyfahki2y8ckica-libunwind-static-x86_64-unknown-linux-musl-19.1.7/lib/libunwind.so
ERROR: noBrokenSymlinks: the symlink /nix/store/3lybj15xkhmnwijflvyfahki2y8ckica-libunwind-static-x86_64-unknown-linux-musl-19.1.7/lib/libgcc_s.so.1 points to a missing target: /nix/store/3lybj15xkhmnwijflvyfahki2y8ckica-libunwind-static-x86_64-unknown-linux-musl-19.1.7/lib/libunwind.so
ERROR: noBrokenSymlinks: found 2 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
error: builder for '/nix/store/r51r87qla7afsk1qlml8iz7zzmk716qw-libunwind-static-x86_64-unknown-linux-musl-19.1.7.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/2y2qvjgmq3js76mhijh4nnixdxa51qqd-x86_64-unknown-linux-musl-clang-wrapper-19.1.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/shwq2yrnzr02dz3fxid7rjl2qsksa4rp-rust-default-1.88.0.drv' failed to build
error: build of '/nix/store/jb8v8041cbrwhyxqv86flkklz3bzrzhb-docker-27.5.1.drv', '/nix/store/mvcsvkk35r1pm2zw2hl26zcfkj2m5c0l-stdenv-linux.drv', '/nix/store/shwq2yrnzr02dz3fxid7rjl2qsksa4rp-rust-default-1.88.0.drv' failed
```

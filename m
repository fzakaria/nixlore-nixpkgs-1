From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-init: 0.3.0 -> 0.3.1
Date: Thu, 15 Aug 2024 15:57:55 +0000
Message-ID: <334545.c2291596642@nixpkgs.nixlore.dev>
In-Reply-To: <334545@nixpkgs.nixlore.dev>
References: <334545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334545#issuecomment-2291596642
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still fails to build for me on 0f6a8937d31c36016b0d681f2a148bcd7a78199a:
```
...

The following warnings were emitted during compilation:

warning: libgit2-sys@0.16.2+1.7.2: failed to probe system libgit2: 

error: failed to run custom build command for `libgit2-sys v0.16.2+1.7.2`

...

  cargo:warning=failed to probe system libgit2: 
  pkg-config exited with status code 1
  > PKG_CONFIG_PATH=/nix/store/3kq4gkvj3kd07k3dsz5kcxfnfbgz3k9a-bzip2-1.0.8-dev/lib/pkgconfig:/nix/store/wsv4nk804b2gwglgzvgwp8h4xqjk23xh-curl-8.9.0-dev/lib/pkgconfig:/nix/store/dvq6bap6fi85whpsx363kcwr7p70q94r-brotli-1.1.0-dev/lib/pkgconfig:/nix/store/wnjrsgfv3jncmf2yx0kb84fn05zppp34-libkrb5-1.21.3-dev/lib/pkgconfig:/nix/store/ax7aw1gacjs7l8cqq7yj8w6bn864qd1q-nghttp2-1.62.1-dev/lib/pkgconfig:/nix/store/1lhdfnq0lk84ccby3ll01snxqgfxsw36-libidn2-2.3.7-dev/lib/pkgconfig:/nix/store/xznbpwh1sxaamd2srd1i80il422k6kfc-openssl-3.0.14-dev/lib/pkgconfig:/nix/store/zp3acgr7k0kfip6l04vz50hfyj5hnnw4-libpsl-0.21.5-dev/lib/pkgconfig:/nix/store/1lrkymch3y0adliv36ikdddfsvif277q-libssh2-1.11.0-dev/lib/pkgconfig:/nix/store/vsygj2vzwqr9x7rzq4v3prcv2blkggmx-zlib-1.3.1-dev/lib/pkgconfig:/nix/store/5pka8lh8h9myxkxpw23cm3bvlqawb6zd-zstd-1.5.6-dev/lib/pkgconfig:/nix/store/gc9v4izlrdx9z98s5rhql3xksb49p9p7-libgit2-1.8.1-dev/lib/pkgconfig PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --libs --cflags libgit2 libgit2 >= 1.7.2 libgit2 < 1.8.0

  The system library `libgit2` required by crate `libgit2-sys` was not found.
  The file `libgit2.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/3kq4gkvj3kd07k3dsz5kcxfnfbgz3k9a-bzip2-1.0.8-dev/lib/pkgconfig
      - /nix/store/wsv4nk804b2gwglgzvgwp8h4xqjk23xh-curl-8.9.0-dev/lib/pkgconfig
      - /nix/store/dvq6bap6fi85whpsx363kcwr7p70q94r-brotli-1.1.0-dev/lib/pkgconfig
      - /nix/store/wnjrsgfv3jncmf2yx0kb84fn05zppp34-libkrb5-1.21.3-dev/lib/pkgconfig
      - /nix/store/ax7aw1gacjs7l8cqq7yj8w6bn864qd1q-nghttp2-1.62.1-dev/lib/pkgconfig
      - /nix/store/1lhdfnq0lk84ccby3ll01snxqgfxsw36-libidn2-2.3.7-dev/lib/pkgconfig
      - /nix/store/xznbpwh1sxaamd2srd1i80il422k6kfc-openssl-3.0.14-dev/lib/pkgconfig
      - /nix/store/zp3acgr7k0kfip6l04vz50hfyj5hnnw4-libpsl-0.21.5-dev/lib/pkgconfig
      - /nix/store/1lrkymch3y0adliv36ikdddfsvif277q-libssh2-1.11.0-dev/lib/pkgconfig
      - /nix/store/vsygj2vzwqr9x7rzq4v3prcv2blkggmx-zlib-1.3.1-dev/lib/pkgconfig
      - /nix/store/5pka8lh8h9myxkxpw23cm3bvlqawb6zd-zstd-1.5.6-dev/lib/pkgconfig
      - /nix/store/gc9v4izlrdx9z98s5rhql3xksb49p9p7-libgit2-1.8.1-dev/lib/pkgconfig

  HINT: you may need to install a package such as libgit2, libgit2-dev or libgit2-devel.


  --- stderr
  thread 'main' panicked at /build/nix-init-0.3.1-vendor.tar.gz/libgit2-sys/build.rs:39:13:
  The environment variable `LIBGIT2_NO_VENDOR` has been set but no compatible system libgit2 could be found.
  The build is now aborting. To disable, unset the variable or use `LIBGIT2_NO_VENDOR=0`.
```
libgit2.pc does exist at `/nix/store/gc9v4izlrdx9z98s5rhql3xksb49p9p7-libgit2-1.8.1-dev/lib/pkgconfig/libgit2.pc` however and looks correct at first glance.

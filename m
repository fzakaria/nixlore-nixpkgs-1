From: "aktaboot" <aktaboot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-typeracer: 2.1.3 -> 2.1.5
Date: Tue, 05 Nov 2024 23:04:06 +0000
Message-ID: <353503.c2458356041@nixpkgs.nixlore.dev>
In-Reply-To: <353503@nixpkgs.nixlore.dev>
References: <353503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353503#issuecomment-2458356041
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds for some reason when it is enabled, it can't find libgit2 anymore:
```
  The system library `libgit2` required by crate `libgit2-sys` was not found.
...
  The system library `libgit2` required by crate `libgit2-sys` was not found.
  The file `libgit2.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/xm6d1ig9ff7zkid1gvzsbig45m2pnlaz-openssl-3.3.2-dev/lib/pkgconfig
      - /nix/store/khmgspvzvab2593zsdv165wn55fnql96-sqlite-3.46.1-dev/lib/pkgconfig

  HINT: you may need to install a package such as libgit2, libgit2-dev or libgit2-devel.


  --- stderr
  thread 'main' panicked at /build/terminal-typeracer-2.1.5-vendor.tar.gz/libgit2-sys/build.rs:39:13:
  The environment variable `LIBGIT2_NO_VENDOR` has been set but no compatible system libgit2 could be found.
  The build is now aborting. To disable, unset the variable or use `LIBGIT2_NO_VENDOR=0`.


```

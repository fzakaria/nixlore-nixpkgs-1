From: "in-pursuit-of-ash" <in-pursuit-of-ash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pw-viz
Date: Sun, 03 Dec 2023 11:21:56 +0000
Message-ID: <268450.c1837449129@nixpkgs.nixlore.dev>
In-Reply-To: <268450@nixpkgs.nixlore.dev>
References: <268450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268450#issuecomment-1837449129
X-GitHub-Login: in-pursuit-of-ash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that zenith fails to build on current unstable with a similar error message.

build log
```console
error: failed to run custom build command for `linux-taskstats v0.2.0`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/linux-taskstats-5354d18bd6482380/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-changed=wrapper.h
  cargo:rerun-if-changed=/nix/store/mrgib0s2ayr81xv1q84xsjg8ijybalq3-glibc-2.38-27-dev/include/linux/genetlink.h
  cargo:rerun-if-changed=/nix/store/mrgib0s2ayr81xv1q84xsjg8ijybalq3-glibc-2.38-27-dev/include/linux/types.h
  cargo:rerun-if-changed=/nix/store/mrgib0s2ayr81xv1q84xsjg8ijybalq3-glibc-2.38-27-dev/include/asm/types.h
  cargo:rerun-if-changed=/nix/store/mrgib0s2ayr81xv1q84xsjg8ijybalq3-glibc-2.38-27-dev/include/asm-generic/types.h
  cargo:rerun-if-changed=/nix/store/mrgib0s2ayr81xv1q84xsjg8ijybalq3-glibc-2.38-27-dev/include/asm-generic/int-ll64.h
  cargo:rerun-if-changed=/nix/store/mrgib0s2ayr81xv1q84xsjg8ijybalq3-glibc-2.38-27-dev/include/asm/bitsperlong.h
  cargo:rerun-if-changed=/nix/store/mrgib0s2ayr81xv1q84xsjg8ijybalq3-glibc-2.38-27-dev/include/asm-generic/bitsperlong.h
  cargo:rerun-if-changed=/nix/store/mrgib0s2ayr81xv1q84xsjg8ijybalq3-glibc-2.38-27-dev/include/linux/posix_types.h
  cargo:rerun-if-changed=/nix/store/mrgib0s2ayr81xv1q84xsjg8ijybalq3-glibc-2.38-27-dev/include/linux/stddef.h
  cargo:rerun-if-changed=/nix/store/mrgib0s2ayr81xv1q84xsjg8ijybalq3-glibc-2.38-27-dev/include/asm/posix_types.h
  cargo:rerun-if-changed=/nix/store/mrgib0s2ayr81xv1q84xsjg8ijybalq3-glibc-2.38-27-dev/include/asm/posix_types_64.h
  cargo:rerun-if-changed=/nix/store/mrgib0s2ayr81xv1q84xsjg8ijybalq3-glibc-2.38-27-dev/include/asm-generic/posix_types.h
  cargo:rerun-if-changed=/nix/store/mrgib0s2ayr81xv1q84xsjg8ijybalq3-glibc-2.38-27-dev/include/asm/bitsperlong.h
  cargo:rerun-if-changed=/nix/store/mrgib0s2ayr81xv1q84xsjg8ijybalq3-glibc-2.38-27-dev/include/linux/netlink.h
  cargo:rerun-if-changed=/nix/store/mrgib0s2ayr81xv1q84xsjg8ijybalq3-glibc-2.38-27-dev/include/linux/const.h
  cargo:rerun-if-changed=/nix/store/mrgib0s2ayr81xv1q84xsjg8ijybalq3-glibc-2.38-27-dev/include/linux/socket.h
  cargo:rerun-if-changed=/nix/store/mrgib0s2ayr81xv1q84xsjg8ijybalq3-glibc-2.38-27-dev/include/linux/types.h
  cargo:rerun-if-changed=/nix/store/mrgib0s2ayr81xv1q84xsjg8ijybalq3-glibc-2.38-27-dev/include/linux/taskstats.h
  cargo:rerun-if-changed=/nix/store/mrgib0s2ayr81xv1q84xsjg8ijybalq3-glibc-2.38-27-dev/include/linux/types.h

  --- stderr
  thread 'main' panicked at /build/cargo-vendor-dir/proc-macro2-1.0.47/src/fallback.rs:756:9:
  "__kernel_sockaddr_storage_union_(anonymous_at_/nix/store/mrgib0s2ayr81xv1q84xsjg8ijybalq3-glibc-2_38-27-dev/include/linux/socket_h_17_2)" is not a valid Ident
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

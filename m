From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Zenith
Date: Mon, 04 Dec 2023 17:15:10 +0000
Message-ID: <272090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272090
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix shell nixpkgs/nixos-unstable#zenith`

### Build log

```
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

### Additional context

Update from 23.05 (works fine) to 23.11.
Seams to be something  linked to glibc

### Notify maintainers

@bbigras @wegank 
No official maintainer defined on file, pinged you guys as you seamed pretty active on the commit log.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.62, NixOS, 23.05 (Stoat), 23.05.20231114.d4b5a67`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

When building a new NixOS system (23.11) using my "old" 23.05 system

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272090

From: "bltavares" <bltavares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emulated cross-architecture build leaves a broken rust-std derivation on NixOS
Date: Wed, 20 Mar 2024 02:35:43 +0000
Message-ID: <297340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297340
X-GitHub-Login: bltavares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Hello everyone,

I’ve been trying to configure a Rust project using Nix to produce binaries for Darwin (`arm64`, `x86_64`) and Linux (`arm64`, `x86_64`) systems, so people can easily download them from GitHub releases. I’m trying to use Nix as the build process this time, to have a reproducible build locally as well as on GitHub Actions.

Instead of going through the cross-compilation route, with logic to use either `${system}.packages` or `${system}.pkgsCross.${targetSystem}`, I’m attempting to use an emulated cross-platform toolchain with qemu-user over binfmt_misc on the Kernel.

So far, I've been able to use the following Nix expression to build a barebone Rust file using Nix in all platforms, as long as the `qemu-user-static` emulation happens on a Non-NixOS Host.

System | Architecture | Target | Emulated by | Works?
-- | -- | -- | -- | -- |
Darwin | aarch64 (m1) | x86_64 | Rosetta | Yes ✅
Linux (NixOS) | amd64 (proxmox/lxc) | aarch64 | Debian host w/ qemu-user-static | Yes ✅
Linux (NixOS) | amd64 (proxmox/vm) | aarch64 | NixOS host w/ qemu | No ❌
Linux (NixOS) | aarch64 (docker) | x86_64  | Alpine host w/ qemu | Yes ✅
Linux (Ubuntu) | aarch64 (docker) | x86_64 | Alpine host w/ qemu | Yes ✅
Linux (Ubuntu) | x86_64 (docker) | aarch64 | Alpine host w/ qemu | Yes ✅

As long as the cross-platform emulation happens on a non-NixOS layer, such as the LXD host, the Docker host or on a Non-NixOS VM, the generated `rust-std` compilation is valid.

**Build logs**
```
error: aborting due to previous error

error: builder for '/nix/store/7kz25f4zqfyrfixcc3fj804kbd9s6ap0-out.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: buildPhase
       > error: linking with `cc` failed: exit status: 1
       >   |
       >   = note: LC_ALL="C" PATH="/nix/store/y3bpndhxdb1gfagnd2316x0833737n78-rustc-1.75.0/lib/rustlib/aarch64-unknown-linux-gnu/bin:/nix/store/adms7m11kx2skc7bhi0z48mjlyqk74sp-rustc-wrapper-1.75.0/bin:/nix/store/abrrb6s259fsi5szq5w92ni70x7sp9ih-patchelf-0.15.0/bin:/nix/store/z062sjm2ppd5jdcisdgaxvl8l08dq774-gcc-wrapper-13.2.0/bin:/nix/store/yk0nw4wb0y7hy187p6s5i1cayzj1nbya-gcc-13.2.0/bin:/nix/store/pabzgfm37yk00mpnkh4akmr0nzg97kqq-glibc-2.38-44-bin/bin:/nix/store/hbh2gmp1idyjzw2wdh50idi8q01xm6yb-coreutils-9.4/bin:/nix/store/v5252q77fafyra57c8rzq2svlhawd14f-binutils-wrapper-2.40/bin:/nix/store/d5zbc1vk664z7azivyv38fsg6ia5w35w-binutils-2.40/bin:/nix/store/hbh2gmp1idyjzw2wdh50idi8q01xm6yb-coreutils-9.4/bin:/nix/store/9pfnndp3l9aj4a905r4k1m6iwcbl6vpj-findutils-4.9.0/bin:/nix/store/mrycscd5wfpp11g9bjvlllf6bia9m4kq-diffutils-3.10/bin:/nix/store/f3dmzlahl1avdbcbanfyyq8l8aycrzbn-gnused-4.9/bin:/nix/store/5fn8gw10q5nq3wqz84q29j9zd9wxba6k-gnugrep-3.11/bin:/nix/store/lq5z0piqczqamgy5h9s6lixj7plvls2c-gawk-5.2.2/bin:/nix/store/d6p4xfwg72kvwr9xx0ai3wn5g4znz11p-gnutar-1.35/bin:/nix/store/k0g5khwhv60vzwh7n8w47mm6kachb2yj-gzip-1.13/bin:/nix/store/y0817cpgflxrl42jjgdbz8bpxlarncmc-bzip2-1.0.8-bin/bin:/nix/store/dq0vnn5gnllnibc52x2l8vfshz1k4zvr-gnumake-4.4.1/bin:/nix/store/2icvzb9pj2ryvsy1m9jf4kj2mbkgbczj-bash-5.2p26/bin:/nix/store/sf5mmdwxiv8navi5a5brj969sdrkhx7i-patch-2.7.6/bin:/nix/store/cxyn9ww64idkxgv02685c6qwvyisvzan-xz-5.4.6-bin/bin:/nix/store/j96xh64m4x03fi9b633d6n87qq4v7g1d-file-5.45/bin" VSLANG="1033" "cc" "/build/rustcsAWxVf/symbols.o" "main.main.6d5145388994a7b7-cgu.0.rcgu.o" "main.4k7vvgzx11b68cao.rcgu.o" "-Wl,--as-needed" "-L" "/nix/store/y3bpndhxdb1gfagnd2316x0833737n78-rustc-1.75.0/lib/rustlib/aarch64-unknown-linux-gnu/lib" "-Wl,-Bstatic" "/nix/store/y3bpndhxdb1gfagnd2316x0833737n78-rustc-1.75.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libstd-436329434b63751b.rlib" "/nix/store/y3bpndhxdb1gfagnd2316x0833737n78-rustc-1.75.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libpanic_unwind-645486d646ae78ee.rlib" "/nix/store/y3bpndhxdb1gfagnd2316x0833737n78-rustc-1.75.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libobject-05eb0ca8862e71d6.rlib" "/nix/store/y3bpndhxdb1gfagnd2316x0833737n78-rustc-1.75.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libmemchr-e29b4003c65f7892.rlib" "/nix/store/y3bpndhxdb1gfagnd2316x0833737n78-rustc-1.75.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libaddr2line-75516828d20fd799.rlib" "/nix/store/y3bpndhxdb1gfagnd2316x0833737n78-rustc-1.75.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libgimli-48e15cafb03bf5af.rlib" "/nix/store/y3bpndhxdb1gfagnd2316x0833737n78-rustc-1.75.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/librustc_demangle-6e6e48662894ac3c.rlib" "/nix/store/y3bpndhxdb1gfagnd2316x0833737n78-rustc-1.75.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libstd_detect-27e76fbf8405ed1a.rlib" "/nix/store/y3bpndhxdb1gfagnd2316x0833737n78-rustc-1.75.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libhashbrown-fc59afcb036257bc.rlib" "/nix/store/y3bpndhxdb1gfagnd2316x0833737n78-rustc-1.75.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/librustc_std_workspace_alloc-0ce5a40297c0b123.rlib" "/nix/store/y3bpndhxdb1gfagnd2316x0833737n78-rustc-1.75.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libminiz_oxide-44673f3a7f799a8a.rlib" "/nix/store/y3bpndhxdb1gfagnd2316x0833737n78-rustc-1.75.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libadler-cf9241d85da8aafa.rlib" "/nix/store/y3bpndhxdb1gfagnd2316x0833737n78-rustc-1.75.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libunwind-729ec6f67ecd9d0c.rlib" "/nix/store/y3bpndhxdb1gfagnd2316x0833737n78-rustc-1.75.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libcfg_if-14289be8725ff0e3.rlib" "/nix/store/y3bpndhxdb1gfagnd2316x0833737n78-rustc-1.75.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/liblibc-1ba610f6ee9c1082.rlib" "/nix/store/y3bpndhxdb1gfagnd2316x0833737n78-rustc-1.75.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/liballoc-7510187c76712943.rlib" "/nix/store/y3bpndhxdb1gfagnd2316x0833737n78-rustc-1.75.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/librustc_std_workspace_core-197ec3f9e11b1939.rlib" "/nix/store/y3bpndhxdb1gfagnd2316x0833737n78-rustc-1.75.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libcore-3134799bb6fa5396.rlib" "/nix/store/y3bpndhxdb1gfagnd2316x0833737n78-rustc-1.75.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libcompiler_builtins-04c9643a755e1271.rlib" "-Wl,-Bdynamic" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "/nix/store/y3bpndhxdb1gfagnd2316x0833737n78-rustc-1.75.0/lib/rustlib/aarch64-unknown-linux-gnu/lib" "-o" "main" "-Wl,--gc-sections" "-pie" "-Wl,-z,relro,-z,now" "-nodefaultlibs"
       >   = note: /build/rustcsAWxVf/symbols.o: file not recognized: file format not recognized
       >           collect2: error: ld returned 1 exit status
       >
       >
       > error: aborting due to previous error
       >
       For full logs, run 'nix log /nix/store/7kz25f4zqfyrfixcc3fj804kbd9s6ap0-out.drv'.```
```
</details>

### Steps To Reproduce

#### nix-build

To reproduce the behaviour, you can use the following expression:


1. Ensure your NixOS has cross-platform emulation enabled
```nix
# configuration.nix
{
  # In the case of a x86_64 NixOS host, enable aarch64 emulation
  boot.binfmt.emulatedSystems = ["aarch64-linux"];
}
```

2. Ensure emulation is working as expected calling a cross-platform Nix package

```bash
$ nix-shell -p hello --argstr system aarch64-linux --command hello
Hello, world!
```

3. Build the following expression with the emulated system
```bash
nix-build default.nix --argstr system aarch64-linux
```

```nix
# default.nix
{system ? builtins.currentSystem}: let
  pkgs = import <nixpkgs> {
    inherit system;
  };
in
  pkgs.stdenv.mkDerivation {
    name = "out";

    unpackPhase = "true";

    nativeBuildInputs = [
      pkgs.rustc
    ];

    buildPhase = ''
      echo 'fn main() { }' > main.rs
      rustc main.rs
    '';

    installPhase = ''
      cp main $out
    '';
  }
```

#### nix-shell

It's also possible to use a `nix-shell` command to enter a troubleshooting environment, and inspect the resulting `symbols.o`. I'm not familiar enough with investigating why the `.o` is considered malformed (yet) tho.

1. Ensure your NixOS has cross-platform emulation enabled
```nix
# configuration.nix
{
  # In the case of a x86_64 NixOS host, enable aarch64 emulation
  boot.binfmt.emulatedSystems = ["aarch64-linux"];
}
```

2. Ensure emulation is working as expected calling a cross-platform Nix package

```bash
$ nix-shell -p hello --argstr system aarch64-linux --command hello
Hello, world!
```

3. Create a `nix-shell` with rustc and attempt to compile, while keeping the temporary files

```sh
$ nix-shell --argstr system aarch64-linux -p rustc -p stdenv -p file
```
```sh
(nix-shell) $ echo 'fn main() { }' > main.rs

(nix-shell) $ rustc main.rs -C save-temps
[error with symbols.o temp path]

(nix-shell) $ file /run/user/1000/rustcOX7qBA/symbols.o
/run/user/1000/rustcOX7qBA/symbols.o: ELF 64-bit LSB relocatable, ARM aarch64, version 1 (SYSV), not stripped

(nix-shell) $ nm /run/user/1000/rustcOX7qBA/symbols.o
nm: /run/user/1000/rustcOX7qBA/symbols.o: file format not recognized

(nix-shell) $ objdump -t /run/user/1000/rustcOX7qBA/symbols.o
objdump: /run/user/1000/rustcOX7qBA/symbols.o: file format not recognized

(nix-shell) $ ld /run/user/1000/rustcOX7qBA/symbols.o
/run/user/1000/rustcOX7qBA/symbols.o: file not recognized: file format not recognized
```

### Expected behavior
The compilation of the barebone Rust program should produce a cross-platform binary on `result` as using Nix on Non-NixOS platforms.

### Additional context

I've created [a repository with additional tests](https://github.com/bltavares/crane-emulated-build/tree/main), including a flake-based build and a Github Actions task to showcase the expression works when running Nix on Ubuntu.

This is the minimal reproducible scenario I've been able to extract with just `nixpkgs` packages and non-experimental commands.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.79, NixOS, 24.05 (Uakari), 24.05.20240224.9a9dae8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297340

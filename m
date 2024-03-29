From: "bltavares" <bltavares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emulated cross-architecture build leaves a broken rust-std derivation on NixOS
Date: Fri, 29 Mar 2024 20:26:39 +0000
Message-ID: <297340.c2027704524@nixpkgs.nixlore.dev>
In-Reply-To: <297340@nixpkgs.nixlore.dev>
References: <297340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297340#issuecomment-2027704524
X-GitHub-Login: bltavares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even after a huge detour attempting to enable `qemu-user-static`, the results are still the same when running the emulated compilation tools under NixOS.

After applying the following patches:
- https://github.com/NixOS/nixpkgs/pull/299623
- https://github.com/NixOS/nixpkgs/pull/300070

And adjusting the `/etc/nixos/configuration.nix`:
```nix
boot = {
    binfmt = {
        emulatedSystems = ["aarch64-linux"];
        preferStaticEmulators = true;
        registrations = {
            aarch64-linux = {
                matchCredentials = true;
                mask = lib.mkForce ''\xff\xff\xff\xff\xff\xff\xff\x00\xff\xff\xff\xff\xff\xff\xff\xff\xfe\xff\xff\xff'';
            };
        };
    };
};
```
I'm able to have a qemu-user-static running under `binfmt_misc` with the same flags as the Ubuntu host.
```
$ cat /proc/sys/fs/binfmt_misc/aarch64-linux

enabled
interpreter /run/binfmt/aarch64-linux
flags: POCF
offset 0
magic 7f454c460201010000000000000000000200b700
mask ffffffffffffff00fffffffffffffffffeffffff
```
```
$ file /run/binfmt/aarch64-linux

/run/binfmt/aarch64-linux: symbolic link to /nix/store/gapqjg8p33gmgj4hvdb300hpiggslyjr-qemu-static-x86_64-unknown-linux-musl-8.2.2/bin/qemu-aarch64
```
```
$ file  /nix/store/gapqjg8p33gmgj4hvdb300hpiggslyjr-qemu-static-x86_64-unknown-linux-musl-8.2.2/bin/qemu-aarch64

/nix/store/gapqjg8p33gmgj4hvdb300hpiggslyjr-qemu-static-x86_64-unknown-linux-musl-8.2.2/bin/qemu-aarch64: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), statically linked, BuildID[sha1]=0f92fecf54c877035eee6b8c29ce285b7ed03336, not stripped
```
 `$ nix-build default.nix --argstr system aarch64-linux`
```
$ nix-build default.nix --argstr system aarch64-linux

this derivation will be built:
  /nix/store/9nhm44h3jfj495gxzfh02514lna48k1q-out.drv
building '/nix/store/9nhm44h3jfj495gxzfh02514lna48k1q-out.drv'...
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
error: linking with `cc` failed: exit status: 1
  |
  = note: LC_ALL="C" PATH="/nix/store/1v1i7qfvq383bn390m39hynmba9bidsg-rustc-1.76.0/lib/rustlib/aarch64-unknown-linux-gnu/bin:/nix/store/a2pa8i6ns45r8mkan3nmj9j7k5v0smn4-rustc-wrapper-1.76.0/bin:/nix/store/z7abiwmqsg4m7d877sq1dinbxxsgg5jr-patchelf-0.15.0/bin:/nix/store/44di4gvw6lydf0hm9105palmlsdyvq5w-gcc-wrapper-13.2.0/bin:/nix/store/yw0pwdr8qm66l1b7s62zgczz37fg95ri-gcc-13.2.0/bin:/nix/store/a7zychff4w2w5ifjmli75h66adypvgh4-glibc-2.38-44-bin/bin:/nix/store/77fyfwmz29cz9j5x6yw2wrlm4rvasldv-coreutils-9.4/bin:/nix/store/bfvghacf729z1xnbkbznavv1312nshdz-binutils-wrapper-2.41/bin:/nix/store/f5xp690hwgqrvglkv61d4xcfqiijzmiq-binutils-2.41/bin:/nix/store/77fyfwmz29cz9j5x6yw2wrlm4rvasldv-coreutils-9.4/bin:/nix/store/ry6g1kym7g3i8813msq7b0gzqbdj1rfk-findutils-4.9.0/bin:/nix/store/5jpf44fy67dxhiwczcjc9w47hi96bm3q-diffutils-3.10/bin:/nix/store/jcpl9xd17v9c8aqkdwakhw3mymmagshp-gnused-4.9/bin:/nix/store/9fg6lk707pjy1k4hc3sx53lifhg1h09g-gnugrep-3.11/bin:/nix/store/w4b5hcaxh9jyr12bkms2i9kbksf7fax4-gawk-5.2.2/bin:/nix/store/f1w49nm88pnx65s4zw1azkxklndnw3sp-gnutar-1.35/bin:/nix/store/f79a7k1p7dc2cnkz0q5h6lqg48h1hbkc-gzip-1.13/bin:/nix/store/8h2cb2v7215i8awk2i1k702xcvr2d1zk-bzip2-1.0.8-bin/bin:/nix/store/qzi7n8bb148ccnkdkniq8m7y3jp37wvq-gnumake-4.4.1/bin:/nix/store/xz6h70zgmd6wf2931rdg5v4khnsxfg40-bash-5.2p26/bin:/nix/store/r7m8m864kbs5xsiw566fg2l64ya3v1zw-patch-2.7.6/bin:/nix/store/cfkpcy56gnr492mgnwrf3zpcqa9w1c1f-xz-5.6.0-bin/bin:/nix/store/1639yfqw64vivi4163ljawq8w8raypvj-file-5.45/bin" VSLANG="1033" "cc" "/build/rustcPgHRub/symbols.o" "main.main.506eb1eb2a190bce-cgu.0.rcgu.o" "main.3jowjigll6mjp1ta.rcgu.o" "-Wl,--as-needed" "-L" "/nix/store/1v1i7qfvq383bn390m39hynmba9bidsg-rustc-1.76.0/lib/rustlib/aarch64-unknown-linux-gnu/lib" "-Wl,-Bstatic" "/nix/store/1v1i7qfvq383bn390m39hynmba9bidsg-rustc-1.76.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libstd-68bd66fef6200e23.rlib" "/nix/store/1v1i7qfvq383bn390m39hynmba9bidsg-rustc-1.76.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libpanic_unwind-3c0633234349f35e.rlib" "/nix/store/1v1i7qfvq383bn390m39hynmba9bidsg-rustc-1.76.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libobject-ab93b99bdf00897c.rlib" "/nix/store/1v1i7qfvq383bn390m39hynmba9bidsg-rustc-1.76.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libmemchr-bd665da824976390.rlib" "/nix/store/1v1i7qfvq383bn390m39hynmba9bidsg-rustc-1.76.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libaddr2line-c36e128c53bf9cf5.rlib" "/nix/store/1v1i7qfvq383bn390m39hynmba9bidsg-rustc-1.76.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libgimli-b48ba914e2acbe38.rlib" "/nix/store/1v1i7qfvq383bn390m39hynmba9bidsg-rustc-1.76.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/librustc_demangle-43d08aea8e0de63a.rlib" "/nix/store/1v1i7qfvq383bn390m39hynmba9bidsg-rustc-1.76.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libstd_detect-378c0978269e65f0.rlib" "/nix/store/1v1i7qfvq383bn390m39hynmba9bidsg-rustc-1.76.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libhashbrown-2d5984e95ee70fe2.rlib" "/nix/store/1v1i7qfvq383bn390m39hynmba9bidsg-rustc-1.76.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/librustc_std_workspace_alloc-250ce9078ed6dd1d.rlib" "/nix/store/1v1i7qfvq383bn390m39hynmba9bidsg-rustc-1.76.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libminiz_oxide-f4fe08e31742e4fb.rlib" "/nix/store/1v1i7qfvq383bn390m39hynmba9bidsg-rustc-1.76.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libadler-2990c766846b3bd0.rlib" "/nix/store/1v1i7qfvq383bn390m39hynmba9bidsg-rustc-1.76.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libunwind-6ac3e54e8224c232.rlib" "/nix/store/1v1i7qfvq383bn390m39hynmba9bidsg-rustc-1.76.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libcfg_if-bb3eb3ac424e49f6.rlib" "/nix/store/1v1i7qfvq383bn390m39hynmba9bidsg-rustc-1.76.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/liblibc-bb6e2c2ca063bec3.rlib" "/nix/store/1v1i7qfvq383bn390m39hynmba9bidsg-rustc-1.76.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/liballoc-e0cf20cf65baa6b9.rlib" "/nix/store/1v1i7qfvq383bn390m39hynmba9bidsg-rustc-1.76.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/librustc_std_workspace_core-cf8a742adda6ebfa.rlib" "/nix/store/1v1i7qfvq383bn390m39hynmba9bidsg-rustc-1.76.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libcore-d20d8104c5a385aa.rlib" "/nix/store/1v1i7qfvq383bn390m39hynmba9bidsg-rustc-1.76.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libcompiler_builtins-e1803514747703e1.rlib" "-Wl,-Bdynamic" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "/nix/store/1v1i7qfvq383bn390m39hynmba9bidsg-rustc-1.76.0/lib/rustlib/aarch64-unknown-linux-gnu/lib" "-o" "main" "-Wl,--gc-sections" "-pie" "-Wl,-z,relro,-z,now" "-nodefaultlibs"
  = note: /build/rustcPgHRub/symbols.o: file not recognized: file format not recognized
          collect2: error: ld returned 1 exit status
```
With this change, I think it's clear this is unrelated to `LDFLAGS` overrides by `qemu` itself, but something different on how Nix changes environment variables when running on Ubuntu vs using Nix on NixOS.

I'm out of ideas after so many levels of ~yak shaving~ abstractions.

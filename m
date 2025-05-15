From: "TudbuT" <TudbuT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: deadd-notification-center
Date: Thu, 15 May 2025 05:25:07 +0000
Message-ID: <407249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407249
X-GitHub-Login: TudbuT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Use a pretty fresh install of nix
2. Use nixos-unstable or nixpkgs-unstable channel
3. Build deadd-notification-daemon: `nix-shell -p deadd-notification-center`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
tudbut@TudbuT-NixPRL1 ~> nix-shell -p deadd-notification-center
error:
       … while evaluating 'strict' to select 'drvPath' on it
         at /builtin/derivation.nix:1:552:
       … while calling the 'derivationStrict' builtin
         at /builtin/derivation.nix:1:208:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘ConfigFile-1.1.4’ in /nix/store/3g6wk26mlpsxqmin7fng91nnlkq6nsy1-nixos/nixos/pkgs/development/haskell-modules/hackage-packages.nix:7982 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.


---

tudbut@TudbuT-NixPRL1 ~> NIXPKGS_ALLOW_BROKEN=1 nix-shell -p deadd-notification-center
these 2 derivations will be built:
  /nix/store/k0vagrxkms2iw3gnb1srm8n5bskcd3qi-ConfigFile-1.1.4.drv
  /nix/store/91qzk1vbvijjikkh4p2wbhmwpyv0nzlm-deadd-notification-center-2.1.1.drv
these 43 paths will be fetched (108.68 MiB download, 1795.91 MiB unpacked):
  /nix/store/bpafbgsn02pywi9sh34ll0gfq0yp6mf5-adjunctions-4.4.3
  /nix/store/smr4s30wscs24fk6vxb10057051xs6av-aeson-2.2.3.0
  /nix/store/34av5jgmdv7ypfd72an0irk104vsybf5-bitvec-1.1.5.0
  /nix/store/0dfy0nb4k6q8pz9s7l60gf7835h7j66f-conduit-1.3.6.1
  /nix/store/70c4djxrp1g05awyv3xlnl2i10d61vds-conduit-extra-1.3.7
  /nix/store/wkm991famlza44kak1ik4i6rq7l2v5nl-dbus-1.3.11
  /nix/store/nffki8g1nq9bp35kaiwiyp4s7y7v8b3y-free-5.2
  /nix/store/s4pfsw8wx8860df7sbwrq8jqmvrs5274-gi-atk-2.0.28
  /nix/store/sqx11vjwn23jlqnsi1x0n759h25xravc-gi-cairo-1.0.30
  /nix/store/vbm3b1p1xji8hfvylwv8iczvc6b13sw2-gi-freetype2-2.0.5
  /nix/store/4xfa9fyd5zk4bx23vld5chs70vq1mggm-gi-gdk-3.0.29
  /nix/store/kpy4blzx5n6qilqqnd199714rnyzfkgk-gi-gdkpixbuf-2.0.32
  /nix/store/rbn27sq1z8qaq36fk0sh5frdwa0a5aaw-gi-gio-2.0.36
  /nix/store/w6gir677v8hzx9skbzfcq3xd3lsh8za6-gi-glib-2.0.30
  /nix/store/8y1g43dsq7cl3i7xnw9vl92p1nvp0b1g-gi-gmodule-2.0.6
  /nix/store/92364yg03szp9y4hjcj89980rh2dp2wb-gi-gobject-2.0.31
  /nix/store/g1zxhhmkxkd6gfnsrxhn751nq7vzrrbn-gi-gtk-3.0.43
  /nix/store/gaa3nwi6q51d4aqqrnm2r236da16yqv6-gi-harfbuzz-0.0.10
  /nix/store/y02169gm1zs6g4fisw531simc8bdwh6h-gi-pango-1.0.30
  /nix/store/wqpr0a4fv728iwma0lgq2sck0h3wqznz-haskell-gettext-0.1.2.0
  /nix/store/iz0jqlf42vywzsm64k7691z43mc952v9-haskell-gi-0.26.14
  /nix/store/nw3af754j87xqf95q9ildwms2c129fng-haskell-src-meta-0.8.15
  /nix/store/8br48ydbwv8sbkgrlhda2v5j1nrzjz41-here-1.2.14
  /nix/store/qm0avnbliknvp2dsi6c4h50ix74zbydx-indexed-traversable-instances-0.1.2
  /nix/store/6q5la4afznrkcv2qm5wyk4hkv1zdm47z-invariant-0.6.4
  /nix/store/aw3hqlyq86q2wp2s82h864hrixsybzrm-kan-extensions-5.2.6
  /nix/store/yqgqs0q8lnvrp3fhibwyg1yzx2fi2zv8-lens-5.3.4
  /nix/store/zvc4l4fxwxdvkkyhmndizqms4pxjw0zb-libyaml-0.1.4
  /nix/store/02b43wnb0kqg1s12zr56gppp2d90wf52-mono-traversable-1.0.21.0
  /nix/store/h57d22l8ml356ly0wsfvrygjpyjzcvah-profunctors-5.6.2
  /nix/store/fy8mbdzmmhzsi5wvyv8ybbnjhxlfha6s-semialign-1.3.1
  /nix/store/yxn8kmf5iy54qhagxgy5kzw5m58397nm-semigroupoids-6.0.1
  /nix/store/3pnaxnb416rx3glrj9bvls185h2l01d9-tasty-1.5.3
  /nix/store/dxncyj813p2vppdz66rs0xsfswcbidnr-th-expand-syns-0.4.12.0
  /nix/store/59n80lhnrbsd6lyn042fzapgmxd0ad74-th-lift-0.8.6
  /nix/store/zk4wgdaza5jy557ryvgaklzgfmvndl9s-th-orphans-0.13.16
  /nix/store/fpf2jndq753dhg6clm1jibk4339j5ssh-th-reify-many-0.1.10
  /nix/store/75ihklb2bhshhvbwagr021wdav18wznj-uniplate-1.6.13
  /nix/store/6xdsi7lqs5mv5k90apbhbzgbz580mdbn-vector-0.13.2.0
  /nix/store/73fyzk1fgwj83ra0558hgv863syla916-vector-algorithms-0.9.1.0
  /nix/store/4l72gpc1dl0zcgr3cvzf4yn8kglb8vpx-witherable-0.5
  /nix/store/i984b5k28j3l4d9srhl82di1k053pd8h-xml-conduit-1.9.1.4
  /nix/store/rp9bs9wlh9ga0fdrqazlkfqipr0w8r69-yaml-0.11.11.2
copying path '/nix/store/yxn8kmf5iy54qhagxgy5kzw5m58397nm-semigroupoids-6.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/h57d22l8ml356ly0wsfvrygjpyjzcvah-profunctors-5.6.2' from 'https://cache.nixos.org'...
copying path '/nix/store/dxncyj813p2vppdz66rs0xsfswcbidnr-th-expand-syns-0.4.12.0' from 'https://cache.nixos.org'...
copying path '/nix/store/59n80lhnrbsd6lyn042fzapgmxd0ad74-th-lift-0.8.6' from 'https://cache.nixos.org'...
copying path '/nix/store/75ihklb2bhshhvbwagr021wdav18wznj-uniplate-1.6.13' from 'https://cache.nixos.org'...
copying path '/nix/store/3pnaxnb416rx3glrj9bvls185h2l01d9-tasty-1.5.3' from 'https://cache.nixos.org'...
building '/nix/store/k0vagrxkms2iw3gnb1srm8n5bskcd3qi-ConfigFile-1.1.4.drv'...
Running phase: setupCompilerEnvironmentPhase
Build with /nix/store/4q7byvib6x5nkk892ijq26i2b9dpp616-ghc-9.8.4.
copying path '/nix/store/fpf2jndq753dhg6clm1jibk4339j5ssh-th-reify-many-0.1.10' from 'https://cache.nixos.org'...
Running phase: unpackPhase
unpacking source archive /nix/store/373rkpf2x6xbxmqgjxdkp4q3vs60ajpz-ConfigFile-1.1.4.tar.gz
source root is ConfigFile-1.1.4
setting SOURCE_DATE_EPOCH to timestamp 1414631203 of file "ConfigFile-1.1.4/testsrc/Tests.hs"
Running phase: patchPhase
Replace Cabal file with edited version from mirror://hackage/ConfigFile-1.1.4/revision/1.cabal.
Running phase: compileBuildDriverPhase
setupCompileFlags: -package-db=/build/tmp.54isKMBmhg/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.54isKMBmhg/Main.o )
copying path '/nix/store/zk4wgdaza5jy557ryvgaklzgfmvndl9s-th-orphans-0.13.16' from 'https://cache.nixos.org'...
[2 of 2] Linking Setup
copying path '/nix/store/nw3af754j87xqf95q9ildwms2c129fng-haskell-src-meta-0.8.15' from 'https://cache.nixos.org'...
copying path '/nix/store/6xdsi7lqs5mv5k90apbhbzgbz580mdbn-vector-0.13.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/wqpr0a4fv728iwma0lgq2sck0h3wqznz-haskell-gettext-0.1.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/6q5la4afznrkcv2qm5wyk4hkv1zdm47z-invariant-0.6.4' from 'https://cache.nixos.org'...
copying path '/nix/store/nffki8g1nq9bp35kaiwiyp4s7y7v8b3y-free-5.2' from 'https://cache.nixos.org'...
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
configureFlags: --verbose --prefix=/nix/store/50kn3gv3rmzp6llna14gbrnvgpw9r32g-ConfigFile-1.1.4 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/3q4r4ak6727am90j5k3fbqj1d6vxnnvz-ConfigFile-1.1.4-doc/share/doc/ConfigFile-1.1.4 --with-gcc=gcc --package-db=/build/tmp.54isKMBmhg/package.conf.d --ghc-option=-j2 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/jfnx02k29ca8cyk32fqv3q6842h0v93j-ncurses-6.5/lib --extra-lib-dirs=/nix/store/paqdsvmj4fwhc2w6rr884c3kymxl69k0-libffi-3.4.8/lib --extra-lib-dirs=/nix/store/hx43gnc9mwk61dzq7vd90ql8nlkifjjv-elfutils-0.192/lib --extra-lib-dirs=/nix/store/lgll5hzf733bjhhmd0j49gz0vy1hv7aa-gmp-with-cxx-6.3.0/lib
Using Parsec parser
Configuring ConfigFile-1.1.4...
copying path '/nix/store/8br48ydbwv8sbkgrlhda2v5j1nrzjz41-here-1.2.14' from 'https://cache.nixos.org'...
CallStack (from HasCallStack):
  withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:368:14 in Cabal-3.10.3.0-914b:Distribution.Simple.Utils
Error: Setup: Encountered missing or private dependencies:
mtl <2.3

error: builder for '/nix/store/k0vagrxkms2iw3gnb1srm8n5bskcd3qi-ConfigFile-1.1.4.drv' failed with exit code 1;
       last 22 log lines:
       > Running phase: setupCompilerEnvironmentPhase
       > Build with /nix/store/4q7byvib6x5nkk892ijq26i2b9dpp616-ghc-9.8.4.
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/373rkpf2x6xbxmqgjxdkp4q3vs60ajpz-ConfigFile-1.1.4.tar.gz
       > source root is ConfigFile-1.1.4
       > setting SOURCE_DATE_EPOCH to timestamp 1414631203 of file "ConfigFile-1.1.4/testsrc/Tests.hs"
       > Running phase: patchPhase
       > Replace Cabal file with edited version from mirror://hackage/ConfigFile-1.1.4/revision/1.cabal.
       > Running phase: compileBuildDriverPhase
       > setupCompileFlags: -package-db=/build/tmp.54isKMBmhg/setup-package.conf.d -threaded
       > [1 of 2] Compiling Main             ( Setup.hs, /build/tmp.54isKMBmhg/Main.o )
       > [2 of 2] Linking Setup
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > configureFlags: --verbose --prefix=/nix/store/50kn3gv3rmzp6llna14gbrnvgpw9r32g-ConfigFile-1.1.4 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/3q4r4ak6727am90j5k3fbqj1d6vxnnvz-ConfigFile-1.1.4-doc/share/doc/ConfigFile-1.1.4 --with-gcc=gcc --package-db=/build/tmp.54isKMBmhg/package.conf.d --ghc-option=-j2 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/jfnx02k29ca8cyk32fqv3q6842h0v93j-ncurses-6.5/lib --extra-lib-dirs=/nix/store/paqdsvmj4fwhc2w6rr884c3kymxl69k0-libffi-3.4.8/lib --extra-lib-dirs=/nix/store/hx43gnc9mwk61dzq7vd90ql8nlkifjjv-elfutils-0.192/lib --extra-lib-dirs=/nix/store/lgll5hzf733bjhhmd0j49gz0vy1hv7aa-gmp-with-cxx-6.3.0/lib
       > Using Parsec parser
       > Configuring ConfigFile-1.1.4...
       > CallStack (from HasCallStack):
       >   withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:368:14 in Cabal-3.10.3.0-914b:Distribution.Simple.Utils
       > Error: Setup: Encountered missing or private dependencies:
       > mtl <2.3
       >
       For full logs, run 'nix log /nix/store/k0vagrxkms2iw3gnb1srm8n5bskcd3qi-ConfigFile-1.1.4.drv'.
error: 1 dependencies of derivation '/nix/store/91qzk1vbvijjikkh4p2wbhmwpyv0nzlm-deadd-notification-center-2.1.1.drv' failed to build
```
### Additional context

despite this, ive somehow been able to install it by messing with older channels, ive just had to disable the broken check ever since and now it has completely given up

### System metadata

tudbut@TudbuT-NixPRL1 ~ [1]> nix-shell -p nix-info --run "nix-info -m"
install: cannot remove '/tmp/env-vars': Operation not permitted
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.26, NixOS, 25.05 (Warbler), 25.05pre794180.ed30f8aba416`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux, x86_64-windows
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/tudbut/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/tudbut/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/tudbut/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/tudbut/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/jxs248g15qklggm9gfyddq822vkcrfg2-lix-2.91.1/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@Melkor333 @S-NA

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/407249

From: "klausweiss" <klausweiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: steam-fhsenv-rootfs
Date: Fri, 22 Nov 2024 07:56:19 +0000
Message-ID: <357426.c2493102544@nixpkgs.nixlore.dev>
In-Reply-To: <357426@nixpkgs.nixlore.dev>
References: <357426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357426#issuecomment-2493102544
X-GitHub-Login: klausweiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs b/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
> index f765a96d3e08..1bd1e032e688 100644
> --- a/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
> +++ b/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
> @@ -251,6 +251,8 @@ fn build_env(out: &Path, plan: HashMap<PathBuf, PathBuf>) -> anyhow::Result<()>
>      fs::create_dir_all(out)?;
> 
>      for (dest, src) in plan {
> +        eprintln!("Will symlink {src:?} to {dest:?}...");
> +
>          let full_dest = out.join(&dest);
>          let dest_dir = full_dest
>              .parent()
> ```
>
> Can you apply this patch to your nixpkgs, rebuild with it and then post the build log?

Thanks, this is most appreciated.

patched build log
```
> sudo nixos-rebuild -j 14 test --flake /etc/nixos#default --keep-failed
building the system configuration...
evaluation warning: The type `types.string` is deprecated. See https://github.com/NixOS/nixpkgs/pull/66346 for better alternative types
.
note: keeping build directory '/tmp/nix-build-steam-fhsenv-rootfs.drv-2/build'
error: builder for '/nix/store/if29vfliijzw62dgcnpb9yh6k2jprgdf-steam-fhsenv-rootfs.drv' failed with exit code 1;
       last 25 log lines:
       > Will symlink "/nix/store/ab13djpkv4pyii8lvz4106bimy62db59-gnum4-1.4.19/share/locale/bg/LC_MESSAGES/m4.mo" to "usr/share/locale
/bg/LC_MESSAGES/m4.mo"...
       > Will symlink "/nix/store/0kfk8id0zkrkbpn668n378mk2awxlnxc-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools
/_vendor/wheel/vendored/packaging/__pycache__/_structures.cpython-312.pyc" to "usr/lib64/python3.12/site-packages/setuptools/_vendor/wh
eel/vendored/packaging/__pycache__/_structures.cpython-312.pyc"...
       > Will symlink "/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/python3.12/importlib/_bootstrap_external.py" to "
usr/lib64/python3.12/importlib/_bootstrap_external.py"...
       > Will symlink "/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/python3.12/encodings/__pycache__/charmap.cpython-
312.pyc" to "usr/lib64/python3.12/encodings/__pycache__/charmap.cpython-312.pyc"...
       > Will symlink "/nix/store/8s7f5jgn8bbvj552hb5glsgwfx881kfy-ncurses-6.4.20221231/lib/terminfo/d/d220" to "usr/lib64/terminfo/d/d
220"...
       > Will symlink "/nix/store/8s7f5jgn8bbvj552hb5glsgwfx881kfy-ncurses-6.4.20221231/share/terminfo/x/xterm-8bit" to "usr/share/term
info/x/xterm-8bit"...
       > Will symlink "/nix/store/jq1ydifw3ip1vx94dl8w8bgvr07l6s3x-glib-2.82.1/share/systemtap/tapset/x86_64/libgio-2.0.so.0.8200.1.stp
" to "usr/share/systemtap/tapset/x86_64/libgio-2.0.so.0.8200.1.stp"...
       > Will symlink "/nix/store/vbw9c3pvwli5iidik8dddgz423wr1h18-gtk+3-3.24.43/share/locale/tt/LC_MESSAGES/gtk30-properties.mo" to "u
sr/share/locale/tt/LC_MESSAGES/gtk30-properties.mo"...
       > Will symlink "/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/python3.12/encodings/__pycache__/cp875.cpython-31
2.pyc" to "usr/lib64/python3.12/encodings/__pycache__/cp875.cpython-312.pyc"...
       > Will symlink "/nix/store/ivqjhj99firnjq7gp14qf35821viwi5m-systemd-256.7/share/doc/systemd/README" to "usr/share/doc/systemd/RE
ADME"...
       > Will symlink "/nix/store/wlc0l6f77ngmzza5x4ifdi23ay4605sd-iso-codes-4.17.0/share/locale/te/LC_MESSAGES/iso_3166-3.mo" to "usr/
share/locale/te/LC_MESSAGES/iso_3166-3.mo"...
       > Will symlink "/nix/store/8s7f5jgn8bbvj552hb5glsgwfx881kfy-ncurses-6.4.20221231/lib/terminfo/c/citoh-prop" to "usr/lib64/termin
fo/c/citoh-prop"...
       > Will symlink "/nix/store/0i5icd6l3pkjckipa5f94jv7dsj5md70-lm-sensors-3.6.0/sbin/sensors-detect" to "usr/sbin/sensors-detect"..
.
       > Will symlink "/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/python3.12/email/headerregistry.py" to "usr/lib64
/python3.12/email/headerregistry.py"...
       > Will symlink "/nix/store/0kfk8id0zkrkbpn668n378mk2awxlnxc-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools
/_vendor/importlib_metadata/compat/__pycache__/py311.cpython-312.pyc" to "usr/lib64/python3.12/site-packages/setuptools/_vendor/importl
ib_metadata/compat/__pycache__/py311.cpython-312.pyc"...
       > Will symlink "/nix/store/3vq9qasxlqpyq1k95nq3s13g2m6w59ay-perl-5.40.0/lib/perl5/5.40.0/x86_64-linux-thread-multi/CORE/locale_t
able.h" to "usr/lib64/perl5/5.40.0/x86_64-linux-thread-multi/CORE/locale_table.h"...
       > Will symlink "/nix/store/8s7f5jgn8bbvj552hb5glsgwfx881kfy-ncurses-6.4.20221231/lib/terminfo/a/att730r-24" to "usr/lib64/termin
fo/a/att730r-24"...
       > Will symlink "/nix/store/3vq9qasxlqpyq1k95nq3s13g2m6w59ay-perl-5.40.0/lib/perl5/5.40.0/unicore/lib/Nv/90000.pl" to "usr/lib64/
perl5/5.40.0/unicore/lib/Nv/90000.pl"...
       > Will symlink "/nix/store/pacbfvpzqz2mksby36awvbcn051zcji3-glibc-2.40-36/share/i18n/locales/nl_NL@euro" to "usr/share/i18n/loca
les/nl_NL@euro"...
       > Will symlink "/nix/store/3vq9qasxlqpyq1k95nq3s13g2m6w59ay-perl-5.40.0/lib/perl5/5.40.0/encoding/warnings.pm" to "usr/lib64/per
l5/5.40.0/encoding/warnings.pm"...
       > Will symlink "/nix/store/h29nisachmcszx68c60fw40snh4fr81c-steam-run-fhsenv-rootfs/sbin" to "usr/sbin"...
       > Error: When symlinking "/nix/store/h29nisachmcszx68c60fw40snh4fr81c-steam-run-fhsenv-rootfs/sbin" to "/nix/store/7ap2s8ai5k1vb
bw922h93d61yv3aqp6x-steam-fhsenv-rootfs/usr/sbin"
       >
       > Caused by:
       >     File exists (os error 17)
       For full logs, run 'nix log /nix/store/if29vfliijzw62dgcnpb9yh6k2jprgdf-steam-fhsenv-rootfs.drv'.
error: 1 dependencies of derivation '/nix/store/b89cs5w08w6lwn7a9qv3ddk4zpfry8iz-steam-bwrap.drv' failed to build
error: 1 dependencies of derivation '/nix/store/la3z16hz7c6wwyq5vbyvhg1vnaiba7qy-steam.drv' failed to build
note: keeping build directory '/tmp/nix-build-steam-run-fhsenv-rootfs.drv-2/build'
note: keeping build directory '/tmp/nix-build-nvidia-settings-560.35.03.drv-0/build'
error: 1 dependencies of derivation '/nix/store/863b8azlaw6k0ghmi6wb8cc44pvi896k-system-path.drv' failed to build
note: keeping build directory '/tmp/nix-build-linux-6.6.62-modules-shrunk.drv-0/build'
error: 1 dependencies of derivation '/nix/store/lvjd35j30iigwka18d0gq99r2zfj1wz3-nixos-system-nexus-25.05.20241119.23e89b7.drv' failed
to build
```
And here's the full log from `nix log /nix/store/if29vfliijzw62dgcnpb9yh6k2jprgdf-steam-fhsenv-rootfs.drv`:
https://gist.github.com/klausweiss/b64b7372262af6ce0cb9cf816ca8bc5f

From: "jhargraveiii" <jhargraveiii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bitwarden-cli and swagger-cli (nodejs: noBrokenSymlinks)
Date: Mon, 10 Feb 2025 23:16:55 +0000
Message-ID: <380227.c2649471519@nixpkgs.nixlore.dev>
In-Reply-To: <380227@nixpkgs.nixlore.dev>
References: <380227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380227#issuecomment-2649471519
X-GitHub-Login: jhargraveiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this same error for multiple unrelated packages:

```
error: builder for '/nix/store/sj213amd49rn60qsinwi3l474937hww9-canon-cups-ufr2-6.00.drv' failed with exit code 1;
       last 25 log lines:
       > make[2]: Leaving directory '/build/linux-UFRII-drv-v600-m17n/cnrdrvcups-lb-6.00/cpca/cnpklib'
       > make[2]: Entering directory '/build/linux-UFRII-drv-v600-m17n/cnrdrvcups-lb-6.00/cpca'
       > make[3]: Entering directory '/build/linux-UFRII-drv-v600-m17n/cnrdrvcups-lb-6.00/cpca'
       > make[3]: Nothing to be done for 'install-exec-am'.
       > make[3]: Nothing to be done for 'install-data-am'.
       > make[3]: Leaving directory '/build/linux-UFRII-drv-v600-m17n/cnrdrvcups-lb-6.00/cpca'
       > make[2]: Leaving directory '/build/linux-UFRII-drv-v600-m17n/cnrdrvcups-lb-6.00/cpca'
       > make[1]: Leaving directory '/build/linux-UFRII-drv-v600-m17n/cnrdrvcups-lb-6.00/cpca'
       > Installing modules pdftocpca ...
       > make[1]: Entering directory '/build/linux-UFRII-drv-v600-m17n/cnrdrvcups-lb-6.00/pdftocpca'
       > make[2]: Entering directory '/build/linux-UFRII-drv-v600-m17n/cnrdrvcups-lb-6.00/pdftocpca'
       > make[2]: Nothing to be done for 'install-exec-am'.
       >  /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/mkdir -p '/nix/store/nwxj5wdhp35b2niwl6xw4qapsngbkfnn-canon-cups-ufr2-6.00/lib/cups/filter'
       >   /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c pdftocpca '/nix/store/nwxj5wdhp35b2niwl6xw4qapsngbkfnn-canon-cups-ufr2-6.00/lib/cups/filter'
       > make[2]: Leaving directory '/build/linux-UFRII-drv-v600-m17n/cnrdrvcups-lb-6.00/pdftocpca'
       > make[1]: Leaving directory '/build/linux-UFRII-drv-v600-m17n/cnrdrvcups-lb-6.00/pdftocpca'
       > installPhase completed in 1 minutes 11 seconds
       > Running phase: dropIconThemeCache
       > Running phase: fixupPhase
       > checking for references to /build/ in /nix/store/nwxj5wdhp35b2niwl6xw4qapsngbkfnn-canon-cups-ufr2-6.00...
       > patching script interpreter paths in /nix/store/nwxj5wdhp35b2niwl6xw4qapsngbkfnn-canon-cups-ufr2-6.00
       > stripping (with command strip and flags -S -p) in  /nix/store/nwxj5wdhp35b2niwl6xw4qapsngbkfnn-canon-cups-ufr2-6.00/lib /nix/store/nwxj5wdhp35b2niwl6xw4qapsngbkfnn-canon-cups-ufr2-6.00/bin
       > ERROR: noBrokenSymlinks: the symlink /nix/store/nwxj5wdhp35b2niwl6xw4qapsngbkfnn-canon-cups-ufr2-6.00/lib/libuictlufr2r.so points to a missing target /nix/store/nwxj5wdhp35b2niwl6xw4qapsngbkfnn-canon-cups-ufr2-6.00/lib/libuictlufr2r.so.1.0.0
       > ERROR: noBrokenSymlinks: the symlink /nix/store/nwxj5wdhp35b2niwl6xw4qapsngbkfnn-canon-cups-ufr2-6.00/lib/libuictlufr2r.so.1 points to a missing target /nix/store/nwxj5wdhp35b2niwl6xw4qapsngbkfnn-canon-cups-ufr2-6.00/lib/libuictlufr2r.so.1.0.0
       > ERROR: noBrokenSymlinks: found 2 dangling symlinks and 0 reflexive symlinks
       For full logs, run 'nix log /nix/store/sj213amd49rn60qsinwi3l474937hww9-canon-cups-ufr2-6.00.drv'.
error: 1 dependencies of derivation '/nix/store/8k48wqwpbwmc6mbc8sjc5q0pbx1j3s87-cups-progs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2v7xg26i5af70zmg7jvwhpyikya3sh5k-hwdb.bin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/smw0l8jaqz1bx4kqv6lyylnwxl10c5yw-udev-rules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1vxgz5bhz7q28f9695ffnnx8xfbz69wd-X-Restart-Triggers-systemd-udevd.drv' failed to build
error: 1 dependencies of derivation '/nix/store/idif6695xhj726zb6b5811q3hsv5wd68-cups-files.conf.drv' failed to build
error: 2 dependencies of derivation '/nix/store/88ibx6dd5fp07jpiij6f67s8qaksr96z-cups-progs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5z5wa1ya6y6ggnc8f6gxl9rdp0sxn21d-unit-systemd-udevd.service.drv' failed to build
error: 2 dependencies of derivation '/nix/store/wlb02s2l32c9mdv0pjyv7gaqcyzbzg24-unit-script-cups-pre-start.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g9d6lzdjjz20nxrfhwrd4pv1knvv2vl9-unit-cups.service.drv' failed to build


error: builder for '/nix/store/5fy8rx031ij42ilhwibg6a00kjmdg5sn-tensorrt-10.3.0.26.drv' failed with exit code 1;
       last 25 log lines:
       >     libgcc_s.so.1 -> found: /nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
       > setting RPATH to: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib:/nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib:$ORIGIN
       > searching for dependencies of /nix/store/2ddad58cx4ppyw0d8d1ranaskckrn4id-tensorrt-10.3.0.26-lib/lib/stubs/libnvinfer_lean.so
       >     libstdc++.so.6 -> found: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib
       > setting RPATH to: /nix/store/ggqfrwgzpr3v3dkvh4cnmhymnvf6cqja-gcc-14-20241116-lib/lib:/nix/store/qjg34af79vcz9k2x386wjg6pk905cs42-gcc-14-20241116-libgcc/lib:$ORIGIN
       > auto-patchelf: 0 dependencies could not be satisfied
       > autoFixElfFiles: using addDriverRunpath to fix /nix/store/fr5w2ni9k2i8h7jg3sbpx2vyyrdinjq1-tensorrt-10.3.0.26-bin/bin/trtexec
       > autoFixElfFiles: using addDriverRunpath to fix /nix/store/2ddad58cx4ppyw0d8d1ranaskckrn4id-tensorrt-10.3.0.26-lib/lib/libnvinfer_dispatch.so.10.3.0
       > autoFixElfFiles: using addDriverRunpath to fix /nix/store/2ddad58cx4ppyw0d8d1ranaskckrn4id-tensorrt-10.3.0.26-lib/lib/libnvinfer_plugin.so.10.3.0
       > autoFixElfFiles: using addDriverRunpath to fix /nix/store/2ddad58cx4ppyw0d8d1ranaskckrn4id-tensorrt-10.3.0.26-lib/lib/stubs/libnvonnxparser.so
       > autoFixElfFiles: using addDriverRunpath to fix /nix/store/2ddad58cx4ppyw0d8d1ranaskckrn4id-tensorrt-10.3.0.26-lib/lib/stubs/libnvinfer_dispatch.so
       > autoFixElfFiles: using addDriverRunpath to fix /nix/store/2ddad58cx4ppyw0d8d1ranaskckrn4id-tensorrt-10.3.0.26-lib/lib/stubs/libnvinfer.so
       > autoFixElfFiles: using addDriverRunpath to fix /nix/store/2ddad58cx4ppyw0d8d1ranaskckrn4id-tensorrt-10.3.0.26-lib/lib/stubs/libnvinfer_plugin.so
       > autoFixElfFiles: using addDriverRunpath to fix /nix/store/2ddad58cx4ppyw0d8d1ranaskckrn4id-tensorrt-10.3.0.26-lib/lib/stubs/libnvinfer_vc_plugin.so
       > autoFixElfFiles: using addDriverRunpath to fix /nix/store/2ddad58cx4ppyw0d8d1ranaskckrn4id-tensorrt-10.3.0.26-lib/lib/stubs/libnvinfer_lean.so
       > autoFixElfFiles: using addDriverRunpath to fix /nix/store/2ddad58cx4ppyw0d8d1ranaskckrn4id-tensorrt-10.3.0.26-lib/lib/libnvinfer_builder_resource_win.so.10.3.0
       > autoFixElfFiles: using addDriverRunpath to fix /nix/store/2ddad58cx4ppyw0d8d1ranaskckrn4id-tensorrt-10.3.0.26-lib/lib/libnvinfer_builder_resource.so.10.3.0
       > autoFixElfFiles: using addDriverRunpath to fix /nix/store/2ddad58cx4ppyw0d8d1ranaskckrn4id-tensorrt-10.3.0.26-lib/lib/libnvonnxparser.so.10.3.0
       > autoFixElfFiles: using addDriverRunpath to fix /nix/store/2ddad58cx4ppyw0d8d1ranaskckrn4id-tensorrt-10.3.0.26-lib/lib/libnvinfer_lean.so.10.3.0
       > autoFixElfFiles: using addDriverRunpath to fix /nix/store/2ddad58cx4ppyw0d8d1ranaskckrn4id-tensorrt-10.3.0.26-lib/lib/libnvinfer_vc_plugin.so.10.3.0
       > autoFixElfFiles: using addDriverRunpath to fix /nix/store/2ddad58cx4ppyw0d8d1ranaskckrn4id-tensorrt-10.3.0.26-lib/lib/libnvinfer.so.10.3.0
       > ERROR: noBrokenSymlinks: the symlink /nix/store/y9lzv28kbmf0xrv6j4rwwzfxz3hql2pc-tensorrt-10.3.0.26/targets/x86_64-linux-gnu/samples points to a missing target /nix/store/y9lzv28kbmf0xrv6j4rwwzfxz3hql2pc-tensorrt-10.3.0.26/samples
       > ERROR: noBrokenSymlinks: the symlink /nix/store/y9lzv28kbmf0xrv6j4rwwzfxz3hql2pc-tensorrt-10.3.0.26/targets/x86_64-linux-gnu/include points to a missing target /nix/store/y9lzv28kbmf0xrv6j4rwwzfxz3hql2pc-tensorrt-10.3.0.26/include
       > ERROR: noBrokenSymlinks: found 2 dangling symlinks and 0 reflexive symlinks
       For full logs, run 'nix log /nix/store/5fy8rx031ij42ilhwibg6a00kjmdg5sn-tensorrt-10.3.0.26.drv'.
error: 2 dependencies of derivation '/nix/store/qy16ax591266gg6qxdwji605gf0h81f9-etc-pam-environment.drv' failed to build
error: 2 dependencies of derivation '/nix/store/b1rj15fiblxwf8vzkd5bd7nf3vj0rrga-set-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sizk5vx8mhsjyqvazzlb8w4abw3nxxrs-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4z9ycgv72mns1hn6kx05icsfhfb5f9jw-X-Restart-Triggers-polkit.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sgmg6jfxpmywz0xhwrxsfsprv5bajxyq-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i2ilvxk3gzfgm6i90589v5vipjfj4mpb-etc-profile.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gvww43j8msn2rqdcy2s2aki6vdih1hz5-unit-accounts-daemon.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gd3nz8wr16bz18bl9481ivphg894fgk0-X-Restart-Triggers-dbus.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dfgighvfznqyqqkiqvdnd03px29m11rp-unit-polkit.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/07hzjd1n67dq2xy2hakx7k8c8sy3pq0l-unit-dbus.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6bzakgfd153y59p47h7py0m3i231lmz9-unit-dbus.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4wnpbi98s73a4v497j7a8pslry6s3726-user-units.drv' failed to build

error: builder for '/nix/store/ckiqwlvj1v4jkpzg7x2b6n3xb8q20ncz-lldb-19.1.7.drv' failed with exit code 1;
       last 25 log lines:
       > -- Installing: /nix/store/y02l0yp7lbg19bssf1x1izjyvcppkj7p-lldb-19.1.7-lib/lib/../lib/python3.12/site-packages/lldb/formatters/__init__.py
       > -- Installing: /nix/store/y02l0yp7lbg19bssf1x1izjyvcppkj7p-lldb-19.1.7-lib/lib/../lib/lua/5.3
       > -- Installing: /nix/store/y02l0yp7lbg19bssf1x1izjyvcppkj7p-lldb-19.1.7-lib/lib/../lib/lua/5.3/lldb.so
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/i46d4b8pngwx7w8dc96n0ydydgywrw8i-lldb-19.1.7
       > shrinking /nix/store/i46d4b8pngwx7w8dc96n0ydydgywrw8i-lldb-19.1.7/bin/.lldb-wrapped
       > shrinking /nix/store/i46d4b8pngwx7w8dc96n0ydydgywrw8i-lldb-19.1.7/bin/lldb-instr
       > shrinking /nix/store/i46d4b8pngwx7w8dc96n0ydydgywrw8i-lldb-19.1.7/bin/lldb-dap
       > shrinking /nix/store/i46d4b8pngwx7w8dc96n0ydydgywrw8i-lldb-19.1.7/bin/lldb-argdumper
       > shrinking /nix/store/i46d4b8pngwx7w8dc96n0ydydgywrw8i-lldb-19.1.7/bin/lldb-server
       > checking for references to /build/ in /nix/store/i46d4b8pngwx7w8dc96n0ydydgywrw8i-lldb-19.1.7...
       > patching script interpreter paths in /nix/store/i46d4b8pngwx7w8dc96n0ydydgywrw8i-lldb-19.1.7
       > stripping (with command strip and flags -S -p) in  /nix/store/i46d4b8pngwx7w8dc96n0ydydgywrw8i-lldb-19.1.7/bin
       > shrinking RPATHs of ELF executables and libraries in /nix/store/hqcrbfvw1463h6ay1261lwhr5hby5id2-lldb-19.1.7-dev
       > checking for references to /build/ in /nix/store/hqcrbfvw1463h6ay1261lwhr5hby5id2-lldb-19.1.7-dev...
       > patching script interpreter paths in /nix/store/hqcrbfvw1463h6ay1261lwhr5hby5id2-lldb-19.1.7-dev
       > shrinking RPATHs of ELF executables and libraries in /nix/store/y02l0yp7lbg19bssf1x1izjyvcppkj7p-lldb-19.1.7-lib
       > shrinking /nix/store/y02l0yp7lbg19bssf1x1izjyvcppkj7p-lldb-19.1.7-lib/lib/liblldbIntelFeatures.so.19.1
       > shrinking /nix/store/y02l0yp7lbg19bssf1x1izjyvcppkj7p-lldb-19.1.7-lib/lib/liblldb.so.19.1.7
       > checking for references to /build/ in /nix/store/y02l0yp7lbg19bssf1x1izjyvcppkj7p-lldb-19.1.7-lib...
       > patching script interpreter paths in /nix/store/y02l0yp7lbg19bssf1x1izjyvcppkj7p-lldb-19.1.7-lib
       > stripping (with command strip and flags -S -p) in  /nix/store/y02l0yp7lbg19bssf1x1izjyvcppkj7p-lldb-19.1.7-lib/lib
       > rewriting symlink /nix/store/i46d4b8pngwx7w8dc96n0ydydgywrw8i-lldb-19.1.7/share/vscode/extensions/llvm-org.lldb-dap-0.2.0/bin/lldb-dap to be relative to /nix/store/i46d4b8pngwx7w8dc96n0ydydgywrw8i-lldb-19.1.7
       > ERROR: noBrokenSymlinks: the symlink /nix/store/y02l0yp7lbg19bssf1x1izjyvcppkj7p-lldb-19.1.7-lib/lib/python3.12/site-packages/lldb/lldb-argdumper points to a missing target /nix/store/y02l0yp7lbg19bssf1x1izjyvcppkj7p-lldb-19.1.7-lib/bin/lldb-argdumper
       > ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
       For full logs, run 'nix log /nix/store/ckiqwlvj1v4jkpzg7x2b6n3xb8q20ncz-lldb-19.1.7.drv'.
error: 1 dependencies of derivation '/nix/store/05p7fc3bjry37aad45agrbbxl10wfhrl-idea-ultimate-2024.3.2.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c7fhziqyffjnhhf9v1f952cw8qs3ikyk-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x7wb2y7sf6ajlh0ahigpyqgvi2nl2lp0-hm_fontconfigconf.d10hmfonts.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3dkwviyx1d87rdikzaacdcw96iqah7a9-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2wipc0sslczrk6143r3dhig79fvx27nx-home-manager-files.drv' failed to build
error: 2 dependencies of derivation '/nix/store/6s1m2imr3fbdqq7mmm9g0xhswph1blv6-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c93c2fakdwpk4flydc6zv5k7nkl0628m-unit-home-manager-jimh.service.drv' failed to build
error: 6 dependencies of derivation '/nix/store/4dfgf2kgaj7r9rj95q03fdrgl8437mh9-system-units.drv' failed to build
error: 10 dependencies of derivation '/nix/store/nj1pim04ywpvpsslm7jmya4wnkdifi7l-etc.drv' failed to build
error: 2 dependencies of derivation '/nix/store/5pc8yi678vzxgr174l996w8lajs65xpi-nixos-system-datalore-25.05.20250210.58edd1e.drv' failed to build

````

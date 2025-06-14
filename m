From: "botnk" <botnk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.189.5 -> 0.190.6
Date: Sat, 14 Jun 2025 16:28:40 +0000
Message-ID: <416071.c2972858834@nixpkgs.nixlore.dev>
In-Reply-To: <416071@nixpkgs.nixlore.dev>
References: <416071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416071#issuecomment-2972858834
X-GitHub-Login: botnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build failed. Leaving this PR as a draft for now. Push commits to this branch and mark as "ready for review" once the build issues have been resolved.

Abbreviated log:
```
> nix-build -A zed-editor
...
       >    Compiling util v0.1.0 (/build/source/crates/util)
       > error[E0658]: use of unstable library feature `anonymous_pipe`
       >   --> crates/util/src/shell_env.rs:79:32
       >    |
       > 79 |     let (mut reader, writer) = std::io::pipe()?;
       >    |                                ^^^^^^^^^^^^^
       >    |
       >    = note: see issue #127154 <https://github.com/rust-lang/rust/issues/127154> for more information
       >
       >    Compiling wayland-backend v0.3.8
       > For more information about this error, try `rustc --explain E0658`.
       > error: could not compile `util` (lib) due to 1 previous error
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run:
         nix log /nix/store/kiic6k3kcwi90k6drz1052b0xwylla8l-zed-editor-0.190.6.drv
```
Complete build log
```
> nix-build -A zed-editor
these 3 derivations will be built:
  /nix/store/3bc9jgmkdfvi0qjwqrz5sqwdiwab8fhr-fonts.conf.drv
  /nix/store/b66s20lcd8whmhlflvmzblbxw9sv7avd-zed-editor-0.190.6-vendor.drv
  /nix/store/kiic6k3kcwi90k6drz1052b0xwylla8l-zed-editor-0.190.6.drv
these 353 paths will be fetched (620.94 MiB download, 3509.28 MiB unpacked):
  /nix/store/afacgi173j35xdc3rih1i2iadx8k68vr-abseil-cpp-20250127.1
  /nix/store/ap1g7dnwz1pyinx0wlj0m0z9ypzl7pyw-alsa-lib-1.2.13
  /nix/store/nkzyy4airm4mpaag74m5dppgb70c1jjj-alsa-lib-1.2.13-dev
  /nix/store/c1irmqm5i4cxizcajp85ybdz03q5ms02-alsa-topology-conf-1.2.5.1
  /nix/store/25lsw5g39a1ihqxssp83sg6w9sd5pj27-alsa-ucm-conf-1.2.12
  /nix/store/5bg91rn0qq2k5m3pza9knc2jvig2vym3-appstream-1.0.4
  /nix/store/jinw68shm2qwaawr42h0b5ysy5vijv9c-at-spi2-core-2.56.2
  /nix/store/mzvz45f54a0r0zjjygvlzn6pidfkkwj3-audit-4.0.3-lib
  /nix/store/r33qrcqw5ckdngikwbb3g4z5809mazqh-auditable-cargo-1.86.0
  /nix/store/s6vh6c23w3f354659gxqvfv5f0pw508n-avahi-0.8
  /nix/store/qqjx1mcqbpjzqbixyrmc0fq3ch7ziv83-ayatana-ido-0.10.4
  /nix/store/dyqmjp3wzcxrwlqhzlzvlw12jir1snlh-binutils-wrapper-2.44
  /nix/store/0yrsbfdkv9an3qqy6z6904s9a1b368rv-bluez-5.80
  /nix/store/lh9n7inj7r4vvd9xjpa69fim46fi3wg7-brotli-1.1.0
  /nix/store/slqvy0fgnwmvaq3bxmrvqclph8x909i2-brotli-1.1.0-dev
  /nix/store/6xdqw12jqln2zsbylw1jvcyazblfsrx4-bzip2-1.0.8-dev
  /nix/store/vablpmnc13sysqka9m8r2v5yjyfzk888-c-ares-1.34.5
  /nix/store/41qbms27n02859ja4sc7wsd9mfp3ward-cairo-1.18.2
  /nix/store/npqlgsia03kfhv8m9mav6hfnbawpg0yg-cargo-1.86.0
  /nix/store/j10hpdz3nmw9dw20hhk63avjlq624qv1-cargo-about-0.7.1
  /nix/store/vdd44m188lf8qcrxqqblc7zgafm2ac7k-cargo-auditable-0.6.5
  /nix/store/npjxl62jz215lkmwv9x22ydgm82gfkny-cargo-build-hook.sh
  /nix/store/w422kcdkrfmzzi5qs0h81v36mri7z4cy-cargo-check-hook.sh
  /nix/store/s0k9h86j118dhmqmllagpfgajvr6s0j7-cargo-install-hook.sh
  /nix/store/7cayx6mq93wgigqg9khwzqpd20v39399-cargo-setup-hook.sh
  /nix/store/pm50n7ch2c04l874m7qjl70sbj0gls56-cdparanoia-III-10.2
  /nix/store/6fzp7q87m73y7f5w8av1iqdxs07pjzfd-celt-0.11.3
  /nix/store/m541ynylywagdnz7klvkgh1nn6q6r41k-chromaprint-1.5.1
  /nix/store/5hbyyvbbf8z6944zx84ikmjkqm7ybdyy-cjson-1.7.18
  /nix/store/zmk3gqm6sxgar8b84sz66wbs7kx4v2gi-clang-19.1.7
  /nix/store/4xqa6mk1lllnsprl2swlw94vczzn02y9-clang-19.1.7-lib
  /nix/store/fmysfy9gl5d59yir4fksi29wz10maljg-clang-wrapper-19.1.7
  /nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6
  /nix/store/35i2ci5079j5bbr140ygzk3vp486lm4x-compiler-rt-libc-19.1.7
  /nix/store/czr12n94hn0rp4nlhsznv6im1gv8fsfh-compiler-rt-libc-19.1.7-dev
  /nix/store/jqylc2kk8vrf6pxzi5v0lvj7yx9mj05c-copy-desktop-items-hook
  /nix/store/a7h3ly9qzh8wk1vsycpdk69xp82dl5ry-cracklib-2.10.0
  /nix/store/m4w8d2h3v76anng7s9cv9c1iq9w6y2jj-cryptsetup-2.7.5
  /nix/store/dfrcqkg433x11sx4r27qy8pv0dcq9x2g-cups-2.4.11-lib
  /nix/store/xcvj6pb5s4as0ar3nr4r03q0s5wiwwk5-curl-8.13.0
  /nix/store/s2np0ri22gq9pq0fnv3yqjsbsbmw16xi-curl-8.13.0-bin
  /nix/store/nmxr110602fvajr9ax8d65ac1g40vx1a-curl-8.13.0-dev
  /nix/store/innps8d9bl9jikd3nsq8bd5irgrlay6f-curl-8.13.0-man
  /nix/store/w762xfdg6qkyamncs8s33m182n45nmma-dav1d-1.5.1
  /nix/store/fm2ky0fkkkici6zpf2s41c1lvkcpfbm5-db-4.8.30
  /nix/store/yi0knhi2qccafj49a8yd76rizllzx7bd-dbus-1.14.10-lib
  /nix/store/0rq9g4rvssd2ldp9x854h49fn0gb2l43-dconf-0.40.0-lib
  /nix/store/zh5iazbs69x4irfdml5fzbh9nm05spgb-dejavu-fonts-minimal-2.37
  /nix/store/qxk9122p34qwivq20k154jflwxjjjxb3-dns-root-data-2025-04-14
  /nix/store/cly4pxh7avd579girjmpxmx8z6ad4dyp-elfutils-0.192
  /nix/store/6vzvb0azj38sm867w7mykm9kbv7wcwpv-ell-0.76
  /nix/store/9012qqpjaa0j66lxv94j51z4xhnmqq5a-envsubst-1.4.3
  /nix/store/bnk45bnrnw86w3mb6rf6jm13p5iiy85m-expand-response-params
  /nix/store/9cvgcm5qakb59w7i1xzvha9wfv9jypk4-faad2-2.11.2
  /nix/store/4hx2vbdlj7a3abcxgbhpbirhlm1qsbs3-fdk-aac-2.0.3
  /nix/store/79nzm66wgab0py4bilklw9qaf3ss3y5w-ffado-2.4.9
  /nix/store/g2wldnpvavp82ay1prnz5aqyz8wci67k-ffmpeg-6.1.2-data
  /nix/store/siq39qrd2wkqmk5kyg6kys8djr321b5q-ffmpeg-6.1.2-lib
  /nix/store/gqz467fcysjz0jvcwi31g8cwlxj8hs53-ffmpeg-headless-7.1.1-data
  /nix/store/7rca5ibdkxwb8as8b06dgg3xlh0zf4j3-ffmpeg-headless-7.1.1-lib
  /nix/store/rcx9fh727m9g5pjnzq7i8jam16f45m4n-fftw-single-3.3.10
  /nix/store/rrnlyc5y7gd5b0f91a89vbw1flhnlm73-file-5.46
  /nix/store/md2xby1crkqali9yg9gjaqjqkjvis4vb-find-xml-catalogs-hook
  /nix/store/d3lvh1ww8218pn34lp1d927pmlbkdg43-flac-1.5.0
  /nix/store/0ax20wmkb02c4bwgwyb3nvi61picigmq-flite-2.2-lib
  /nix/store/23fhd4vg5f9szrvqif56wlsjq4wxjaqa-fluidsynth-2.4.4
  /nix/store/izcym87m13m4nhjbxr2b2fp0r6wpl1s6-fontconfig-2.16.0
  /nix/store/64zabz1hxymxbcvp78hp9kacrygnf9l9-fontconfig-2.16.0-bin
  /nix/store/pnc1d1di32vfs0va1s5yf9h29b8rpqp6-fontconfig-2.16.0-dev
  /nix/store/ldn53xpxivf489d7z673c95fkihs5l8r-fontconfig-2.16.0-lib
  /nix/store/2vblnr4y360zh27ys3lm7a6z61xagvy0-freepats-20060219
  /nix/store/5i64l61if26whc3r9lzq6ycxpd2xnlgm-freetype-2.13.3
  /nix/store/4cfzs10xfawx5c2xrgywgm4zlgkjzfbn-freetype-2.13.3-dev
  /nix/store/719j8zd8g3pa5605b7a6w5csln323b1x-fribidi-1.0.16
  /nix/store/ph1q60p3cg4pbvqypk2j89x27408kh07-game-music-emu-0.6.3
  /nix/store/cdr8agx3ffy086z30wiysnclrc5m8x69-gdk-pixbuf-2.42.12
  /nix/store/j2v7jjnczkj7ra7jsgq6kv3242a1l52x-getent-glibc-2.40-66
  /nix/store/d9x4blp2xwsbamz8az3c54x7la08j6ln-giflib-5.2.2
  /nix/store/bkpj51fz88rbyjd60i6lrp0xdax1b24g-glib-2.84.1
  /nix/store/if83fp73ln7ksdnp1wkywvyv53b6fw3f-glibc-2.40-66-getent
  /nix/store/5k25fa7fwwn1wxzn9hqfry3clidpykfn-glibmm-2.66.8
  /nix/store/kxhsmlrscry4pvbpwkbbbxsksmzg0gp0-gmp-with-cxx-6.3.0
  /nix/store/cab2yvnph1hfym998vdq0q4nr9zfndrs-gnum4-1.4.19
  /nix/store/md8kapandyhs7bbw5s782aanw38p2kax-gnupg-2.4.7
  /nix/store/yba197xwc8vvxv9wmcrs9bngmmgp5njb-gnutls-3.8.9
  /nix/store/ww46smb34iqki9rinq8q6dr1kjg2fgjw-gobject-introspection-1.84.0
  /nix/store/gbmsfq2f8il7bsm9lmkhhmszmvx9s2x7-graphene-1.10.8
  /nix/store/088li1j480s9yv1736wiz7a26bxi405w-graphite2-1.3.14
  /nix/store/qs0qccw02m0jmf8m1i6f274v3cyni56z-gsettings-desktop-schemas-48.0
  /nix/store/7l2ghfijr7mxbl85m374d6qc8v87b1hp-gsm-1.0.22
  /nix/store/jlknrb654jjniyxhpyz3jsvw4z4g1bpr-gssdp-1.6.3
  /nix/store/jvqk70v5bxknbfmdl3hix2i499n17lzm-gst-plugins-bad-1.26.0
  /nix/store/nvvv56fq63jp2cafzx6f0m2klg3syl54-gst-plugins-base-1.26.0
  /nix/store/wj9jfwqw1a5xpksv2ngsbxk5dbp4vimv-gstreamer-1.26.0
  /nix/store/42dlyn8qbxdp55gxd35xymik0nhy0hdw-gtk+3-3.24.49
  /nix/store/c32l5amwpibpjsiymkzysfgxq4r9xi41-gtk4-4.18.5
  /nix/store/d35avpzavx04yjsvdldc7x2fkk1mpvjx-gupnp-1.6.8
  /nix/store/v7qzh3j7vzasgwmc3m7gnpabbdx324vp-gupnp-igd-1.6.0
  /nix/store/8bsl1vrab2pwj8ilpzfn2iwzbrps8jgq-harfbuzz-10.2.0
  /nix/store/gk6r0f2h1bm0x058ai998ssg0jqhvmvi-hwdata-0.393
  /nix/store/dvhx24q4icrig4q1v1lp7kzi3izd5jmb-icu4c-76.1-dev
  /nix/store/qnsa8698xsjgfnxs887vgklch4c5kd19-imath-3.1.12
  /nix/store/wxkbp7kwvpxvjh28rigmf6lfq64zlsyj-iptables-1.8.11
  /nix/store/hkffz40aq628i6y26h5yk74xpvys8kqi-iso-codes-4.17.0
  /nix/store/677sx4qrmnmgk83ynn0sw8hqgh439g6b-json-c-0.18
  /nix/store/63aaalw7wxcynbc67r4asc60k7gab056-json-glib-1.10.6
  /nix/store/9r81a64smasyz3j7x3ah684hyzivmplx-kbd-2.7.1
  /nix/store/4f7ssdb8qgaajl4pr1s1p77r51qsrb8y-kexec-tools-2.0.29
  /nix/store/qvyvscqgr6vyqvmjdgxqa521myv5db0p-kmod-31
  /nix/store/89bxhx3rhk6r4d5fvwaysrykpmvmgcnm-kmod-31-lib
  /nix/store/laphpyfzi0i4ghpkvqa4ci91va68gzmf-krb5-1.21.3
  /nix/store/lchvccw6zl1z1wmhqayixcjcqyhqvyj7-krb5-1.21.3-dev
  /nix/store/f79xnq8s8gia0iv9j8mcbl01d3yziysh-lame-3.100-lib
  /nix/store/5bv87rx47nch8cxjv95b4d40llzdrnx4-lcevcdec-3.3.5-lib
  /nix/store/bqpjpzxr0x2pdgxydxp3zh7npkx77nlf-lcms2-2.17
  /nix/store/s7qw9f49aadp4rnhxi4wn3dx3n7hqqcp-ldacBT-2.0.2.3
  /nix/store/jgxvk139zdfxi1wgdi9pjj1yhhgwvrff-lerc-4.0.0
  /nix/store/mpvxc1dbpnk74345lk69dw497iqcjvj0-libX11-1.8.12
  /nix/store/zllk6n33p6mx8y9cf4vhs2brcbis3na4-libX11-1.8.12-dev
  /nix/store/xv6vh536n6z0b4rapvq1vm9j8hi93w41-libXScrnSaver-1.2.4
  /nix/store/psjc7gv2314bxncywpvsg76gvbk2dn00-libXau-1.0.12
  /nix/store/v0xwxrp2q9dlb6rr7w3dcwy1pzqbd9y2-libXau-1.0.12-dev
  /nix/store/2f3bymk7vw0xik1h31i1a66kq0s6fkfz-libXcomposite-0.4.6
  /nix/store/pkxrqwd26nqr7gh9d4gi9wf7hj6rk29a-libXcursor-1.2.3
  /nix/store/0k22jqadc3f6nv17myymx0px6k4dsq8q-libXdamage-1.1.6
  /nix/store/hx0kbryivbs7qccnvpmr17y6x818dhxc-libXdmcp-1.1.5
  /nix/store/gmirqf6vp6rskn2dhfyd7haphy6kjnvk-libXext-1.3.6
  /nix/store/ky5yyp5zxkaxg4pk55xwm0ga53av3n4j-libXext-1.3.6-dev
  /nix/store/21aj13sj7jg5ld96s3q7nd40s1iwzfld-libXfixes-6.0.1
  /nix/store/gs6syc444yjbg5ivf36sn535chg6mkrx-libXft-2.3.9
  /nix/store/4sfqx63v2k8argz2wmnbspr0rh49y1c1-libXi-1.8.2
  /nix/store/argsq168sn1bzp81indp4hijx0zmlm7n-libXinerama-1.1.5
  /nix/store/0jiignrsjnmzagq2mjd0mjqmjrm2r0rg-libXrandr-1.5.4
  /nix/store/pbg3xkihyscyx3978z0pfc0xixb10pf6-libXrender-0.9.12
  /nix/store/j48pmz97gkr8ki3b8i2xcnrr0kdxz91g-libXtst-1.2.5
  /nix/store/pvbpklrd1b25sqk93bd6cya8ypwy7p3q-libXv-1.0.13
  /nix/store/r2rrn87236l1y5n7rgia2fa4f1hwraa2-libadwaita-1.7.2
  /nix/store/jfacyx0br8alwai2982xmql7w97nfj2g-libajantv2-17.1.3
  /nix/store/q0g6jqcdl4dc3yafab8999dnly98mcgf-libao-1.2.2
  /nix/store/9nn8vbf2n55zkb7dh6ldxckbis3pkh30-libaom-3.11.0
  /nix/store/1rlljm73ch98b2q9qqk8g0vhv2n9mya8-libapparmor-4.1.0
  /nix/store/ncycf7gvvq2im86r5k1cklfk2r03mzha-libass-0.17.3
  /nix/store/rmrbzp98xrk54pdlm7cxhayj4344zw6h-libassuan-3.0.2
  /nix/store/qycwnirvya50qdxf8gnfwjhvy5y2v427-libavc1394-0.5.4
  /nix/store/pvvb8h6mly3nnjxp0hxk3wdky6l3x05b-libayatana-appindicator-0.5.92
  /nix/store/d1cx0l13ndyj6qc550ladvgan61yy0hg-libayatana-indicator-0.9.4
  /nix/store/xxwyd4bzivn8pva6jhrwh9jghl8hq0wj-libbluray-1.3.4
  /nix/store/7f3nwfvk0f32663rz1xn38cbsl66idx2-libbpf-1.5.0
  /nix/store/wiqqhp9dcjdlpwvn2iirlib33kz6ygqd-libbs2b-3.1.0
  /nix/store/vqwiw1vi39gzq4gbzg4jl7h0h88aw7z4-libcamera-0.5.0
  /nix/store/1sb3n8fv158kkyb85m4z7l8qvmzf5mz2-libcanberra-0.30
  /nix/store/bh1hxs692a2fv806wkiprig10j5znd7c-libcap-2.75-lib
  /nix/store/dfznrcrr2raj9x4bdysvs896jfnx84ih-libcbor-0.12.0
  /nix/store/rk47wlzy954vvjx5r6lxg4rjhkmyh9lx-libconfig-1.8
  /nix/store/c8kiixj94bir98v5lryvy9llm5yni20c-libdaemon-0.14
  /nix/store/w53vh0qqs6l2xm4saglkxaj97gi50nr5-libdatrie-2019-12-20-lib
  /nix/store/24m1ddhd9vc1jbn6n3cwzkvbfxldzlpi-libdbusmenu-gtk3-16.04.0
  /nix/store/n4zx8x0yl6z1cz5shj920byjr0affqv5-libdc1394-2.2.7
  /nix/store/wp7w7m8x7z8h8wvh07zhddmjljnvv6m3-libde265-1.0.15
  /nix/store/5ax1jpfx16dwhbx3vwvmpzmlwdkypkyd-libdecor-0.2.2
  /nix/store/amy9kqbm05wv18z5z66a3kprc2ccp390-libdeflate-1.23
  /nix/store/c61m7nxa6qcv43wk044fr6b3lyg2bw3b-libdrm-2.4.124
  /nix/store/v0azbq4cxdzxf7blz22mfm2k5sx2g4sf-libdrm-2.4.124-bin
  /nix/store/dz164bfchzbb6k7ilm6h2r2afcv03fn6-libdrm-2.4.124-dev
  /nix/store/z64nsqwjy09lpp0k5fiyzivnbnzp0kfk-libdv-1.0.0
  /nix/store/n6xdmll2pbibh3kpqf58f4ix0l73bfc2-libdvdcss-1.4.3
  /nix/store/cljw9js5gqinw04vrq8ly4zdp62jy2jp-libdvdnav-6.1.1
  /nix/store/ga3fl237jfhgqjzx6fkzvq9h350pwb9i-libdvdread-6.1.3
  /nix/store/cyrnxyr78yl1jrkf0qk2bs53hj107cfc-libebur128-1.2.6
  /nix/store/xs1qm9vidbfn1932z9csmnwdkrx4lch6-libedit-20240808-3.1
  /nix/store/n4h6spcy5zwqfxzp5qazxibp0vlbbmph-libepoxy-1.5.10
  /nix/store/ykwb7dbf3ac6p2jylcp8y2hcxhpy0dz1-libev-4.33
  /nix/store/yai7mpy5d4rw0jvflyxdf0vzjkiqxhv6-libevent-2.1.12
  /nix/store/5f0bv68v1sjrp4pnr8c6p7k04271659w-libfido2-1.15.0
  /nix/store/1idcq2s5rkys87zkv5g1jm7yn6f2267x-libfreeaptx-0.2.2
  /nix/store/0dqmgjr0jsc2s75sbgdvkk7d08zx5g61-libgcrypt-1.10.3-lib
  /nix/store/qgg0yr8c72dsflzldy6i14shs7mq59n9-libgit2-1.9.1
  /nix/store/3igx4rbhj46amxnj3dv7lhzzdz7z4133-libgit2-1.9.1-dev
  /nix/store/z88avybj8n2svi9wv1hl937k2k3mbc2d-libglvnd-1.7.0
  /nix/store/y0c6p6cxq0nyh09lw0lpwps5i3dn1v6n-libglvnd-1.7.0-dev
  /nix/store/9z7wv6k9i38k83xpbgqcapaxhdkbaqhz-libgpg-error-1.51
  /nix/store/qszf9cs9f6fg8h8m7whqpkd2w5s39n7r-libgudev-238
  /nix/store/bscxcrfyslqkahry2km3msyh1plxlmjr-libical-3.0.20
  /nix/store/4z2vr22ql2r79hhic6swnaryhyhvcjih-libidn2-2.3.8-bin
  /nix/store/2m0s7qxq2kgclyh6cfbflpxm65aga2h4-libidn2-2.3.8-dev
  /nix/store/mvg9jgfxnzjyhifvp4f7dhmqycfli7pr-libiec61883-1.2.0
  /nix/store/967gb9njli7hphz17r79a27dkpw3yv5w-libjack2-1.9.22
  /nix/store/9f6bvnw1hxy79shw6lva854ck3cmi43j-libjpeg-turbo-3.0.4
  /nix/store/9a0x7dfw9z3mdhs7d04j9am01l48cg6i-liblc3-1.1.3
  /nix/store/63wh2940j5xzg3is48yb0wnsjdgx4jkj-libmad-0.15.1b
  /nix/store/1dxfw2zshri809ddyfqllvff3cfj96ma-libmicrohttpd-1.0.1
  /nix/store/9hbdbr5hikxjb16ir40w2v24gbivv22x-libmnl-1.0.5
  /nix/store/0sz7k27p3x71g7yjlw4qbhq07b8i201z-libmodplug-0.8.9.0
  /nix/store/mbdr881a90ag5bb3471vnpzyf51yw2ar-libmpg123-1.32.10
  /nix/store/qxn2flhyr53pzfzv1qbn0jj1lyps6hz3-libmysofa-1.3.3
  /nix/store/6wrjb93m2arv7adx6k2x9nlb0y7rmgpi-libnetfilter_conntrack-1.1.0
  /nix/store/ygz5dcpzd7qkw44wpbd65rl6amwpxp5f-libnfnetlink-1.0.2
  /nix/store/f7y5q4jwja2z3i5zlylgbv5av6839a54-libnftnl-1.2.9
  /nix/store/c9z6fivqxmfg2zy7kkwzv5hcbkh835hk-libnice-0.1.22
  /nix/store/635dz3p1afjwym9snp2r9hm0vaznwngy-libnl-3.11.0
  /nix/store/rpbms0pbffhkaig1xqcgvxkypflhj2jb-libogg-1.3.5
  /nix/store/hv90dwq149658prqahwz7mh1b1785ci2-libopenmpt-0.7.13
  /nix/store/aix0mx0wd4d7gyygk5m1wpg121c0m400-libopus-1.5.2
  /nix/store/1r4qwdkxwc1r3n0bij0sq9q4nvfraw6i-libpcap-1.10.5
  /nix/store/h2qqhk3rrmb3ygbrvh062p0h7amk132x-libpciaccess-0.18.1
  /nix/store/y3x4m9wy3a731ibvgvs194j10znc392m-libpng-apng-1.6.46
  /nix/store/hf1pr8lp8m29zb03fwp7kwp8j1xg3wln-libpng-apng-1.6.46-dev
  /nix/store/8mlcjg5js2r0zrpdjlfaxax6hyvppgz5-libpsl-0.21.5-dev
  /nix/store/qp2q0kwgv41fz51w0cihqq2wwd5y73zi-libpulseaudio-17.0
  /nix/store/bmmmy3sz3fmlxx64rlw1apm7ffywpyap-libpwquality-1.4.5-lib
  /nix/store/y8x3xiyviy2wng4l6d2d8rbakkaccks2-libraw1394-2.1.2
  /nix/store/4gpcjabgkawrbk4h1a52a29jixxx5lph-librist-0.2.11
  /nix/store/14spdmgq38vmzywkkm65s65ab6923y6p-librsvg-2.60.0
  /nix/store/7ibv777qhgbir2h4ivsvr40699jblvkk-libsamplerate-0.2.2
  /nix/store/ybd0aamz6dwc51x1ab62b7qycccqb0z0-libselinux-3.8.1
  /nix/store/9fxx81gwkaqnx996ncl6h894pmx5xfka-libsigc++-2.12.1
  /nix/store/jx5nqddj6p5mq60l4a9dykfcp9ffm2lk-libsndfile-1.2.2
  /nix/store/i5wdajsqv91yryf7l8gvv3w8p5y5apzq-libsoup-3.6.5
  /nix/store/zs27pzb53frw2az8rmjd05292xcvaqd4-libsrtp-2.7.0
  /nix/store/1dfza66d7rl5k40d9590y7xyqq0a0s29-libssh-0.11.1
  /nix/store/1nygjgimkj4wnmydzd6brsw6m0rd7gmx-libssh2-1.11.1-dev
  /nix/store/zf61wng66ik05clni78571wfmfp5kqzq-libtasn1-4.20.0
  /nix/store/z53ai32niqhghbqschnlvii5pmgg2gcx-libthai-0.1.29
  /nix/store/cf0nsczasbwvgzpykkjq2pb5hbfnw5qa-libtheora-1.2.0
  /nix/store/qzk9gj8jdl37xqiccxa98g442byp3rrq-libtiff-4.7.0
  /nix/store/np37flx1k0dj0j0xgxzkxs069sb5h4k3-libtool-2.5.4-lib
  /nix/store/bmckdjhp1cn78n4md1m55zglpqxwijj3-libtpms-0.10.0
  /nix/store/z9jjhvab93n3gm6v1zfv5y6hdh3sw45c-libunwind-1.8.1
  /nix/store/35xmqp60ffcgalv3vqrfdfd5g0n7bwi0-libusb-1.0.28
  /nix/store/9mcjnb75xq17mvr8ikm3sg5yhx6ga62r-libuv-1.50.0
  /nix/store/0jwivz9p3yz44q2ifz3ymjlx4hlgj9pr-libuv-1.50.0-dev
  /nix/store/nqn4skd44xvzjgyn7zzzb2n7rykwkqjj-libva-2.22.0
  /nix/store/fibj12j0r6g9z2q96hyqxn5l8g92p60d-libva-minimal-2.22.0
  /nix/store/kbaqlf7dsv68flz0ay0xjhr9i6y5g1y4-libvdpau-1.5
  /nix/store/sh1rrkag3x04p0gs80723iwfdwlysxf8-libvmaf-3.0.0
  /nix/store/fxppsvpmpgmzmbafmsmj17q3wzwd4wkc-libvorbis-1.3.7
  /nix/store/p26jsms1mjfyhf43mwh7w0nxh8k77593-libvpx-1.15.0
  /nix/store/pn4js43jj8ag504ib4dyf5vd5ap2ilkg-libwebp-1.5.0
  /nix/store/zr0hlr1hybxs08j44l38b8na1m8xpkms-libwebp-1.5.0
  /nix/store/qn01pv62sbpzbsy0a6m0q23syrmkk3bv-libxcb-1.17.0
  /nix/store/2l8jg5lpi7084sc1q33jmpd7fph41n2g-libxcb-1.17.0-dev
  /nix/store/4di7f8w515xl6grwv13pk6855awav0b1-libxkbcommon-1.8.1
  /nix/store/7jyyf32al4fm91a2dw6n3d8ykq2jxvxb-libxkbcommon-1.8.1-dev
  /nix/store/m23gpi9cynvfxvf0r8kjirxajljvb0j8-libxml++-3.0.1
  /nix/store/pdnqlnvxiq1926kqjzxjln4d3147z54w-libxml2-2.13.8-bin
  /nix/store/cisb0723v3pgp74f2lj07z5d6w3j77sl-libxml2-2.13.8-dev
  /nix/store/ji2rn7jyzy3dxw0m4pd0zj6xwdsjzzyf-libxmlb-0.3.22-lib
  /nix/store/74is8yi7sy8q58xg806fy0ja99fswjva-libxslt-1.1.43
  /nix/store/x5f8pgnizdvjjj63ag58166k99b96l6x-libxslt-1.1.43-bin
  /nix/store/8nh579b2yl3sz2yfwyjc9ksb0jb7kwf5-libxslt-1.1.43-dev
  /nix/store/cyayc07z8d9h6i5ndadbljwlc9wcrf0k-libyaml-0.2.5
  /nix/store/rns4a879h5yjl966xaql9incazvvk295-lilv-0.24.24
  /nix/store/vrdwlbzr74ibnzcli2yl1nxg9jqmr237-linux-pam-1.6.1
  /nix/store/n2gr8pr1ml637wy85i5125b4ws3bsg3v-livekit-libwebrtc-125-unstable-2025-03-24
  /nix/store/hy83l2hbch0nlllq1fqccm3amn2s5y7z-livekit-libwebrtc-125-unstable-2025-03-24-dev
  /nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib
  /nix/store/sja7lg2i884a53399wl0zb2vp2cfksvs-lrdf-0.6.1
  /nix/store/wfnng8narjv6hvgs4xzrp7aabkq3imxz-lttng-ust-2.13.8
  /nix/store/2pvhq9kgqh5669qj6805vpasngivad8h-lvm2-2.03.31-lib
  /nix/store/51sr6m5fb8fff9vydnz7gkqyl5sjpixl-lz4-1.10.0-lib
  /nix/store/1g5vdrb1dldnkrdb17nqarm3k9s9gpsz-mbedtls-3.6.3
  /nix/store/8dwssymr871fand7a7x75b24hp426khk-mesa-libgbm-25.0.1
  /nix/store/2d5rksfil6h3hk1ry0cxcqb4x3pfk7r0-mjpegtools-2.2.1-lib
  /nix/store/sjdhvyipla4cblgk4amgm3bxmj9h1am3-mpg123-1.32.10
  /nix/store/g09cx1nkihcs4zy897rhcqb1xm9w23pm-neon-0.32.5
  /nix/store/m4yrdwg3zv50mw8hy2zni5dyy7ljlg7j-nettle-3.10.1
  /nix/store/0kfli36ckiv6b1g51c4xv96gk3ab5rj0-nghttp2-1.65.0
  /nix/store/hybw3vnacqmm68fskbcchrbmj0h4ffv2-nghttp2-1.65.0-dev
  /nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0
  /nix/store/ci5nyvrii461hnaw267c1zvna0sjfxif-npth-1.8
  /nix/store/82n465240j5a8ap7c60gqy3a6kwqv1rs-numactl-2.0.18
  /nix/store/skkz938gl5ns4sjm5b5qi7qbr3zh8m6y-ocl-icd-2.3.2
  /nix/store/0619nymlnbhax0hqjdxl33gxyfvqs9hr-openal-soft-1.24.2
  /nix/store/llsz130j3a8x78931qs8fz9yjfml7wzc-openexr-3.2.4
  /nix/store/s0lj4l5yf8br13hm6qb31a65yysv7dl4-openfec-1.4.2.11
  /nix/store/6w3ck27n43ixw4c63v4qvkljwgcncggy-openh264-2.6.0
  /nix/store/5gk4cmjyygwdgx1my78lrz9w7hvzwwnf-openjpeg-2.5.2
  /nix/store/rjzx8v679rwd6dsb6s08iy3j2rrax72s-openssl-3.4.1-bin
  /nix/store/kcgqglb4iax0zh5jlrxmjdik93wlgsrq-openssl-3.4.1-dev
  /nix/store/qv3mirx87c4r1w9rah4dkqm4g7v9g155-opusfile-0.12
  /nix/store/319hlxdgrsfjbg22cgx18y7was1ghk53-orc-0.4.41
  /nix/store/9m6a4iv2nh6v4aga830r499s4arknsfb-p11-kit-0.25.5
  /nix/store/z0kbsgnma0mijn5ssqfi3dk9z28bqlwj-pango-1.56.3
  /nix/store/qqpgwzhpakcqaz6fiy95x19iydj471ca-pcsclite-2.3.0-lib
  /nix/store/lwmv9vlbhmnj4bvd7y7bwxnhfbwbwzi6-pipewire-1.4.2
  /nix/store/r7sp55wajh5p7yh2ahgifr1c8jbqjgnl-pixman-0.44.2
  /nix/store/dli16nly2z52s1mi1phbcgmhw7nkq7x6-pkg-config-0.29.2
  /nix/store/2crk9xnq5x9v7yf0r2nwkgj8qsmxr4ly-pkg-config-wrapper-0.29.2
  /nix/store/xam5b9xk11767mz35dc9i5gcmy9ggsaf-popt-1.19
  /nix/store/88ma4lbybcpdg0z8745nw9mvj5anb7mq-protobuf-30.2
  /nix/store/4rybisn8nki56y6jrvwzr85k6c0w14gn-python3-3.12.10-env
  /nix/store/h1fk36kqica8zl4arqbs8mvmfijc44ws-python3.12-tomli-2.2.1
  /nix/store/khb7bg85y4jspv9kr59l9wk1wl5n1cn2-python3.12-tomli-w-1.2.0
  /nix/store/1l2x502h3j9bkp2ln3axm9qp70ibg7a1-qrencode-4.1.1
  /nix/store/s6j4ywm4qgrw77j40gc93prxfpaqzhch-raptor2-2.0.16
  /nix/store/jhrmsi8flvhr1hhcm3gsj3dm2vc9zljs-replace-workspace-values
  /nix/store/z278gk4ih6z5cfid20wkk44lakyzdg9j-rhash-1.4.4
  /nix/store/b51dly9sxcwwcyc6kppjfhxvqgdl3l1n-roc-toolkit-0.4.0
  /nix/store/260rwk4y3xas6y0ppy7xxlrx30y3y31i-rtmpdump-2.6
  /nix/store/b4midn2ppr7jwfs5nvca8wm6b6dl3k4k-rust-bindgen-hook
  /nix/store/2mm3p5wcy1ifrcx5vp3bwsw7a76r77jc-rustc-1.86.0
  /nix/store/9bc93rjal0wmb7cc5j0c94k5dfl2axiz-rustc-wrapper-1.86.0
  /nix/store/bvxyw8dwry4wn56mi4680v6i5l2jq7nl-sbc-2.0
  /nix/store/miwpzj3jqgmiq7l1m4v8kk9p0g710674-sdl2-compat-2.32.56
  /nix/store/lq0kv9jwgypcilcg9k39mz1h4gppr98v-sdl3-3.2.12-lib
  /nix/store/js2ld2r5y0sx7qr4hxij9v10dy8h3ar6-serd-0.32.4
  /nix/store/qsgq1nxqwbf9v8vr6a3x4i0p8lf2ipgl-sord-0.16.18
  /nix/store/wfvdm46bjx9x4a85n66y4z2ccmk0sxgx-soundtouch-2.3.3
  /nix/store/ypqbrp48izfs7vfxs6s0m204cyhxglp2-sox-unstable-2021-05-09-lib
  /nix/store/fsq16n946y4n9gbhda0rn4j4pf2lhkwa-soxr-0.1.3
  /nix/store/6mn2pagm0r2gkygdn7fhvv4cf8m0w585-spandsp-0.0.6
  /nix/store/2irmh7sawmhyir2wd3and0nffmk9ha4l-speex-1.2.1
  /nix/store/543f0m3axalz0p8zj0vj6ar49dmwll9a-speexdsp-1.2.1
  /nix/store/b83kagl3d98zf8dbvh52lw4xg881bhkf-sqlite-3.48.0-bin
  /nix/store/92gwa4j45skp8d096csmnj2a8jcn0q9w-sqlite-3.48.0-dev
  /nix/store/wzlfnbxlx47pngv1rkxhk6kpy6409sh6-sratom-0.6.18
  /nix/store/narkl5czk26prbjc9dmn415cnk6cqis3-srt-1.5.4
  /nix/store/vb1pc1lg0hgscwfmwzvjddajn0p4axmq-svt-av1-2.3.0
  /nix/store/if9z6wmzmb07j63c02mvfkhn1mw1w5p4-systemd-257.5
  /nix/store/ykzprjkb2l61gnlcm368vh8wnj7adwx6-systemd-minimal-257.5
  /nix/store/v03zr9slrp64psxlpwh7gn0m5gcdglwm-systemd-minimal-libs-257.5
  /nix/store/rxvk55fcps3cahk1phzrywh6srg7hxkp-tinysparql-3.9.2
  /nix/store/a885zzx9s5y8dxbfvahwdcwcx6pdzm9q-tpm2-tss-4.1.3
  /nix/store/9rh5ixy3spxnd50v30kiarca1iwyl40b-tremor-unstable-2018-03-16
  /nix/store/8y5hcryppj548yfx6akiw93qrw8zv6js-unbound-1.23.0-lib
  /nix/store/675r4l9rpmaxdanw0i48z4n7gzchngv7-util-linux-minimal-2.41-login
  /nix/store/agpxymqp96k4bksyz3bbzr5y8jgykf4p-util-linux-minimal-2.41-mount
  /nix/store/jws80m7djgv03chq0ylw7vmv3vqsbvgg-util-linux-minimal-2.41-swap
  /nix/store/y3909870y6w2bv1alrrnbz9c4gws4dvi-v4l-utils-1.24.1
  /nix/store/gyf8x1fx2k70dbb5njlvhpbjnbq49qr2-version-check-hook
  /nix/store/lxanaaigmzaqmzsbwvch45v7r2qkp13h-vid.stab-unstable-2022-05-30
  /nix/store/z7gky48y68y634xbf9v5grafpdbwcbkp-vo-aacenc-0.1.3
  /nix/store/68z67micavkw4l1swqdcias3n0a6r06q-vulkan-headers-1.4.313.0
  /nix/store/nszik1q8ffmvsqk54kbc75dwyxwvi2nm-vulkan-loader-1.4.313.0
  /nix/store/9gx4mgww5jyavi1yg7liddz6g63jw0fy-wavpack-5.8.1
  /nix/store/mxyi7nahmxs41d2xnyfx9kvanqh3p706-wayland-1.23.1
  /nix/store/17mijr1mvgcz2mh22rs7h8qmipwf3m7w-wayland-1.23.1-dev
  /nix/store/iaqz4jg4chdvlya4r1gammkpqim0wz6l-webrtc-audio-processing-1.3
  /nix/store/sa0kfznpjgvczz99x1m5wzv7xywf19h3-wildmidi-0.4.6
  /nix/store/qqn5rvlbm3yjr95ivfpp6kifxm5vbr19-wildmidi.cfg
  /nix/store/5fx4chj4szn7sk14qfcd715nmcy4slq5-writable-tmpdir-as-home-hook
  /nix/store/p863jdr1qvhg4v94ww5vc46vxllzwh3g-x264-0-unstable-2025-01-03-lib
  /nix/store/mlzs57p5ix6x8rvx8khmp3cg1fm4qjv0-x265-4.1
  /nix/store/6fq80h0myz0nc01425zm9hrfcl2p5hd7-xkeyboard-config-2.44
  /nix/store/18w6fpxmn5px02bpfgk702bs9k7yj5ml-xorgproto-2024.1
  /nix/store/5yvb9czd5shy909sxbl8gfb0kvxgh34w-xvidcore-1.3.7
  /nix/store/h8vdwxm4k4zzcv1n9hynhaib9b4fzcpn-zenity-4.1.90
  /nix/store/xjiccyll43sqn7py7akssksy5vgi2nxl-zimg-3.0.5
  /nix/store/4y6llvgjabvnf628kvyqzcc3rfkij743-zix-0.4.2
  /nix/store/l9xn7mbn0wh0z7swfcfj1n56byvcrisw-zstd-1.5.7-bin
  /nix/store/x10zhllc0rhk1s1mhjvsrzvbg55802gj-zstd-1.5.7-dev
  /nix/store/lra99gyxrbx1mnf13fppjk6apxy40g48-zvbi-0.2.44
  /nix/store/njay50c73x5jpdr2csr6gk2vs384ccbj-zxing-cpp-2.3.0
copying path '/nix/store/s0k9h86j118dhmqmllagpfgajvr6s0j7-cargo-install-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/jqylc2kk8vrf6pxzi5v0lvj7yx9mj05c-copy-desktop-items-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/gyf8x1fx2k70dbb5njlvhpbjnbq49qr2-version-check-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/5fx4chj4szn7sk14qfcd715nmcy4slq5-writable-tmpdir-as-home-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/innps8d9bl9jikd3nsq8bd5irgrlay6f-curl-8.13.0-man' from 'https://cache.nixos.org'...
copying path '/nix/store/18w6fpxmn5px02bpfgk702bs9k7yj5ml-xorgproto-2024.1' from 'https://cache.nixos.org'...
copying path '/nix/store/c1irmqm5i4cxizcajp85ybdz03q5ms02-alsa-topology-conf-1.2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/j10hpdz3nmw9dw20hhk63avjlq624qv1-cargo-about-0.7.1' from 'https://cache.nixos.org'...
copying path '/nix/store/vdd44m188lf8qcrxqqblc7zgafm2ac7k-cargo-auditable-0.6.5' from 'https://cache.nixos.org'...
copying path '/nix/store/npjxl62jz215lkmwv9x22ydgm82gfkny-cargo-build-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/7cayx6mq93wgigqg9khwzqpd20v39399-cargo-setup-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/w422kcdkrfmzzi5qs0h81v36mri7z4cy-cargo-check-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/xcvj6pb5s4as0ar3nr4r03q0s5wiwwk5-curl-8.13.0' from 'https://cache.nixos.org'...
copying path '/nix/store/zh5iazbs69x4irfdml5fzbh9nm05spgb-dejavu-fonts-minimal-2.37' from 'https://cache.nixos.org'...
copying path '/nix/store/9012qqpjaa0j66lxv94j51z4xhnmqq5a-envsubst-1.4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/g2wldnpvavp82ay1prnz5aqyz8wci67k-ffmpeg-6.1.2-data' from 'https://cache.nixos.org'...
copying path '/nix/store/35i2ci5079j5bbr140ygzk3vp486lm4x-compiler-rt-libc-19.1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/afacgi173j35xdc3rih1i2iadx8k68vr-abseil-cpp-20250127.1' from 'https://cache.nixos.org'...
copying path '/nix/store/mzvz45f54a0r0zjjygvlzn6pidfkkwj3-audit-4.0.3-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/6xdqw12jqln2zsbylw1jvcyazblfsrx4-bzip2-1.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/vablpmnc13sysqka9m8r2v5yjyfzk888-c-ares-1.34.5' from 'https://cache.nixos.org'...
copying path '/nix/store/pm50n7ch2c04l874m7qjl70sbj0gls56-cdparanoia-III-10.2' from 'https://cache.nixos.org'...
copying path '/nix/store/a7h3ly9qzh8wk1vsycpdk69xp82dl5ry-cracklib-2.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/lh9n7inj7r4vvd9xjpa69fim46fi3wg7-brotli-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/s2np0ri22gq9pq0fnv3yqjsbsbmw16xi-curl-8.13.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/w762xfdg6qkyamncs8s33m182n45nmma-dav1d-1.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/fm2ky0fkkkici6zpf2s41c1lvkcpfbm5-db-4.8.30' from 'https://cache.nixos.org'...
copying path '/nix/store/5hbyyvbbf8z6944zx84ikmjkqm7ybdyy-cjson-1.7.18' from 'https://cache.nixos.org'...
copying path '/nix/store/qxk9122p34qwivq20k154jflwxjjjxb3-dns-root-data-2025-04-14' from 'https://cache.nixos.org'...
copying path '/nix/store/6vzvb0azj38sm867w7mykm9kbv7wcwpv-ell-0.76' from 'https://cache.nixos.org'...
copying path '/nix/store/bnk45bnrnw86w3mb6rf6jm13p5iiy85m-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/9cvgcm5qakb59w7i1xzvha9wfv9jypk4-faad2-2.11.2' from 'https://cache.nixos.org'...
copying path '/nix/store/gqz467fcysjz0jvcwi31g8cwlxj8hs53-ffmpeg-headless-7.1.1-data' from 'https://cache.nixos.org'...
copying path '/nix/store/4hx2vbdlj7a3abcxgbhpbirhlm1qsbs3-fdk-aac-2.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/rcx9fh727m9g5pjnzq7i8jam16f45m4n-fftw-single-3.3.10' from 'https://cache.nixos.org'...
copying path '/nix/store/rrnlyc5y7gd5b0f91a89vbw1flhnlm73-file-5.46' from 'https://cache.nixos.org'...
copying path '/nix/store/dyqmjp3wzcxrwlqhzlzvlw12jir1snlh-binutils-wrapper-2.44' from 'https://cache.nixos.org'...
copying path '/nix/store/slqvy0fgnwmvaq3bxmrvqclph8x909i2-brotli-1.1.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/md2xby1crkqali9yg9gjaqjqkjvis4vb-find-xml-catalogs-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/2vblnr4y360zh27ys3lm7a6z61xagvy0-freepats-20060219' from 'https://cache.nixos.org'...
copying path '/nix/store/izcym87m13m4nhjbxr2b2fp0r6wpl1s6-fontconfig-2.16.0' from 'https://cache.nixos.org'...
copying path '/nix/store/719j8zd8g3pa5605b7a6w5csln323b1x-fribidi-1.0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/ph1q60p3cg4pbvqypk2j89x27408kh07-game-music-emu-0.6.3' from 'https://cache.nixos.org'...
copying path '/nix/store/if83fp73ln7ksdnp1wkywvyv53b6fw3f-glibc-2.40-66-getent' from 'https://cache.nixos.org'...
copying path '/nix/store/d9x4blp2xwsbamz8az3c54x7la08j6ln-giflib-5.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/kxhsmlrscry4pvbpwkbbbxsksmzg0gp0-gmp-with-cxx-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/cab2yvnph1hfym998vdq0q4nr9zfndrs-gnum4-1.4.19' from 'https://cache.nixos.org'...
copying path '/nix/store/088li1j480s9yv1736wiz7a26bxi405w-graphite2-1.3.14' from 'https://cache.nixos.org'...
copying path '/nix/store/qs0qccw02m0jmf8m1i6f274v3cyni56z-gsettings-desktop-schemas-48.0' from 'https://cache.nixos.org'...
copying path '/nix/store/7l2ghfijr7mxbl85m374d6qc8v87b1hp-gsm-1.0.22' from 'https://cache.nixos.org'...
copying path '/nix/store/gk6r0f2h1bm0x058ai998ssg0jqhvmvi-hwdata-0.393' from 'https://cache.nixos.org'...
copying path '/nix/store/dvhx24q4icrig4q1v1lp7kzi3izd5jmb-icu4c-76.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qnsa8698xsjgfnxs887vgklch4c5kd19-imath-3.1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/j2v7jjnczkj7ra7jsgq6kv3242a1l52x-getent-glibc-2.40-66' from 'https://cache.nixos.org'...
copying path '/nix/store/hkffz40aq628i6y26h5yk74xpvys8kqi-iso-codes-4.17.0' from 'https://cache.nixos.org'...
copying path '/nix/store/677sx4qrmnmgk83ynn0sw8hqgh439g6b-json-c-0.18' from 'https://cache.nixos.org'...
copying path '/nix/store/4f7ssdb8qgaajl4pr1s1p77r51qsrb8y-kexec-tools-2.0.29' from 'https://cache.nixos.org'...
copying path '/nix/store/qvyvscqgr6vyqvmjdgxqa521myv5db0p-kmod-31' from 'https://cache.nixos.org'...
copying path '/nix/store/89bxhx3rhk6r4d5fvwaysrykpmvmgcnm-kmod-31-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/f79xnq8s8gia0iv9j8mcbl01d3yziysh-lame-3.100-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/5bv87rx47nch8cxjv95b4d40llzdrnx4-lcevcdec-3.3.5-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/bqpjpzxr0x2pdgxydxp3zh7npkx77nlf-lcms2-2.17' from 'https://cache.nixos.org'...
copying path '/nix/store/s7qw9f49aadp4rnhxi4wn3dx3n7hqqcp-ldacBT-2.0.2.3' from 'https://cache.nixos.org'...
copying path '/nix/store/jgxvk139zdfxi1wgdi9pjj1yhhgwvrff-lerc-4.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/cly4pxh7avd579girjmpxmx8z6ad4dyp-elfutils-0.192' from 'https://cache.nixos.org'...
copying path '/nix/store/psjc7gv2314bxncywpvsg76gvbk2dn00-libXau-1.0.12' from 'https://cache.nixos.org'...
copying path '/nix/store/hx0kbryivbs7qccnvpmr17y6x818dhxc-libXdmcp-1.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/1rlljm73ch98b2q9qqk8g0vhv2n9mya8-libapparmor-4.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bh1hxs692a2fv806wkiprig10j5znd7c-libcap-2.75-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/dfznrcrr2raj9x4bdysvs896jfnx84ih-libcbor-0.12.0' from 'https://cache.nixos.org'...
copying path '/nix/store/rk47wlzy954vvjx5r6lxg4rjhkmyh9lx-libconfig-1.8' from 'https://cache.nixos.org'...
copying path '/nix/store/25lsw5g39a1ihqxssp83sg6w9sd5pj27-alsa-ucm-conf-1.2.12' from 'https://cache.nixos.org'...
copying path '/nix/store/c8kiixj94bir98v5lryvy9llm5yni20c-libdaemon-0.14' from 'https://cache.nixos.org'...
copying path '/nix/store/v0xwxrp2q9dlb6rr7w3dcwy1pzqbd9y2-libXau-1.0.12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/w53vh0qqs6l2xm4saglkxaj97gi50nr5-libdatrie-2019-12-20-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/wp7w7m8x7z8h8wvh07zhddmjljnvv6m3-libde265-1.0.15' from 'https://cache.nixos.org'...
copying path '/nix/store/n6xdmll2pbibh3kpqf58f4ix0l73bfc2-libdvdcss-1.4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/amy9kqbm05wv18z5z66a3kprc2ccp390-libdeflate-1.23' from 'https://cache.nixos.org'...
copying path '/nix/store/cyrnxyr78yl1jrkf0qk2bs53hj107cfc-libebur128-1.2.6' from 'https://cache.nixos.org'...
copying path '/nix/store/xs1qm9vidbfn1932z9csmnwdkrx4lch6-libedit-20240808-3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ykwb7dbf3ac6p2jylcp8y2hcxhpy0dz1-libev-4.33' from 'https://cache.nixos.org'...
copying path '/nix/store/yai7mpy5d4rw0jvflyxdf0vzjkiqxhv6-libevent-2.1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/1idcq2s5rkys87zkv5g1jm7yn6f2267x-libfreeaptx-0.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/qgg0yr8c72dsflzldy6i14shs7mq59n9-libgit2-1.9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/9z7wv6k9i38k83xpbgqcapaxhdkbaqhz-libgpg-error-1.51' from 'https://cache.nixos.org'...
copying path '/nix/store/4z2vr22ql2r79hhic6swnaryhyhvcjih-libidn2-2.3.8-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/9f6bvnw1hxy79shw6lva854ck3cmi43j-libjpeg-turbo-3.0.4' from 'https://cache.nixos.org'...
copying path '/nix/store/ga3fl237jfhgqjzx6fkzvq9h350pwb9i-libdvdread-6.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/laphpyfzi0i4ghpkvqa4ci91va68gzmf-krb5-1.21.3' from 'https://cache.nixos.org'...
copying path '/nix/store/9a0x7dfw9z3mdhs7d04j9am01l48cg6i-liblc3-1.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/63wh2940j5xzg3is48yb0wnsjdgx4jkj-libmad-0.15.1b' from 'https://cache.nixos.org'...
copying path '/nix/store/2m0s7qxq2kgclyh6cfbflpxm65aga2h4-libidn2-2.3.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9hbdbr5hikxjb16ir40w2v24gbivv22x-libmnl-1.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/0sz7k27p3x71g7yjlw4qbhq07b8i201z-libmodplug-0.8.9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mbdr881a90ag5bb3471vnpzyf51yw2ar-libmpg123-1.32.10' from 'https://cache.nixos.org'...
copying path '/nix/store/qxn2flhyr53pzfzv1qbn0jj1lyps6hz3-libmysofa-1.3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/cljw9js5gqinw04vrq8ly4zdp62jy2jp-libdvdnav-6.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ygz5dcpzd7qkw44wpbd65rl6amwpxp5f-libnfnetlink-1.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/rmrbzp98xrk54pdlm7cxhayj4344zw6h-libassuan-3.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/0dqmgjr0jsc2s75sbgdvkk7d08zx5g61-libgcrypt-1.10.3-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/635dz3p1afjwym9snp2r9hm0vaznwngy-libnl-3.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ap1g7dnwz1pyinx0wlj0m0z9ypzl7pyw-alsa-lib-1.2.13' from 'https://cache.nixos.org'...
copying path '/nix/store/f7y5q4jwja2z3i5zlylgbv5av6839a54-libnftnl-1.2.9' from 'https://cache.nixos.org'...
copying path '/nix/store/7f3nwfvk0f32663rz1xn38cbsl66idx2-libbpf-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/aix0mx0wd4d7gyygk5m1wpg121c0m400-libopus-1.5.2' from 'https://cache.nixos.org'...
copying path '/nix/store/rpbms0pbffhkaig1xqcgvxkypflhj2jb-libogg-1.3.5' from 'https://cache.nixos.org'...
copying path '/nix/store/6wrjb93m2arv7adx6k2x9nlb0y7rmgpi-libnetfilter_conntrack-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/h2qqhk3rrmb3ygbrvh062p0h7amk132x-libpciaccess-0.18.1' from 'https://cache.nixos.org'...
copying path '/nix/store/y3x4m9wy3a731ibvgvs194j10znc392m-libpng-apng-1.6.46' from 'https://cache.nixos.org'...
copying path '/nix/store/lchvccw6zl1z1wmhqayixcjcqyhqvyj7-krb5-1.21.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8mlcjg5js2r0zrpdjlfaxax6hyvppgz5-libpsl-0.21.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/d3lvh1ww8218pn34lp1d927pmlbkdg43-flac-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/6fzp7q87m73y7f5w8av1iqdxs07pjzfd-celt-0.11.3' from 'https://cache.nixos.org'...
copying path '/nix/store/c61m7nxa6qcv43wk044fr6b3lyg2bw3b-libdrm-2.4.124' from 'https://cache.nixos.org'...
copying path '/nix/store/y8x3xiyviy2wng4l6d2d8rbakkaccks2-libraw1394-2.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/3igx4rbhj46amxnj3dv7lhzzdz7z4133-libgit2-1.9.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7ibv777qhgbir2h4ivsvr40699jblvkk-libsamplerate-0.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/5i64l61if26whc3r9lzq6ycxpd2xnlgm-freetype-2.13.3' from 'https://cache.nixos.org'...
copying path '/nix/store/hf1pr8lp8m29zb03fwp7kwp8j1xg3wln-libpng-apng-1.6.46-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/czr12n94hn0rp4nlhsznv6im1gv8fsfh-compiler-rt-libc-19.1.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ybd0aamz6dwc51x1ab62b7qycccqb0z0-libselinux-3.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/9fxx81gwkaqnx996ncl6h894pmx5xfka-libsigc++-2.12.1' from 'https://cache.nixos.org'...
copying path '/nix/store/zs27pzb53frw2az8rmjd05292xcvaqd4-libsrtp-2.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/nkzyy4airm4mpaag74m5dppgb70c1jjj-alsa-lib-1.2.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1r4qwdkxwc1r3n0bij0sq9q4nvfraw6i-libpcap-1.10.5' from 'https://cache.nixos.org'...
copying path '/nix/store/qycwnirvya50qdxf8gnfwjhvy5y2v427-libavc1394-0.5.4' from 'https://cache.nixos.org'...
copying path '/nix/store/n4zx8x0yl6z1cz5shj920byjr0affqv5-libdc1394-2.2.7' from 'https://cache.nixos.org'...
copying path '/nix/store/mvg9jgfxnzjyhifvp4f7dhmqycfli7pr-libiec61883-1.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/v0azbq4cxdzxf7blz22mfm2k5sx2g4sf-libdrm-2.4.124-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/zf61wng66ik05clni78571wfmfp5kqzq-libtasn1-4.20.0' from 'https://cache.nixos.org'...
copying path '/nix/store/1dfza66d7rl5k40d9590y7xyqq0a0s29-libssh-0.11.1' from 'https://cache.nixos.org'...
copying path '/nix/store/z53ai32niqhghbqschnlvii5pmgg2gcx-libthai-0.1.29' from 'https://cache.nixos.org'...
copying path '/nix/store/cf0nsczasbwvgzpykkjq2pb5hbfnw5qa-libtheora-1.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bmckdjhp1cn78n4md1m55zglpqxwijj3-libtpms-0.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/np37flx1k0dj0j0xgxzkxs069sb5h4k3-libtool-2.5.4-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/z9jjhvab93n3gm6v1zfv5y6hdh3sw45c-libunwind-1.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/9mcjnb75xq17mvr8ikm3sg5yhx6ga62r-libuv-1.50.0' from 'https://cache.nixos.org'...
copying path '/nix/store/fibj12j0r6g9z2q96hyqxn5l8g92p60d-libva-minimal-2.22.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bkpj51fz88rbyjd60i6lrp0xdax1b24g-glib-2.84.1' from 'https://cache.nixos.org'...
copying path '/nix/store/sh1rrkag3x04p0gs80723iwfdwlysxf8-libvmaf-3.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/p26jsms1mjfyhf43mwh7w0nxh8k77593-libvpx-1.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/fxppsvpmpgmzmbafmsmj17q3wzwd4wkc-libvorbis-1.3.7' from 'https://cache.nixos.org'...
copying path '/nix/store/dz164bfchzbb6k7ilm6h2r2afcv03fn6-libdrm-2.4.124-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wxkbp7kwvpxvjh28rigmf6lfq64zlsyj-iptables-1.8.11' from 'https://cache.nixos.org'...
copying path '/nix/store/zr0hlr1hybxs08j44l38b8na1m8xpkms-libwebp-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qn01pv62sbpzbsy0a6m0q23syrmkk3bv-libxcb-1.17.0' from 'https://cache.nixos.org'...
copying path '/nix/store/0jwivz9p3yz44q2ifz3ymjlx4hlgj9pr-libuv-1.50.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ldn53xpxivf489d7z673c95fkihs5l8r-fontconfig-2.16.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/4cfzs10xfawx5c2xrgywgm4zlgkjzfbn-freetype-2.13.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pdnqlnvxiq1926kqjzxjln4d3147z54w-libxml2-2.13.8-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/74is8yi7sy8q58xg806fy0ja99fswjva-libxslt-1.1.43' from 'https://cache.nixos.org'...
copying path '/nix/store/cyayc07z8d9h6i5ndadbljwlc9wcrf0k-libyaml-0.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/vrdwlbzr74ibnzcli2yl1nxg9jqmr237-linux-pam-1.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/dy53ayxinj39zhlwibxjzpmw93f94w48-llvm-19.1.7-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/51sr6m5fb8fff9vydnz7gkqyl5sjpixl-lz4-1.10.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/jx5nqddj6p5mq60l4a9dykfcp9ffm2lk-libsndfile-1.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/cisb0723v3pgp74f2lj07z5d6w3j77sl-libxml2-2.13.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1g5vdrb1dldnkrdb17nqarm3k9s9gpsz-mbedtls-3.6.3' from 'https://cache.nixos.org'...
copying path '/nix/store/64zabz1hxymxbcvp78hp9kacrygnf9l9-fontconfig-2.16.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/x5f8pgnizdvjjj63ag58166k99b96l6x-libxslt-1.1.43-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/xxwyd4bzivn8pva6jhrwh9jghl8hq0wj-libbluray-1.3.4' from 'https://cache.nixos.org'...
copying path '/nix/store/g09cx1nkihcs4zy897rhcqb1xm9w23pm-neon-0.32.5' from 'https://cache.nixos.org'...
copying path '/nix/store/8dwssymr871fand7a7x75b24hp426khk-mesa-libgbm-25.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/mpvxc1dbpnk74345lk69dw497iqcjvj0-libX11-1.8.12' from 'https://cache.nixos.org'...
copying path '/nix/store/9nn8vbf2n55zkb7dh6ldxckbis3pkh30-libaom-3.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qzk9gj8jdl37xqiccxa98g442byp3rrq-libtiff-4.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bmmmy3sz3fmlxx64rlw1apm7ffywpyap-libpwquality-1.4.5-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/m4yrdwg3zv50mw8hy2zni5dyy7ljlg7j-nettle-3.10.1' from 'https://cache.nixos.org'...
copying path '/nix/store/2l8jg5lpi7084sc1q33jmpd7fph41n2g-libxcb-1.17.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pnc1d1di32vfs0va1s5yf9h29b8rpqp6-fontconfig-2.16.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0kfli36ckiv6b1g51c4xv96gk3ab5rj0-nghttp2-1.65.0' from 'https://cache.nixos.org'...
copying path '/nix/store/wiqqhp9dcjdlpwvn2iirlib33kz6ygqd-libbs2b-3.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/8nh579b2yl3sz2yfwyjc9ksb0jb7kwf5-libxslt-1.1.43-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ci5nyvrii461hnaw267c1zvna0sjfxif-npth-1.8' from 'https://cache.nixos.org'...
copying path '/nix/store/82n465240j5a8ap7c60gqy3a6kwqv1rs-numactl-2.0.18' from 'https://cache.nixos.org'...
copying path '/nix/store/skkz938gl5ns4sjm5b5qi7qbr3zh8m6y-ocl-icd-2.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/llsz130j3a8x78931qs8fz9yjfml7wzc-openexr-3.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/6w3ck27n43ixw4c63v4qvkljwgcncggy-openh264-2.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/s0lj4l5yf8br13hm6qb31a65yysv7dl4-openfec-1.4.2.11' from 'https://cache.nixos.org'...
copying path '/nix/store/pn4js43jj8ag504ib4dyf5vd5ap2ilkg-libwebp-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/2f3bymk7vw0xik1h31i1a66kq0s6fkfz-libXcomposite-0.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/md8kapandyhs7bbw5s782aanw38p2kax-gnupg-2.4.7' from 'https://cache.nixos.org'...
building '/nix/store/3bc9jgmkdfvi0qjwqrz5sqwdiwab8fhr-fonts.conf.drv'...
copying path '/nix/store/gmirqf6vp6rskn2dhfyd7haphy6kjnvk-libXext-1.3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/21aj13sj7jg5ld96s3q7nd40s1iwzfld-libXfixes-6.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/5gk4cmjyygwdgx1my78lrz9w7hvzwwnf-openjpeg-2.5.2' from 'https://cache.nixos.org'...
copying path '/nix/store/pbg3xkihyscyx3978z0pfc0xixb10pf6-libXrender-0.9.12' from 'https://cache.nixos.org'...
copying path '/nix/store/0rq9g4rvssd2ldp9x854h49fn0gb2l43-dconf-0.40.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/cdr8agx3ffy086z30wiysnclrc5m8x69-gdk-pixbuf-2.42.12' from 'https://cache.nixos.org'...
copying path '/nix/store/5k25fa7fwwn1wxzn9hqfry3clidpykfn-glibmm-2.66.8' from 'https://cache.nixos.org'...
copying path '/nix/store/gbmsfq2f8il7bsm9lmkhhmszmvx9s2x7-graphene-1.10.8' from 'https://cache.nixos.org'...
copying path '/nix/store/wj9jfwqw1a5xpksv2ngsbxk5dbp4vimv-gstreamer-1.26.0' from 'https://cache.nixos.org'...
copying path '/nix/store/8bsl1vrab2pwj8ilpzfn2iwzbrps8jgq-harfbuzz-10.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/63aaalw7wxcynbc67r4asc60k7gab056-json-glib-1.10.6' from 'https://cache.nixos.org'...
copying path '/nix/store/pkxrqwd26nqr7gh9d4gi9wf7hj6rk29a-libXcursor-1.2.3' from 'https://cache.nixos.org'...
copying path '/nix/store/zllk6n33p6mx8y9cf4vhs2brcbis3na4-libX11-1.8.12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xv6vh536n6z0b4rapvq1vm9j8hi93w41-libXScrnSaver-1.2.4' from 'https://cache.nixos.org'...
copying path '/nix/store/0k22jqadc3f6nv17myymx0px6k4dsq8q-libXdamage-1.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/ky5yyp5zxkaxg4pk55xwm0ga53av3n4j-libXext-1.3.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gs6syc444yjbg5ivf36sn535chg6mkrx-libXft-2.3.9' from 'https://cache.nixos.org'...
copying path '/nix/store/4sfqx63v2k8argz2wmnbspr0rh49y1c1-libXi-1.8.2' from 'https://cache.nixos.org'...
copying path '/nix/store/argsq168sn1bzp81indp4hijx0zmlm7n-libXinerama-1.1.5' from 'https://cache.nixos.org'...
/nix/store/izcym87m13m4nhjbxr2b2fp0r6wpl1s6-fontconfig-2.16.0/etc/fonts/fonts.conf:2: warning: failed to load external entity "urn:fontconfig:fonts.dtd"
<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
                                                       ^
copying path '/nix/store/z88avybj8n2svi9wv1hl937k2k3mbc2d-libglvnd-1.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/pvbpklrd1b25sqk93bd6cya8ypwy7p3q-libXv-1.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/4gpcjabgkawrbk4h1a52a29jixxx5lph-librist-0.2.11' from 'https://cache.nixos.org'...
copying path '/nix/store/i5wdajsqv91yryf7l8gvv3w8p5y5apzq-libsoup-3.6.5' from 'https://cache.nixos.org'...
copying path '/nix/store/bscxcrfyslqkahry2km3msyh1plxlmjr-libical-3.0.20' from 'https://cache.nixos.org'...
copying path '/nix/store/0jiignrsjnmzagq2mjd0mjqmjrm2r0rg-libXrandr-1.5.4' from 'https://cache.nixos.org'...
copying path '/nix/store/kbaqlf7dsv68flz0ay0xjhr9i6y5g1y4-libvdpau-1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/ji2rn7jyzy3dxw0m4pd0zj6xwdsjzzyf-libxmlb-0.3.22-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/wfnng8narjv6hvgs4xzrp7aabkq3imxz-lttng-ust-2.13.8' from 'https://cache.nixos.org'...
copying path '/nix/store/j48pmz97gkr8ki3b8i2xcnrr0kdxz91g-libXtst-1.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/hybw3vnacqmm68fskbcchrbmj0h4ffv2-nghttp2-1.65.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/m23gpi9cynvfxvf0r8kjirxajljvb0j8-libxml++-3.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/rjzx8v679rwd6dsb6s08iy3j2rrax72s-openssl-3.4.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/qv3mirx87c4r1w9rah4dkqm4g7v9g155-opusfile-0.12' from 'https://cache.nixos.org'...
copying path '/nix/store/319hlxdgrsfjbg22cgx18y7was1ghk53-orc-0.4.41' from 'https://cache.nixos.org'...
copying path '/nix/store/9m6a4iv2nh6v4aga830r499s4arknsfb-p11-kit-0.25.5' from 'https://cache.nixos.org'...
copying path '/nix/store/ncycf7gvvq2im86r5k1cklfk2r03mzha-libass-0.17.3' from 'https://cache.nixos.org'...
copying path '/nix/store/qqpgwzhpakcqaz6fiy95x19iydj471ca-pcsclite-2.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/r7sp55wajh5p7yh2ahgifr1c8jbqjgnl-pixman-0.44.2' from 'https://cache.nixos.org'...
copying path '/nix/store/dli16nly2z52s1mi1phbcgmhw7nkq7x6-pkg-config-0.29.2' from 'https://cache.nixos.org'...
copying path '/nix/store/n4h6spcy5zwqfxzp5qazxibp0vlbbmph-libepoxy-1.5.10' from 'https://cache.nixos.org'...
copying path '/nix/store/y0c6p6cxq0nyh09lw0lpwps5i3dn1v6n-libglvnd-1.7.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/xam5b9xk11767mz35dc9i5gcmy9ggsaf-popt-1.19' from 'https://cache.nixos.org'...
copying path '/nix/store/jlknrb654jjniyxhpyz3jsvw4z4g1bpr-gssdp-1.6.3' from 'https://cache.nixos.org'...
copying path '/nix/store/88ma4lbybcpdg0z8745nw9mvj5anb7mq-protobuf-30.2' from 'https://cache.nixos.org'...
copying path '/nix/store/h1fk36kqica8zl4arqbs8mvmfijc44ws-python3.12-tomli-2.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/khb7bg85y4jspv9kr59l9wk1wl5n1cn2-python3.12-tomli-w-1.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/79nzm66wgab0py4bilklw9qaf3ss3y5w-ffado-2.4.9' from 'https://cache.nixos.org'...
copying path '/nix/store/1l2x502h3j9bkp2ln3axm9qp70ibg7a1-qrencode-4.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/s6j4ywm4qgrw77j40gc93prxfpaqzhch-raptor2-2.0.16' from 'https://cache.nixos.org'...
copying path '/nix/store/kcgqglb4iax0zh5jlrxmjdik93wlgsrq-openssl-3.4.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/z278gk4ih6z5cfid20wkk44lakyzdg9j-rhash-1.4.4' from 'https://cache.nixos.org'...
copying path '/nix/store/z64nsqwjy09lpp0k5fiyzivnbnzp0kfk-libdv-1.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/260rwk4y3xas6y0ppy7xxlrx30y3y31i-rtmpdump-2.6' from 'https://cache.nixos.org'...
copying path '/nix/store/d35avpzavx04yjsvdldc7x2fkk1mpvjx-gupnp-1.6.8' from 'https://cache.nixos.org'...
copying path '/nix/store/2crk9xnq5x9v7yf0r2nwkgj8qsmxr4ly-pkg-config-wrapper-0.29.2' from 'https://cache.nixos.org'...
copying path '/nix/store/bvxyw8dwry4wn56mi4680v6i5l2jq7nl-sbc-2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/41qbms27n02859ja4sc7wsd9mfp3ward-cairo-1.18.2' from 'https://cache.nixos.org'...
copying path '/nix/store/4rybisn8nki56y6jrvwzr85k6c0w14gn-python3-3.12.10-env' from 'https://cache.nixos.org'...
copying path '/nix/store/js2ld2r5y0sx7qr4hxij9v10dy8h3ar6-serd-0.32.4' from 'https://cache.nixos.org'...
copying path '/nix/store/wfvdm46bjx9x4a85n66y4z2ccmk0sxgx-soundtouch-2.3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/fsq16n946y4n9gbhda0rn4j4pf2lhkwa-soxr-0.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/2d5rksfil6h3hk1ry0cxcqb4x3pfk7r0-mjpegtools-2.2.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/6mn2pagm0r2gkygdn7fhvv4cf8m0w585-spandsp-0.0.6' from 'https://cache.nixos.org'...
copying path '/nix/store/2irmh7sawmhyir2wd3and0nffmk9ha4l-speex-1.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/543f0m3axalz0p8zj0vj6ar49dmwll9a-speexdsp-1.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/b83kagl3d98zf8dbvh52lw4xg881bhkf-sqlite-3.48.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6' from 'https://cache.nixos.org'...
copying path '/nix/store/sja7lg2i884a53399wl0zb2vp2cfksvs-lrdf-0.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/jhrmsi8flvhr1hhcm3gsj3dm2vc9zljs-replace-workspace-values' from 'https://cache.nixos.org'...
copying path '/nix/store/narkl5czk26prbjc9dmn415cnk6cqis3-srt-1.5.4' from 'https://cache.nixos.org'...
copying path '/nix/store/v7qzh3j7vzasgwmc3m7gnpabbdx324vp-gupnp-igd-1.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vb1pc1lg0hgscwfmwzvjddajn0p4axmq-svt-av1-2.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/v03zr9slrp64psxlpwh7gn0m5gcdglwm-systemd-minimal-libs-257.5' from 'https://cache.nixos.org'...
copying path '/nix/store/a885zzx9s5y8dxbfvahwdcwcx6pdzm9q-tpm2-tss-4.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/9rh5ixy3spxnd50v30kiarca1iwyl40b-tremor-unstable-2018-03-16' from 'https://cache.nixos.org'...
copying path '/nix/store/8y5hcryppj548yfx6akiw93qrw8zv6js-unbound-1.23.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/1nygjgimkj4wnmydzd6brsw6m0rd7gmx-libssh2-1.11.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/675r4l9rpmaxdanw0i48z4n7gzchngv7-util-linux-minimal-2.41-login' from 'https://cache.nixos.org'...
copying path '/nix/store/agpxymqp96k4bksyz3bbzr5y8jgykf4p-util-linux-minimal-2.41-mount' from 'https://cache.nixos.org'...
copying path '/nix/store/jws80m7djgv03chq0ylw7vmv3vqsbvgg-util-linux-minimal-2.41-swap' from 'https://cache.nixos.org'...
copying path '/nix/store/ww46smb34iqki9rinq8q6dr1kjg2fgjw-gobject-introspection-1.84.0' from 'https://cache.nixos.org'...
copying path '/nix/store/z0kbsgnma0mijn5ssqfi3dk9z28bqlwj-pango-1.56.3' from 'https://cache.nixos.org'...
copying path '/nix/store/92gwa4j45skp8d096csmnj2a8jcn0q9w-sqlite-3.48.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lxanaaigmzaqmzsbwvch45v7r2qkp13h-vid.stab-unstable-2022-05-30' from 'https://cache.nixos.org'...
copying path '/nix/store/z7gky48y68y634xbf9v5grafpdbwcbkp-vo-aacenc-0.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/68z67micavkw4l1swqdcias3n0a6r06q-vulkan-headers-1.4.313.0' from 'https://cache.nixos.org'...
copying path '/nix/store/nszik1q8ffmvsqk54kbc75dwyxwvi2nm-vulkan-loader-1.4.313.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mxyi7nahmxs41d2xnyfx9kvanqh3p706-wayland-1.23.1' from 'https://cache.nixos.org'...
copying path '/nix/store/9gx4mgww5jyavi1yg7liddz6g63jw0fy-wavpack-5.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/iaqz4jg4chdvlya4r1gammkpqim0wz6l-webrtc-audio-processing-1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/c8jxsih8yy2rnncdmx2hyraizf689nvp-nodejs-22.14.0' from 'https://cache.nixos.org'...
copying path '/nix/store/p863jdr1qvhg4v94ww5vc46vxllzwh3g-x264-0-unstable-2025-01-03-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/yba197xwc8vvxv9wmcrs9bngmmgp5njb-gnutls-3.8.9' from 'https://cache.nixos.org'...
copying path '/nix/store/14spdmgq38vmzywkkm65s65ab6923y6p-librsvg-2.60.0' from 'https://cache.nixos.org'...
copying path '/nix/store/jfacyx0br8alwai2982xmql7w97nfj2g-libajantv2-17.1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/5f0bv68v1sjrp4pnr8c6p7k04271659w-libfido2-1.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/nvvv56fq63jp2cafzx6f0m2klg3syl54-gst-plugins-base-1.26.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qszf9cs9f6fg8h8m7whqpkd2w5s39n7r-libgudev-238' from 'https://cache.nixos.org'...
copying path '/nix/store/35xmqp60ffcgalv3vqrfdfd5g0n7bwi0-libusb-1.0.28' from 'https://cache.nixos.org'...
copying path '/nix/store/nqn4skd44xvzjgyn7zzzb2n7rykwkqjj-libva-2.22.0' from 'https://cache.nixos.org'...
copying path '/nix/store/2pvhq9kgqh5669qj6805vpasngivad8h-lvm2-2.03.31-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/y3909870y6w2bv1alrrnbz9c4gws4dvi-v4l-utils-1.24.1' from 'https://cache.nixos.org'...
copying path '/nix/store/17mijr1mvgcz2mh22rs7h8qmipwf3m7w-wayland-1.23.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1dxfw2zshri809ddyfqllvff3cfj96ma-libmicrohttpd-1.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/c9z6fivqxmfg2zy7kkwzv5hcbkh835hk-libnice-0.1.22' from 'https://cache.nixos.org'...
copying path '/nix/store/qqn5rvlbm3yjr95ivfpp6kifxm5vbr19-wildmidi.cfg' from 'https://cache.nixos.org'...
copying path '/nix/store/mlzs57p5ix6x8rvx8khmp3cg1fm4qjv0-x265-4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/6fq80h0myz0nc01425zm9hrfcl2p5hd7-xkeyboard-config-2.44' from 'https://cache.nixos.org'...
copying path '/nix/store/5yvb9czd5shy909sxbl8gfb0kvxgh34w-xvidcore-1.3.7' from 'https://cache.nixos.org'...
copying path '/nix/store/xjiccyll43sqn7py7akssksy5vgi2nxl-zimg-3.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/sa0kfznpjgvczz99x1m5wzv7xywf19h3-wildmidi-0.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/m4w8d2h3v76anng7s9cv9c1iq9w6y2jj-cryptsetup-2.7.5' from 'https://cache.nixos.org'...
copying path '/nix/store/4y6llvgjabvnf628kvyqzcc3rfkij743-zix-0.4.2' from 'https://cache.nixos.org'...
copying path '/nix/store/l9xn7mbn0wh0z7swfcfj1n56byvcrisw-zstd-1.5.7-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/lra99gyxrbx1mnf13fppjk6apxy40g48-zvbi-0.2.44' from 'https://cache.nixos.org'...
copying path '/nix/store/njay50c73x5jpdr2csr6gk2vs384ccbj-zxing-cpp-2.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9r81a64smasyz3j7x3ah684hyzivmplx-kbd-2.7.1' from 'https://cache.nixos.org'...
copying path '/nix/store/x10zhllc0rhk1s1mhjvsrzvbg55802gj-zstd-1.5.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qsgq1nxqwbf9v8vr6a3x4i0p8lf2ipgl-sord-0.16.18' from 'https://cache.nixos.org'...
copying path '/nix/store/wzlfnbxlx47pngv1rkxhk6kpy6409sh6-sratom-0.6.18' from 'https://cache.nixos.org'...
copying path '/nix/store/nmxr110602fvajr9ax8d65ac1g40vx1a-curl-8.13.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/rns4a879h5yjl966xaql9incazvvk295-lilv-0.24.24' from 'https://cache.nixos.org'...
copying path '/nix/store/4di7f8w515xl6grwv13pk6855awav0b1-libxkbcommon-1.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/if9z6wmzmb07j63c02mvfkhn1mw1w5p4-systemd-257.5' from 'https://cache.nixos.org'...
copying path '/nix/store/ykzprjkb2l61gnlcm368vh8wnj7adwx6-systemd-minimal-257.5' from 'https://cache.nixos.org'...
copying path '/nix/store/7jyyf32al4fm91a2dw6n3d8ykq2jxvxb-libxkbcommon-1.8.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yi0knhi2qccafj49a8yd76rizllzx7bd-dbus-1.14.10-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/s6vh6c23w3f354659gxqvfv5f0pw508n-avahi-0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/967gb9njli7hphz17r79a27dkpw3yv5w-libjack2-1.9.22' from 'https://cache.nixos.org'...
copying path '/nix/store/0yrsbfdkv9an3qqy6z6904s9a1b368rv-bluez-5.80' from 'https://cache.nixos.org'...
copying path '/nix/store/qp2q0kwgv41fz51w0cihqq2wwd5y73zi-libpulseaudio-17.0' from 'https://cache.nixos.org'...
copying path '/nix/store/rxvk55fcps3cahk1phzrywh6srg7hxkp-tinysparql-3.9.2' from 'https://cache.nixos.org'...
copying path '/nix/store/dfrcqkg433x11sx4r27qy8pv0dcq9x2g-cups-2.4.11-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/0ax20wmkb02c4bwgwyb3nvi61picigmq-flite-2.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/23fhd4vg5f9szrvqif56wlsjq4wxjaqa-fluidsynth-2.4.4' from 'https://cache.nixos.org'...
copying path '/nix/store/q0g6jqcdl4dc3yafab8999dnly98mcgf-libao-1.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/sjdhvyipla4cblgk4amgm3bxmj9h1am3-mpg123-1.32.10' from 'https://cache.nixos.org'...
copying path '/nix/store/ypqbrp48izfs7vfxs6s0m204cyhxglp2-sox-unstable-2021-05-09-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/hv90dwq149658prqahwz7mh1b1785ci2-libopenmpt-0.7.13' from 'https://cache.nixos.org'...
copying path '/nix/store/b51dly9sxcwwcyc6kppjfhxvqgdl3l1n-roc-toolkit-0.4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/7rca5ibdkxwb8as8b06dgg3xlh0zf4j3-ffmpeg-headless-7.1.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/jinw68shm2qwaawr42h0b5ysy5vijv9c-at-spi2-core-2.56.2' from 'https://cache.nixos.org'...
copying path '/nix/store/vqwiw1vi39gzq4gbzg4jl7h0h88aw7z4-libcamera-0.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5bg91rn0qq2k5m3pza9knc2jvig2vym3-appstream-1.0.4' from 'https://cache.nixos.org'...
copying path '/nix/store/1sb3n8fv158kkyb85m4z7l8qvmzf5mz2-libcanberra-0.30' from 'https://cache.nixos.org'...
copying path '/nix/store/42dlyn8qbxdp55gxd35xymik0nhy0hdw-gtk+3-3.24.49' from 'https://cache.nixos.org'...
copying path '/nix/store/lwmv9vlbhmnj4bvd7y7bwxnhfbwbwzi6-pipewire-1.4.2' from 'https://cache.nixos.org'...
copying path '/nix/store/m541ynylywagdnz7klvkgh1nn6q6r41k-chromaprint-1.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/24m1ddhd9vc1jbn6n3cwzkvbfxldzlpi-libdbusmenu-gtk3-16.04.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5ax1jpfx16dwhbx3vwvmpzmlwdkypkyd-libdecor-0.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/qqjx1mcqbpjzqbixyrmc0fq3ch7ziv83-ayatana-ido-0.10.4' from 'https://cache.nixos.org'...
copying path '/nix/store/d1cx0l13ndyj6qc550ladvgan61yy0hg-libayatana-indicator-0.9.4' from 'https://cache.nixos.org'...
copying path '/nix/store/pvvb8h6mly3nnjxp0hxk3wdky6l3x05b-libayatana-appindicator-0.5.92' from 'https://cache.nixos.org'...
copying path '/nix/store/0619nymlnbhax0hqjdxl33gxyfvqs9hr-openal-soft-1.24.2' from 'https://cache.nixos.org'...
copying path '/nix/store/jvqk70v5bxknbfmdl3hix2i499n17lzm-gst-plugins-bad-1.26.0' from 'https://cache.nixos.org'...
copying path '/nix/store/c32l5amwpibpjsiymkzysfgxq4r9xi41-gtk4-4.18.5' from 'https://cache.nixos.org'...
copying path '/nix/store/r2rrn87236l1y5n7rgia2fa4f1hwraa2-libadwaita-1.7.2' from 'https://cache.nixos.org'...
copying path '/nix/store/h8vdwxm4k4zzcv1n9hynhaib9b4fzcpn-zenity-4.1.90' from 'https://cache.nixos.org'...
copying path '/nix/store/lq0kv9jwgypcilcg9k39mz1h4gppr98v-sdl3-3.2.12-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/miwpzj3jqgmiq7l1m4v8kk9p0g710674-sdl2-compat-2.32.56' from 'https://cache.nixos.org'...
copying path '/nix/store/siq39qrd2wkqmk5kyg6kys8djr321b5q-ffmpeg-6.1.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/n2gr8pr1ml637wy85i5125b4ws3bsg3v-livekit-libwebrtc-125-unstable-2025-03-24' from 'https://cache.nixos.org'...
copying path '/nix/store/hy83l2hbch0nlllq1fqccm3amn2s5y7z-livekit-libwebrtc-125-unstable-2025-03-24-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4xqa6mk1lllnsprl2swlw94vczzn02y9-clang-19.1.7-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/2mm3p5wcy1ifrcx5vp3bwsw7a76r77jc-rustc-1.86.0' from 'https://cache.nixos.org'...
warning: download buffer is full; consider increasing the 'download-buffer-size' setting
copying path '/nix/store/zmk3gqm6sxgar8b84sz66wbs7kx4v2gi-clang-19.1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/fmysfy9gl5d59yir4fksi29wz10maljg-clang-wrapper-19.1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/b4midn2ppr7jwfs5nvca8wm6b6dl3k4k-rust-bindgen-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/9bc93rjal0wmb7cc5j0c94k5dfl2axiz-rustc-wrapper-1.86.0' from 'https://cache.nixos.org'...
copying path '/nix/store/npqlgsia03kfhv8m9mav6hfnbawpg0yg-cargo-1.86.0' from 'https://cache.nixos.org'...
copying path '/nix/store/r33qrcqw5ckdngikwbb3g4z5809mazqh-auditable-cargo-1.86.0' from 'https://cache.nixos.org'...
building '/nix/store/b66s20lcd8whmhlflvmzblbxw9sv7avd-zed-editor-0.190.6-vendor.drv'...
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/addr2line-0.24.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/adler2-2.0.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aes-0.8.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ahash-0.7.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ahash-0.8.11
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aho-corasick-1.1.3
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/alacritty_terminal-0.25.1-dev
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aliasable-0.1.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aligned-vec-0.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/allocator-api2-0.2.21
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/alsa-0.9.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/alsa-sys-0.3.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ambient-authority-0.0.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ammonia-4.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/android-tzdata-0.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/android_system_properties-0.1.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/anes-0.1.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/anstream-0.6.18
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/anstyle-1.0.10
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/anstyle-parse-0.2.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/anstyle-query-1.1.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/anstyle-wincon-3.0.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/any_vec-0.14.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/anyhow-1.0.98
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/approx-0.5.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/arbitrary-1.4.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/arc-swap-1.7.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/arg_enum_proc_macro-0.3.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/arraydeque-0.5.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/arrayref-0.3.9
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/arrayvec-0.7.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/as-raw-xcb-connection-1.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ascii-1.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ash-0.38.0+1.3.281
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ash-window-0.13.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ashpd-0.11.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-attributes-1.1.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-broadcast-0.7.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-channel-1.9.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-channel-2.3.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-compat-0.2.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-compression-0.4.22
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-dispatcher-0.1.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-executor-1.13.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-fs-2.1.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-global-executor-2.4.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-io-2.4.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-lock-3.4.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-net-2.0.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-pipe-0.1.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-process-2.3.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-recursion-0.3.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-recursion-1.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-signal-0.2.10
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-std-1.13.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-stream-0.3.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-stream-impl-0.3.6
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-stripe-0.40.0
Patching /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-stripe-0.40.0/Cargo.toml
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-tar-0.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-task-4.7.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-trait-0.1.88
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async-tungstenite-0.29.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/async_zip-0.0.17
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/asynchronous-codec-0.7.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/atoi-2.0.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/atomic-0.5.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/atomic-waker-1.1.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/auditable-serde-0.8.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/autocfg-1.4.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/av1-grain-0.2.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/avif-serialize-0.8.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aws-config-1.6.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aws-credential-types-1.2.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aws-lc-rs-1.13.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aws-lc-sys-0.29.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aws-runtime-1.5.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aws-sdk-bedrockruntime-1.82.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aws-sdk-kinesis-1.66.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aws-sdk-s3-1.82.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aws-sdk-sso-1.64.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aws-sdk-ssooidc-1.65.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aws-sdk-sts-1.65.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aws-sigv4-1.3.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aws-smithy-async-1.2.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aws-smithy-checksums-0.63.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aws-smithy-eventstream-0.60.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aws-smithy-http-0.62.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aws-smithy-http-client-1.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aws-smithy-json-0.61.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aws-smithy-observability-0.1.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aws-smithy-query-0.60.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aws-smithy-runtime-1.8.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aws-smithy-runtime-api-1.7.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aws-smithy-types-1.3.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aws-smithy-xml-0.60.9
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/aws-types-1.3.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/axum-0.6.20
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/axum-core-0.3.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/axum-extra-0.4.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/backtrace-0.3.74
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/base16ct-0.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/base64-0.13.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/base64-0.21.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/base64-0.22.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/base64-simd-0.8.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/base64ct-1.7.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/beef-0.5.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/bigdecimal-0.4.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/bincode-1.3.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/bindgen-0.69.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/bindgen-0.70.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/bindgen-0.71.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/bit-set-0.5.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/bit-set-0.8.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/bit-vec-0.6.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/bit-vec-0.8.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/bit_field-0.10.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/bitflags-1.3.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/bitflags-2.9.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/bitstream-io-2.6.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/bitvec-1.0.1
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/blade-graphics-0.6.0
Patching /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/blade-graphics-0.6.0/Cargo.toml
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/blade-macros-0.3.0
Patching /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/blade-macros-0.3.0/Cargo.toml
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/blade-util-0.2.0
Patching /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/blade-util-0.2.0/Cargo.toml
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/blake2-0.10.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/blake3-1.8.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/block-0.1.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/block-buffer-0.10.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/block-padding-0.3.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/block2-0.6.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/blocking-1.6.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/borrow-or-share-0.2.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/borsh-1.5.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/borsh-derive-1.5.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/bstr-1.12.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/built-0.7.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/bumpalo-3.17.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/by_address-1.2.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/bytecheck-0.6.12
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/bytecheck_derive-0.6.12
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/bytecount-0.6.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/bytemuck-1.22.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/bytemuck_derive-1.9.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/byteorder-1.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/byteorder-lite-0.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/bytes-0.4.12
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/bytes-1.10.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/bytes-utils-0.1.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/bzip2-0.4.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/bzip2-sys-0.1.13+1.0.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/calloop-0.13.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/calloop-wayland-source-0.3.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/camino-1.1.9
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cap-fs-ext-3.4.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cap-net-ext-3.4.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cap-primitives-3.4.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cap-rand-3.4.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cap-std-3.4.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cap-time-ext-3.4.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cargo-platform-0.1.9
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cargo_metadata-0.19.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cargo_toml-0.21.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cast-0.3.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cbc-0.1.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cbindgen-0.28.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cc-1.2.19
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cesu8-1.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cexpr-0.6.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cfg-expr-0.15.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cfg-if-1.0.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cfg_aliases-0.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cfg_aliases-0.2.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cgl-0.3.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/chrono-0.4.41
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/chunked_transfer-1.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ciborium-0.2.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ciborium-io-0.2.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ciborium-ll-0.2.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cipher-0.4.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/circular-buffer-1.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/clang-sys-1.8.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/clap-4.5.37
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/clap_builder-4.5.37
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/clap_complete-4.5.47
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/clap_derive-4.5.32
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/clap_lex-0.7.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/clru-0.6.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cmake-0.1.54
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cobs-0.2.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cocoa-0.25.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cocoa-0.26.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cocoa-foundation-0.1.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cocoa-foundation-0.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/codespan-reporting-0.11.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/codespan-reporting-0.12.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/color_quant-1.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/colorchoice-1.0.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/combine-4.6.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/command-fds-0.3.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/concurrent-queue-2.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/console-0.15.11
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/const-oid-0.9.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/const-random-0.1.18
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/const-random-macro-0.1.16
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/constant_time_eq-0.1.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/constant_time_eq-0.3.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/convert_case-0.4.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/convert_case-0.6.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/convert_case-0.8.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/core-foundation-0.9.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/core-foundation-0.10.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/core-foundation-sys-0.8.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/core-graphics-0.23.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/core-graphics-0.24.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/core-graphics-helmer-fork-0.24.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/core-graphics-types-0.1.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/core-graphics-types-0.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/core-graphics2-0.4.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/core-services-0.2.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/core-text-21.0.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/core-video-0.4.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/core_maths-0.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/coreaudio-rs-0.11.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/coreaudio-rs-0.12.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/coreaudio-sys-0.2.16
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cosmic-text-0.14.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cpal-0.15.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cpp_demangle-0.4.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cpufeatures-0.2.17
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cranelift-bforest-0.116.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cranelift-bitset-0.116.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cranelift-codegen-0.116.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cranelift-codegen-meta-0.116.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cranelift-codegen-shared-0.116.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cranelift-control-0.116.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cranelift-entity-0.116.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cranelift-frontend-0.116.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cranelift-isle-0.116.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cranelift-native-0.116.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/crc-3.2.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/crc-catalog-2.4.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/crc32c-0.6.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/crc32fast-1.4.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/crc64fast-nvme-1.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/criterion-0.5.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/criterion-plot-0.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/crossbeam-channel-0.5.15
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/crossbeam-deque-0.8.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/crossbeam-epoch-0.9.18
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/crossbeam-queue-0.3.12
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/crossbeam-utils-0.8.21
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/crunchy-0.2.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/crypto-bigint-0.4.9
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/crypto-bigint-0.5.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/crypto-common-0.1.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cssparser-0.35.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cssparser-macros-0.6.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ctor-0.4.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ctor-proc-macro-0.0.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ctrlc-3.4.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cursor-icon-1.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cxx-1.0.157
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cxx-build-1.0.157
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cxxbridge-cmd-1.0.157
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cxxbridge-flags-1.0.157
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/cxxbridge-macro-1.0.157
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/dap-types-0.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/darling-0.20.11
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/darling_core-0.20.11
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/darling_macro-0.20.11
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/dashmap-5.5.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/dashmap-6.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/dasp_sample-0.11.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/data-encoding-2.9.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/data-url-0.3.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/dbus-0.9.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/deflate64-0.1.9
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/der-0.6.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/der-0.7.10
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/deranged-0.4.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/derive_builder-0.20.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/derive_builder_core-0.20.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/derive_builder_macro-0.20.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/derive_more-0.99.19
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/dialoguer-0.11.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/diff-0.1.13
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/diffy-0.4.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/digest-0.10.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/dirs-4.0.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/dirs-5.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/dirs-6.0.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/dirs-sys-0.3.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/dirs-sys-0.4.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/dirs-sys-0.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/dispatch-0.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/dispatch2-0.3.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/displaydoc-0.2.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/dlib-0.5.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/documented-0.9.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/documented-macros-0.9.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/dotenv-0.15.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/dotenvy-0.15.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/downcast-rs-1.2.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/doxygen-rs-0.4.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/dtoa-1.0.10
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/dtoa-short-0.3.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/dtor-0.0.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/dtor-proc-macro-0.0.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/dunce-1.0.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/dwrote-0.11.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/dyn-clone-1.0.19
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ec4rs-1.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ecdsa-0.14.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/either-1.15.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/elasticlunr-rs-3.0.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/elliptic-curve-0.12.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/email_address-0.2.9
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/embed-resource-3.0.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/embedded-io-0.4.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/embedded-io-0.6.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/emojis-0.6.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/encode_unicode-1.0.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/encoding_rs-0.8.35
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/endi-1.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/enumflags2-0.7.11
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/enumflags2_derive-0.7.11
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/env_filter-0.1.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/env_logger-0.10.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/env_logger-0.11.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/envy-0.4.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/equivalent-1.0.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/erased-serde-0.4.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/errno-0.2.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/errno-0.3.11
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/errno-dragonfly-0.1.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/etagere-0.2.15
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/etcetera-0.8.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/euclid-0.22.11
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/event-listener-2.5.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/event-listener-5.4.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/event-listener-strategy-0.5.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/exec-0.3.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/exr-1.73.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/fallible-iterator-0.3.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/fancy-regex-0.13.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/fancy-regex-0.14.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/fast-srgb8-1.0.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/faster-hex-0.9.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/faster-hex-0.10.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/fastrand-1.9.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/fastrand-2.3.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/fd-lock-4.0.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/fdeflate-0.3.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ff-0.12.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/filedescriptor-0.8.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/filetime-0.2.25
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/fixedbitset-0.4.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/flate2-1.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/float-cmp-0.9.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/float-ord-0.3.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/float_next_after-1.0.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/fluent-uri-0.3.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/flume-0.11.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/fnv-1.0.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/foldhash-0.1.5
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/font-kit-0.14.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/font-types-0.8.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/fontconfig-parser-0.5.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/fontdb-0.16.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/fontdb-0.23.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/foreign-types-0.3.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/foreign-types-0.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/foreign-types-macros-0.2.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/foreign-types-shared-0.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/foreign-types-shared-0.3.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/fork-0.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/form_urlencoded-1.2.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/fraction-0.15.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/freetype-sys-0.20.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/fs-set-times-0.20.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/fs2-0.4.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/fs_extra-1.3.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/fsevent-sys-3.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/fsevent-sys-4.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/funty-2.0.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/futf-0.1.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/futures-0.1.31
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/futures-0.3.31
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/futures-batch-0.6.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/futures-channel-0.3.31
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/futures-core-0.3.31
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/futures-executor-0.3.31
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/futures-intrusive-0.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/futures-io-0.3.31
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/futures-lite-1.13.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/futures-lite-2.6.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/futures-macro-0.3.31
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/futures-sink-0.3.31
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/futures-task-0.3.31
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/futures-timer-3.0.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/futures-util-0.3.31
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/fuzzy-matcher-0.3.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/generator-0.8.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/generic-array-0.14.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gethostname-0.4.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/getrandom-0.1.16
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/getrandom-0.2.15
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/getrandom-0.3.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gif-0.13.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gimli-0.31.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/git2-0.20.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-0.71.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-actor-0.34.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-attributes-0.25.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-bitmap-0.2.14
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-chunk-0.4.11
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-command-0.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-commitgraph-0.27.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-config-0.44.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-config-value-0.14.12
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-date-0.9.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-diff-0.51.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-discover-0.39.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-features-0.41.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-features-0.42.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-filter-0.18.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-fs-0.14.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-fs-0.15.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-glob-0.19.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-hash-0.17.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-hash-0.18.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-hashtable-0.8.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-ignore-0.14.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-index-0.39.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-lock-17.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-object-0.48.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-odb-0.68.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-pack-0.58.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-packetline-0.18.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-packetline-blocking-0.18.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-path-0.10.18
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-pathspec-0.10.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-protocol-0.49.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-quote-0.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-ref-0.51.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-refspec-0.29.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-revision-0.33.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-revwalk-0.19.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-sec-0.10.12
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-shallow-0.3.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-submodule-0.18.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-tempfile-17.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-trace-0.1.12
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-transport-0.46.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-traverse-0.45.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-url-0.30.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-utils-0.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-utils-0.3.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-validate-0.9.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-validate-0.10.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gix-worktree-0.40.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/glob-0.3.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/globset-0.4.16
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gloo-timers-0.3.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/glow-0.14.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gpu-alloc-0.6.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gpu-alloc-ash-0.7.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/gpu-alloc-types-0.3.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/grid-0.13.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/group-0.12.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/h2-0.3.26
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/h2-0.4.9
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/half-2.6.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/handlebars-4.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/handlebars-6.3.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/hash32-0.3.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/hashbrown-0.12.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/hashbrown-0.14.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/hashbrown-0.15.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/hashlink-0.8.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/hashlink-0.10.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/headers-0.3.9
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/headers-core-0.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/heapless-0.8.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/heck-0.3.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/heck-0.4.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/heck-0.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/heed-0.21.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/heed-traits-0.20.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/heed-types-0.21.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/hermit-abi-0.3.9
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/hermit-abi-0.4.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/hermit-abi-0.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/hex-0.4.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/hexf-parse-0.2.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/hidden-trait-0.1.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/hkdf-0.12.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/hmac-0.12.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/home-0.5.11
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/hound-3.5.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/html5ever-0.27.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/html5ever-0.31.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/http-0.2.12
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/http-1.3.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/http-body-0.4.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/http-body-1.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/http-body-util-0.1.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/http-range-header-0.3.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/http-types-2.12.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/httparse-1.10.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/httpdate-1.0.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/human_bytes-0.4.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/humantime-2.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/hyper-0.14.32
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/hyper-1.6.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/hyper-rustls-0.24.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/hyper-rustls-0.27.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/hyper-tls-0.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/hyper-util-0.1.11
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/iana-time-zone-0.1.63
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/iana-time-zone-haiku-0.1.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/icu_collections-1.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/icu_locid-1.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/icu_locid_transform-1.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/icu_locid_transform_data-1.5.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/icu_normalizer-1.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/icu_normalizer_data-1.5.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/icu_properties-1.5.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/icu_properties_data-1.5.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/icu_provider-1.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/icu_provider_macros-1.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/id-arena-2.2.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ident_case-1.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/idna-1.0.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/idna_adapter-1.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ignore-0.4.23
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/image-0.25.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/image-webp-0.2.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/imagesize-0.13.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/imara-diff-0.1.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/imgref-1.11.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/indexmap-2.9.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/indoc-2.0.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/infer-0.2.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/inherent-1.0.12
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/inotify-0.11.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/inotify-sys-0.1.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/inout-0.1.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/instant-0.1.13
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/interim-0.2.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/interpolate_name-0.2.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/inventory-0.3.20
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/io-extras-0.18.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/io-lifetimes-2.0.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/io-surface-0.16.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/iovec-0.1.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ipc-channel-0.19.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ipnet-2.11.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/is-docker-0.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/is-terminal-0.4.16
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/is-wsl-0.4.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/is_terminal_polyfill-1.70.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/itertools-0.10.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/itertools-0.11.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/itertools-0.12.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/itertools-0.13.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/itertools-0.14.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/itoa-1.0.15
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/jiff-0.2.10
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/jiff-static-0.2.10
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/jiff-tzdb-0.1.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/jiff-tzdb-platform-0.1.3
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/jj-lib-0.29.0
Patching /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/jj-lib-0.29.0/Cargo.toml
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/jj-lib-proc-macros-0.29.0
Patching /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/jj-lib-proc-macros-0.29.0/Cargo.toml
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/jni-0.21.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/jni-sys-0.3.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/jobserver-0.1.33
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/jpeg-decoder-0.3.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/js-sys-0.3.77
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/json_dotpath-1.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/jsonschema-0.30.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/jsonwebtoken-9.3.1
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/jupyter-protocol-0.6.0
Patching /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/jupyter-protocol-0.6.0/Cargo.toml
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/jupyter-websocket-client-0.9.0
Patching /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/jupyter-websocket-client-0.9.0/Cargo.toml
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/khronos-egl-6.0.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/kqueue-1.0.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/kqueue-sys-1.0.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/kstring-2.0.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/kurbo-0.11.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/kv-log-macro-1.0.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/lazy_static-1.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/lazycell-1.3.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/leak-0.1.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/leaky-cow-0.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/leb128-0.2.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/leb128fmt-0.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/lebe-0.5.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/libc-0.2.172
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/libdbus-sys-0.2.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/libfuzzer-sys-0.4.9
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/libgit2-sys-0.18.1+1.9.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/libloading-0.8.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/libm-0.2.11
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/libmimalloc-sys-0.1.42
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/libredox-0.1.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/libsqlite3-sys-0.30.1
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/libwebrtc-0.3.10
Patching /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/libwebrtc-0.3.10/Cargo.toml
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/libz-rs-sys-0.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/libz-sys-1.1.22
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/link-cplusplus-1.0.10
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/linkify-0.10.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/linux-raw-sys-0.4.15
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/linux-raw-sys-0.9.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/litemap-0.7.5
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/livekit-0.7.8
Patching /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/livekit-0.7.8/Cargo.toml
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/livekit-api-0.4.2
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/livekit-protocol-0.3.9
Patching /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/livekit-protocol-0.3.9/Cargo.toml
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/livekit-runtime-0.4.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/lmdb-master-sys-0.2.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/lock_api-0.4.12
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/log-0.4.27
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/logos-0.15.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/logos-codegen-0.15.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/logos-derive-0.15.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/loom-0.7.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/loop9-0.1.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/lru-0.12.5
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/lsp-types-0.95.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/lyon-1.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/lyon_algorithms-1.0.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/lyon_extra-1.0.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/lyon_geom-1.0.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/lyon_path-1.0.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/lyon_tessellation-1.0.15
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/mac-0.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/mach2-0.4.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/malloc_buf-0.0.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/maplit-1.0.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/markup5ever-0.12.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/markup5ever-0.16.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/markup5ever_rcdom-0.3.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/match_token-0.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/matchers-0.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/matchit-0.7.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/maybe-async-0.2.10
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/maybe-owned-0.3.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/maybe-rayon-0.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/md-5-0.10.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/mdbook-0.4.48
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/memchr-2.7.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/memfd-0.6.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/memmap2-0.9.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/memoffset-0.9.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/metal-0.29.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/mimalloc-0.1.46
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/mime-0.3.17
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/mime_guess-2.0.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/minimal-lexical-0.2.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/miniz_oxide-0.8.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/mint-0.5.9
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/mio-1.0.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/miow-0.6.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/moka-0.12.10
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/msvc_spectre_libs-0.1.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/multimap-0.8.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/multimap-0.10.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/naga-25.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/nanoid-0.4.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/nanorand-0.7.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/native-tls-0.2.14
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/nbformat-0.10.0
Patching /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/nbformat-0.10.0/Cargo.toml
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ndk-0.8.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ndk-context-0.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ndk-sys-0.5.0+25.2.9519653
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/new_debug_unreachable-1.0.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/nix-0.28.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/nix-0.29.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/nix-0.30.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/nom-7.1.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/noop_proc_macro-0.3.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/normpath-1.3.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/notify-8.0.0
Patching /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/notify-8.0.0/Cargo.toml
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/notify-debouncer-mini-0.6.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/notify-types-2.0.0
Patching /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/notify-types-2.0.0/Cargo.toml
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ntapi-0.4.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/nu-ansi-term-0.46.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/nu-ansi-term-0.50.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/num-0.4.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/num-bigint-0.4.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/num-bigint-dig-0.8.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/num-cmp-0.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/num-complex-0.4.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/num-conv-0.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/num-derive-0.4.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/num-format-0.4.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/num-integer-0.1.46
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/num-iter-0.1.45
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/num-modular-0.6.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/num-order-1.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/num-rational-0.4.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/num-traits-0.2.19
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/num_cpus-1.16.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/num_enum-0.7.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/num_enum_derive-0.7.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/num_threads-0.1.7
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/nvim-rs-0.9.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/objc-0.2.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/objc-foundation-0.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/objc2-0.6.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/objc2-app-kit-0.3.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/objc2-core-foundation-0.3.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/objc2-encode-4.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/objc2-foundation-0.3.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/objc2-metal-0.3.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/objc2-quartz-core-0.3.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/objc2-ui-kit-0.3.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/objc_exception-0.1.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/objc_id-0.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/object-0.36.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/oboe-0.6.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/oboe-sys-0.6.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/once_cell-1.21.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/oo7-0.4.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/oorandom-11.1.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/open-5.3.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/opener-0.7.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/openssl-0.10.72
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/openssl-macros-0.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/openssl-probe-0.1.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/openssl-sys-0.9.107
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/optfield-0.3.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/option-ext-0.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ordered-float-2.10.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ordered-float-4.6.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ordered-stream-0.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ouroboros-0.18.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ouroboros_macro-0.18.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/outref-0.5.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/overload-0.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/p256-0.11.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/page_size-0.6.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/palette-0.7.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/palette_derive-0.7.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/parking-2.2.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/parking_lot-0.12.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/parking_lot_core-0.9.10
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/partial-json-fixer-0.5.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/password-hash-0.4.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/password-hash-0.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/paste-1.0.15
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pathdiff-0.2.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pathfinder_geometry-0.5.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pathfinder_simd-0.5.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pbjson-0.6.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pbjson-build-0.6.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pbjson-types-0.6.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pbkdf2-0.11.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pbkdf2-0.12.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pem-3.0.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pem-rfc7468-0.7.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/percent-encoding-2.3.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pest-2.8.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pest_derive-2.8.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pest_generator-2.8.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pest_meta-2.8.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pet-0.1.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pet-conda-0.1.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pet-core-0.1.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pet-env-var-path-0.1.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pet-fs-0.1.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pet-global-virtualenvs-0.1.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pet-homebrew-0.1.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pet-jsonrpc-0.1.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pet-linux-global-python-0.1.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pet-mac-commandlinetools-0.1.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pet-mac-python-org-0.1.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pet-mac-xcode-0.1.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pet-pipenv-0.1.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pet-pixi-0.1.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pet-poetry-0.1.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pet-pyenv-0.1.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pet-python-utils-0.1.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pet-reporter-0.1.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pet-telemetry-0.1.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pet-venv-0.1.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pet-virtualenv-0.1.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pet-virtualenvwrapper-0.1.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pet-windows-registry-0.1.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pet-windows-store-0.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/petgraph-0.6.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pgvector-0.4.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/phf-0.11.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/phf_codegen-0.11.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/phf_generator-0.11.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/phf_macros-0.11.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/phf_shared-0.11.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pico-args-0.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pin-project-1.1.10
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pin-project-internal-1.1.10
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pin-project-lite-0.2.16
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pin-utils-0.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/piper-0.2.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pkcs1-0.7.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pkcs8-0.9.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pkcs8-0.10.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pkg-config-0.3.32
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/plist-1.7.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/plotters-0.3.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/plotters-backend-0.3.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/plotters-svg-0.3.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/png-0.17.16
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/polling-3.7.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pollster-0.2.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pollster-0.4.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/portable-atomic-1.11.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/portable-atomic-util-0.2.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/portable-pty-0.9.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/postage-0.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/postcard-1.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/powerfmt-0.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ppv-lite86-0.2.21
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/precomputed-hash-0.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pretty_assertions-1.4.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/prettyplease-0.2.32
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/proc-macro-crate-3.3.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/proc-macro-error-attr2-2.0.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/proc-macro-error2-2.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/proc-macro2-1.0.95
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/proc-macro2-diagnostics-0.10.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/prodash-29.0.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/profiling-1.0.16
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/profiling-procmacros-1.0.16
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/prometheus-0.14.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/prost-0.9.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/prost-0.12.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/prost-0.13.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/prost-build-0.9.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/prost-build-0.12.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/prost-derive-0.9.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/prost-derive-0.12.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/prost-derive-0.13.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/prost-types-0.9.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/prost-types-0.12.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/protobuf-3.7.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/protobuf-support-3.7.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/psm-0.1.25
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ptr_meta-0.1.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ptr_meta_derive-0.1.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pulldown-cmark-0.10.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pulldown-cmark-0.12.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pulldown-cmark-escape-0.10.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/pulley-interpreter-29.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/qoi-0.4.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/quick-error-2.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/quick-xml-0.30.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/quick-xml-0.32.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/quick-xml-0.37.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/quinn-0.11.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/quinn-proto-0.11.10
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/quinn-udp-0.5.11
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/quote-1.0.40
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/r-efi-5.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/radium-0.7.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rand-0.7.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rand-0.8.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rand-0.9.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rand_chacha-0.2.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rand_chacha-0.3.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rand_chacha-0.9.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rand_core-0.5.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rand_core-0.6.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rand_core-0.9.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rand_hc-0.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rangemap-1.5.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rav1e-0.7.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ravif-0.11.12
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/raw-window-handle-0.6.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/raw-window-metal-0.4.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rayon-1.10.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rayon-core-1.12.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/read-fonts-0.25.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/redox_syscall-0.2.16
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/redox_syscall-0.5.11
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/redox_users-0.4.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/redox_users-0.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ref-cast-1.0.24
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ref-cast-impl-1.0.24
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/referencing-0.30.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/regalloc2-0.11.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/regex-1.11.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/regex-automata-0.1.10
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/regex-automata-0.4.9
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/regex-lite-0.1.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/regex-syntax-0.6.29
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/regex-syntax-0.8.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rend-0.4.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/reqwest-0.11.27
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/reqwest-0.12.15
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/resvg-0.45.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rfc6979-0.3.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rgb-0.8.50
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ring-0.17.14
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rkyv-0.7.45
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rkyv_derive-0.7.45
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rmp-0.8.14
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rmpv-1.3.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rodio-0.20.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/roxmltree-0.20.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rsa-0.9.8
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/runtimelib-0.25.0
Patching /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/runtimelib-0.25.0/Cargo.toml
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rust-embed-8.7.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rust-embed-impl-8.7.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rust-embed-utils-8.7.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rust_decimal-1.37.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rustc-demangle-0.1.24
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rustc-hash-1.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rustc-hash-2.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rustc_version-0.4.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rustix-0.38.44
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rustix-1.0.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rustix-linux-procfs-0.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rustix-openpty-0.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rustls-0.21.12
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rustls-0.23.26
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rustls-native-certs-0.6.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rustls-native-certs-0.8.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rustls-pemfile-1.0.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rustls-pemfile-2.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rustls-pki-types-1.12.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rustls-platform-verifier-0.5.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rustls-platform-verifier-android-0.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rustls-webpki-0.101.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rustls-webpki-0.103.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rustversion-1.0.20
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rustybuzz-0.14.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/rustybuzz-0.20.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ryu-1.0.20
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/salsa20-0.10.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/same-file-1.0.6
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/scap-0.0.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/schannel-0.1.27
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/schemars-0.8.22
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/schemars_derive-0.8.22
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/scoped-tls-1.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/scopeguard-1.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/scratch-1.0.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/screencapturekit-0.2.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/screencapturekit-sys-0.2.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/scrypt-0.11.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sct-0.7.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sea-bae-0.2.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sea-orm-1.1.10
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sea-orm-macros-1.1.10
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sea-query-0.32.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sea-query-binder-0.7.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/seahash-4.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sec1-0.3.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/security-framework-2.11.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/security-framework-3.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/security-framework-sys-2.14.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/self_cell-1.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/semver-1.0.26
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/serde-1.0.219
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/serde_derive-1.0.219
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/serde_derive_internals-0.29.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/serde_fmt-1.0.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/serde_json-1.0.140
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/serde_json_lenient-0.2.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/serde_path_to_error-0.1.17
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/serde_qs-0.8.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/serde_qs-0.10.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/serde_repr-0.1.20
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/serde_spanned-0.6.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/serde_urlencoded-0.7.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/serial2-0.2.29
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sha1-0.10.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sha1-checked-0.10.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sha1_smol-1.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sha2-0.10.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sharded-slab-0.1.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/shared_library-0.1.9
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/shell-words-1.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/shellexpand-2.1.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/shellexpand-3.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/shlex-1.3.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/signal-hook-0.3.17
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/signal-hook-registry-1.4.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/signature-1.6.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/signature-2.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/simd-adler32-0.3.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/simd_helpers-0.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/simdutf8-0.1.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/simple_asn1-0.6.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/simplecss-0.2.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/simplelog-0.12.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/siphasher-1.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/skrifa-0.26.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/slab-0.4.9
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/slotmap-1.0.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/smallvec-1.15.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/smart-default-0.6.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/smol-2.0.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/smol_str-0.1.24
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/smol_str-0.2.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/socket2-0.5.9
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/spdx-0.10.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/spin-0.9.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/spirv-0.3.0+sdk-1.3.268.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/spki-0.6.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/spki-0.7.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sptr-0.3.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sqlformat-0.2.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sqlx-0.8.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sqlx-core-0.8.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sqlx-macros-0.8.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sqlx-macros-core-0.8.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sqlx-mysql-0.8.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sqlx-postgres-0.8.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sqlx-sqlite-0.8.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/stable_deref_trait-1.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/static_assertions-1.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/streaming-iterator-0.1.9
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/strict-num-0.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/string_cache-0.8.9
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/string_cache_codegen-0.5.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/stringprep-0.1.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/strsim-0.11.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/strum-0.26.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/strum-0.27.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/strum_macros-0.26.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/strum_macros-0.27.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/subtle-2.6.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sval-2.14.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sval_buffer-2.14.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sval_dynamic-2.14.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sval_fmt-2.14.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sval_json-2.14.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sval_nested-2.14.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sval_ref-2.14.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sval_serde-2.14.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/svg_fmt-0.4.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/svgtypes-0.15.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/swash-0.2.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/syn-1.0.109
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/syn-2.0.101
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sync_wrapper-0.1.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sync_wrapper-1.0.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/synchronoise-1.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/synstructure-0.13.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sys-locale-0.3.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/sysinfo-0.31.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/system-configuration-0.5.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/system-configuration-0.6.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/system-configuration-sys-0.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/system-configuration-sys-0.6.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/system-deps-6.2.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/system-interface-0.27.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/taffy-0.4.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tagptr-0.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/take-until-0.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tao-core-video-sys-0.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tap-1.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/target-lexicon-0.12.16
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/target-lexicon-0.13.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tempfile-3.20.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tendril-0.4.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/termcolor-1.4.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/terminal_size-0.4.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/thiserror-1.0.69
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/thiserror-2.0.12
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/thiserror-impl-1.0.69
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/thiserror-impl-2.0.12
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/thread_local-1.1.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tiff-0.9.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tiktoken-rs-0.7.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/time-0.3.41
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/time-core-0.1.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/time-macros-0.2.22
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tiny-keccak-2.0.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tiny-skia-0.11.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tiny-skia-path-0.11.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tiny_http-0.8.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tinystr-0.7.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tinytemplate-1.2.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tinyvec-1.9.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tinyvec_macros-0.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tokio-1.44.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tokio-io-0.1.13
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tokio-macros-2.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tokio-native-tls-0.3.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tokio-rustls-0.24.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tokio-rustls-0.26.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tokio-socks-0.5.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tokio-stream-0.1.17
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tokio-tungstenite-0.20.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tokio-tungstenite-0.21.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tokio-tungstenite-0.26.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tokio-util-0.7.14
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/toml-0.5.11
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/toml-0.8.20
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/toml_datetime-0.6.9
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/toml_edit-0.22.26
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/toml_write-0.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/topological-sort-0.2.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tower-0.4.13
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tower-0.5.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tower-http-0.3.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tower-http-0.4.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tower-layer-0.3.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tower-service-0.3.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tracing-0.1.41
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tracing-attributes-0.1.28
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tracing-core-0.1.33
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tracing-log-0.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tracing-serde-0.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tracing-subscriber-0.3.19
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/trait-variant-0.1.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tree-sitter-0.25.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tree-sitter-bash-0.25.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tree-sitter-c-0.23.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tree-sitter-cpp-0.23.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tree-sitter-css-0.23.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tree-sitter-diff-0.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tree-sitter-elixir-0.3.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tree-sitter-embedded-template-0.23.2
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tree-sitter-gitcommit-0.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tree-sitter-go-0.23.4
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tree-sitter-gomod-1.1.1
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tree-sitter-gowork-0.0.1
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tree-sitter-heex-0.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tree-sitter-html-0.23.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tree-sitter-jsdoc-0.23.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tree-sitter-json-0.24.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tree-sitter-language-0.1.5
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tree-sitter-md-0.3.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tree-sitter-python-0.23.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tree-sitter-regex-0.24.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tree-sitter-ruby-0.23.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tree-sitter-rust-0.24.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tree-sitter-typescript-0.23.2
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tree-sitter-yaml-0.6.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/try-lock-0.2.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ttf-parser-0.20.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ttf-parser-0.21.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ttf-parser-0.25.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tungstenite-0.20.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tungstenite-0.21.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/tungstenite-0.26.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/typeid-1.0.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/typenum-1.18.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/ucd-trie-0.1.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/uds_windows-1.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/uluru-3.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/unicase-2.8.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/unicode-bidi-0.3.18
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/unicode-bidi-mirroring-0.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/unicode-bidi-mirroring-0.4.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/unicode-bom-2.0.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/unicode-ccc-0.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/unicode-ccc-0.4.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/unicode-ident-1.0.18
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/unicode-linebreak-0.1.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/unicode-normalization-0.1.24
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/unicode-properties-0.1.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/unicode-script-0.5.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/unicode-segmentation-1.12.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/unicode-vo-0.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/unicode-width-0.1.14
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/unicode-width-0.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/unicode-xid-0.2.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/unicode_categories-0.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/unindent-0.2.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/untrusted-0.9.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/url-2.5.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/urlencoding-2.1.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/usvg-0.45.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/utf-8-0.7.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/utf16_iter-1.0.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/utf8_iter-1.0.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/utf8parse-0.2.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/uuid-1.16.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/uuid-simd-0.8.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/v_frame-0.3.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/valuable-0.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/value-bag-1.11.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/value-bag-serde1-1.11.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/value-bag-sval2-1.11.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/vcpkg-0.2.15
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/version-compare-0.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/version_check-0.9.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/vscode_theme-0.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/vsimd-0.8.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/vswhom-0.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/vswhom-sys-0.1.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/vte-0.15.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/waker-fn-1.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/walkdir-2.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/want-0.3.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/warp-0.3.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasi-0.9.0+wasi-snapshot-preview1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasi-0.11.0+wasi-snapshot-preview1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasi-0.14.2+wasi-0.2.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasite-0.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasm-bindgen-0.2.100
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasm-bindgen-backend-0.2.100
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasm-bindgen-futures-0.4.50
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasm-bindgen-macro-0.2.100
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasm-bindgen-macro-support-0.2.100
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasm-bindgen-shared-0.2.100
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasm-encoder-0.201.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasm-encoder-0.221.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasm-encoder-0.227.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasm-metadata-0.201.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasm-metadata-0.227.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasm-streams-0.4.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasmparser-0.201.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasmparser-0.221.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasmparser-0.227.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasmprinter-0.221.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasmtime-29.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasmtime-asm-macros-29.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasmtime-c-api-impl-29.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasmtime-c-api-macros-29.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasmtime-component-macro-29.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasmtime-component-util-29.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasmtime-cranelift-29.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasmtime-environ-29.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasmtime-fiber-29.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasmtime-jit-icache-coherence-29.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasmtime-math-29.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasmtime-slab-29.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasmtime-versioned-export-macros-29.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasmtime-wasi-29.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasmtime-winch-29.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wasmtime-wit-bindgen-29.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wast-35.0.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wayland-backend-0.3.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wayland-client-0.31.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wayland-cursor-0.31.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wayland-protocols-0.31.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wayland-protocols-plasma-0.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wayland-scanner-0.31.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wayland-sys-0.31.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/web-sys-0.3.77
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/web-time-1.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/web_atoms-0.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/webpki-root-certs-0.26.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/webpki-roots-0.26.8
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/webrtc-sys-0.3.7
Patching /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/webrtc-sys-0.3.7/Cargo.toml
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/webrtc-sys-build-0.3.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/weezl-0.1.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/which-4.4.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/which-6.0.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/whoami-1.6.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wiggle-29.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wiggle-generate-29.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wiggle-macro-29.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/winapi-0.3.9
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/winapi-i686-pc-windows-gnu-0.4.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/winapi-util-0.1.9
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/winapi-x86_64-pc-windows-gnu-0.4.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/winch-codegen-29.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-0.54.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-0.57.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-0.58.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-0.61.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-capture-1.4.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-collections-0.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-core-0.54.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-core-0.57.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-core-0.58.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-core-0.61.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-future-0.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-implement-0.57.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-implement-0.58.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-implement-0.60.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-interface-0.57.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-interface-0.58.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-interface-0.59.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-link-0.1.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-numerics-0.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-registry-0.4.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-registry-0.5.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-result-0.1.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-result-0.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-result-0.3.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-strings-0.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-strings-0.3.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-strings-0.4.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-sys-0.45.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-sys-0.48.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-sys-0.52.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-sys-0.59.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-targets-0.42.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-targets-0.48.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-targets-0.52.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows-targets-0.53.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_aarch64_gnullvm-0.42.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_aarch64_gnullvm-0.48.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_aarch64_gnullvm-0.52.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_aarch64_gnullvm-0.53.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_aarch64_msvc-0.42.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_aarch64_msvc-0.48.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_aarch64_msvc-0.52.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_aarch64_msvc-0.53.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_i686_gnu-0.42.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_i686_gnu-0.48.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_i686_gnu-0.52.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_i686_gnu-0.53.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_i686_gnullvm-0.52.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_i686_gnullvm-0.53.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_i686_msvc-0.42.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_i686_msvc-0.48.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_i686_msvc-0.52.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_i686_msvc-0.53.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_x86_64_gnu-0.42.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_x86_64_gnu-0.48.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_x86_64_gnu-0.52.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_x86_64_gnu-0.53.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_x86_64_gnullvm-0.42.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_x86_64_gnullvm-0.48.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_x86_64_gnullvm-0.52.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_x86_64_gnullvm-0.53.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_x86_64_msvc-0.42.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_x86_64_msvc-0.48.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_x86_64_msvc-0.52.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/windows_x86_64_msvc-0.53.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/winnow-0.7.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/winreg-0.10.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/winreg-0.50.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/winreg-0.52.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/winreg-0.55.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/winresource-0.1.20
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/winsafe-0.0.19
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/winx-0.36.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wio-0.2.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wit-bindgen-0.22.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wit-bindgen-0.41.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wit-bindgen-core-0.22.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wit-bindgen-core-0.41.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wit-bindgen-rt-0.22.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wit-bindgen-rt-0.39.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wit-bindgen-rt-0.41.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wit-bindgen-rust-0.22.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wit-bindgen-rust-0.41.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wit-bindgen-rust-macro-0.22.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wit-bindgen-rust-macro-0.41.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wit-component-0.201.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wit-component-0.227.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wit-parser-0.201.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wit-parser-0.221.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wit-parser-0.227.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/witx-0.9.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/write16-1.0.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/writeable-0.5.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/wyz-0.5.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/x11-2.21.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/x11-clipboard-0.9.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/x11rb-0.13.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/x11rb-protocol-0.13.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/xattr-0.2.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/xcb-1.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/xcursor-0.3.8
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/xdg-home-1.3.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/xim-0.4.0
Patching /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/xim-0.4.0/Cargo.toml
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/xim-ctext-0.3.0
Copying to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/xim-parser-0.2.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/xkbcommon-0.8.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/xkeysym-0.2.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/xml5ever-0.18.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/xmlparser-0.13.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/xmlwriter-0.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/yaml-rust2-0.8.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/yansi-1.0.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/yazi-0.2.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/yeslogic-fontconfig-sys-6.0.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/yoke-0.7.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/yoke-derive-0.7.5
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zbus-5.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zbus_macros-5.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zbus_names-4.2.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zed_extension_api-0.1.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zed_llm_client-0.8.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zeno-0.3.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zerocopy-0.7.35
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zerocopy-0.8.24
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zerocopy-derive-0.7.35
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zerocopy-derive-0.8.24
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zerofrom-0.1.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zerofrom-derive-0.1.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zeroize-1.8.1
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zeroize_derive-1.4.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zeromq-0.5.0-pre
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zerovec-0.10.4
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zerovec-derive-0.10.3
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zip-0.6.6
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zlib-rs-0.5.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zstd-0.11.2+zstd.1.5.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zstd-safe-5.0.2+zstd.1.5.2
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zstd-sys-2.0.15+zstd.1.5.7
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zune-core-0.4.12
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zune-inflate-0.2.54
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zune-jpeg-0.4.14
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zvariant-5.4.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zvariant_derive-5.4.0
Unpacking to /nix/store/ymg14dd9b5895pzyc3652lrrh4wm6dsi-zed-editor-0.190.6-vendor/zvariant_utils-3.2.0
building '/nix/store/kiic6k3kcwi90k6drz1052b0xwylla8l-zed-editor-0.190.6.drv'...
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/6chb8v7qlq7nj1k2h4si0asyvg5miaww-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
applying patch /nix/store/j9pcihsbcjnl92g84ag7bll3xk7ypr83-0002-fix-duplicate-reqwest.patch
patching file Cargo.lock
Hunk #1 succeeded at 13172 (offset 1010 lines).
applying patch /nix/store/l8amxzx9dznpgaspwqiq7xmsqm4scxrj-0001-linux-linker.patch
patching file .cargo/config.toml
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/zed-editor-0.190.6-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
cargo-about@^0.7 is already installed.
Generating cargo licenses
+ cargo about generate -c script/licenses/zed-licenses.toml script/licenses/template.md.hbs
2025-06-14 16:15:10.986041566 +00:00:00 [WARN] failed to validate all files specified in clarification for crate pet 0.1.0: unable to read path '/build/zed-editor-0.190.6-vendor/pet-0.1.0/../../LICENSE': No such file or directory (os error 2)
2025-06-14 16:15:10.986448819 +00:00:00 [WARN] failed to validate all files specified in clarification for crate pet-conda 0.1.0: unable to read path '/build/zed-editor-0.190.6-vendor/pet-conda-0.1.0/../../LICENSE': No such file or directory (os error 2)
2025-06-14 16:15:10.986589463 +00:00:00 [WARN] failed to validate all files specified in clarification for crate pet-core 0.1.0: unable to read path '/build/zed-editor-0.190.6-vendor/pet-core-0.1.0/../../LICENSE': No such file or directory (os error 2)
2025-06-14 16:15:10.986741107 +00:00:00 [WARN] failed to validate all files specified in clarification for crate pet-env-var-path 0.1.0: unable to read path '/build/zed-editor-0.190.6-vendor/pet-env-var-path-0.1.0/../../LICENSE': No such file or directory (os error 2)
2025-06-14 16:15:10.986885207 +00:00:00 [WARN] failed to validate all files specified in clarification for crate pet-fs 0.1.0: unable to read path '/build/zed-editor-0.190.6-vendor/pet-fs-0.1.0/../../LICENSE': No such file or directory (os error 2)
2025-06-14 16:15:10.987013287 +00:00:00 [WARN] failed to validate all files specified in clarification for crate pet-global-virtualenvs 0.1.0: unable to read path '/build/zed-editor-0.190.6-vendor/pet-global-virtualenvs-0.1.0/../../LICENSE': No such file or directory (os error 2)
2025-06-14 16:15:10.987172415 +00:00:00 [WARN] failed to validate all files specified in clarification for crate pet-homebrew 0.1.0: unable to read path '/build/zed-editor-0.190.6-vendor/pet-homebrew-0.1.0/../../LICENSE': No such file or directory (os error 2)
2025-06-14 16:15:10.98731889 +00:00:00 [WARN] failed to validate all files specified in clarification for crate pet-jsonrpc 0.1.0: unable to read path '/build/zed-editor-0.190.6-vendor/pet-jsonrpc-0.1.0/../../LICENSE': No such file or directory (os error 2)
2025-06-14 16:15:10.98745797 +00:00:00 [WARN] failed to validate all files specified in clarification for crate pet-linux-global-python 0.1.0: unable to read path '/build/zed-editor-0.190.6-vendor/pet-linux-global-python-0.1.0/../../LICENSE': No such file or directory (os error 2)
2025-06-14 16:15:10.987615646 +00:00:00 [WARN] failed to validate all files specified in clarification for crate pet-mac-commandlinetools 0.1.0: unable to read path '/build/zed-editor-0.190.6-vendor/pet-mac-commandlinetools-0.1.0/../../LICENSE': No such file or directory (os error 2)
2025-06-14 16:15:10.987751941 +00:00:00 [WARN] failed to validate all files specified in clarification for crate pet-mac-python-org 0.1.0: unable to read path '/build/zed-editor-0.190.6-vendor/pet-mac-python-org-0.1.0/../../LICENSE': No such file or directory (os error 2)
2025-06-14 16:15:10.987892414 +00:00:00 [WARN] failed to validate all files specified in clarification for crate pet-mac-xcode 0.1.0: unable to read path '/build/zed-editor-0.190.6-vendor/pet-mac-xcode-0.1.0/../../LICENSE': No such file or directory (os error 2)
2025-06-14 16:15:10.988022498 +00:00:00 [WARN] failed to validate all files specified in clarification for crate pet-pipenv 0.1.0: unable to read path '/build/zed-editor-0.190.6-vendor/pet-pipenv-0.1.0/../../LICENSE': No such file or directory (os error 2)
2025-06-14 16:15:10.988167349 +00:00:00 [WARN] failed to validate all files specified in clarification for crate pet-pixi 0.1.0: unable to read path '/build/zed-editor-0.190.6-vendor/pet-pixi-0.1.0/../../LICENSE': No such file or directory (os error 2)
2025-06-14 16:15:10.988310127 +00:00:00 [WARN] failed to validate all files specified in clarification for crate pet-poetry 0.1.0: unable to read path '/build/zed-editor-0.190.6-vendor/pet-poetry-0.1.0/../../LICENSE': No such file or directory (os error 2)
2025-06-14 16:15:10.988455199 +00:00:00 [WARN] failed to validate all files specified in clarification for crate pet-pyenv 0.1.0: unable to read path '/build/zed-editor-0.190.6-vendor/pet-pyenv-0.1.0/../../LICENSE': No such file or directory (os error 2)
2025-06-14 16:15:10.98861588 +00:00:00 [WARN] failed to validate all files specified in clarification for crate pet-python-utils 0.1.0: unable to read path '/build/zed-editor-0.190.6-vendor/pet-python-utils-0.1.0/../../LICENSE': No such file or directory (os error 2)
2025-06-14 16:15:10.988769528 +00:00:00 [WARN] failed to validate all files specified in clarification for crate pet-reporter 0.1.0: unable to read path '/build/zed-editor-0.190.6-vendor/pet-reporter-0.1.0/../../LICENSE': No such file or directory (os error 2)
2025-06-14 16:15:10.988913758 +00:00:00 [WARN] failed to validate all files specified in clarification for crate pet-telemetry 0.1.0: unable to read path '/build/zed-editor-0.190.6-vendor/pet-telemetry-0.1.0/../../LICENSE': No such file or directory (os error 2)
2025-06-14 16:15:10.98905871 +00:00:00 [WARN] failed to validate all files specified in clarification for crate pet-venv 0.1.0: unable to read path '/build/zed-editor-0.190.6-vendor/pet-venv-0.1.0/../../LICENSE': No such file or directory (os error 2)
2025-06-14 16:15:10.989200455 +00:00:00 [WARN] failed to validate all files specified in clarification for crate pet-virtualenv 0.1.0: unable to read path '/build/zed-editor-0.190.6-vendor/pet-virtualenv-0.1.0/../../LICENSE': No such file or directory (os error 2)
2025-06-14 16:15:10.989339676 +00:00:00 [WARN] failed to validate all files specified in clarification for crate pet-virtualenvwrapper 0.1.0: unable to read path '/build/zed-editor-0.190.6-vendor/pet-virtualenvwrapper-0.1.0/../../LICENSE': No such file or directory (os error 2)
2025-06-14 16:15:10.98948565 +00:00:00 [WARN] failed to validate all files specified in clarification for crate pet-windows-registry 0.1.0: unable to read path '/build/zed-editor-0.190.6-vendor/pet-windows-registry-0.1.0/../../LICENSE': No such file or directory (os error 2)
2025-06-14 16:15:10.989625071 +00:00:00 [WARN] failed to validate all files specified in clarification for crate pet-windows-store 0.1.0: unable to read path '/build/zed-editor-0.190.6-vendor/pet-windows-store-0.1.0/../../LICENSE': No such file or directory (os error 2)
2025-06-14 16:15:10.991700309 +00:00:00 [WARN] failed to validate all files specified in clarification for crate ring 0.17.14: checksum mismatch, expected '76b39f9b371688eac9d8323f96ee80b3aef5ecbc2217f25377bd4e4a615296a9'
2025-06-14 16:16:11.665312327 +00:00:00 [WARN] crate 'pet 0.1.0' doesn't have a license field
2025-06-14 16:16:11.782873418 +00:00:00 [WARN] crate 'pet-conda 0.1.0' doesn't have a license field
2025-06-14 16:16:11.801709722 +00:00:00 [WARN] crate 'pet-core 0.1.0' doesn't have a license field
2025-06-14 16:16:11.818315424 +00:00:00 [WARN] crate 'pet-env-var-path 0.1.0' doesn't have a license field
2025-06-14 16:16:11.831399191 +00:00:00 [WARN] crate 'pet-fs 0.1.0' doesn't have a license field
2025-06-14 16:16:11.847106594 +00:00:00 [WARN] crate 'pet-global-virtualenvs 0.1.0' doesn't have a license field
2025-06-14 16:16:11.860010594 +00:00:00 [WARN] crate 'pet-homebrew 0.1.0' doesn't have a license field
2025-06-14 16:16:11.873253925 +00:00:00 [WARN] crate 'pet-jsonrpc 0.1.0' doesn't have a license field
2025-06-14 16:16:11.892008508 +00:00:00 [WARN] crate 'pet-linux-global-python 0.1.0' doesn't have a license field
2025-06-14 16:16:11.90522025 +00:00:00 [WARN] crate 'pet-mac-commandlinetools 0.1.0' doesn't have a license field
2025-06-14 16:16:11.911943022 +00:00:00 [WARN] crate 'pet-mac-python-org 0.1.0' doesn't have a license field
2025-06-14 16:16:11.929702256 +00:00:00 [WARN] crate 'pet-mac-xcode 0.1.0' doesn't have a license field
2025-06-14 16:16:11.930355114 +00:00:00 [WARN] crate 'pet-pipenv 0.1.0' doesn't have a license field
2025-06-14 16:16:11.95307643 +00:00:00 [WARN] crate 'pet-pixi 0.1.0' doesn't have a license field
2025-06-14 16:16:11.956357053 +00:00:00 [WARN] crate 'pet-poetry 0.1.0' doesn't have a license field
2025-06-14 16:16:11.968305227 +00:00:00 [WARN] crate 'pet-pyenv 0.1.0' doesn't have a license field
2025-06-14 16:16:12.012582525 +00:00:00 [WARN] crate 'pet-python-utils 0.1.0' doesn't have a license field
2025-06-14 16:16:12.030215813 +00:00:00 [WARN] crate 'pet-reporter 0.1.0' doesn't have a license field
2025-06-14 16:16:12.05208603 +00:00:00 [WARN] crate 'pet-telemetry 0.1.0' doesn't have a license field
2025-06-14 16:16:12.057382329 +00:00:00 [WARN] crate 'pet-venv 0.1.0' doesn't have a license field
2025-06-14 16:16:12.067522025 +00:00:00 [WARN] crate 'pet-virtualenv 0.1.0' doesn't have a license field
2025-06-14 16:16:12.074498712 +00:00:00 [WARN] crate 'pet-virtualenvwrapper 0.1.0' doesn't have a license field
2025-06-14 16:16:12.087936869 +00:00:00 [WARN] crate 'pet-windows-registry 0.1.0' doesn't have a license field
2025-06-14 16:16:12.096497219 +00:00:00 [WARN] crate 'pet-windows-store 0.1.0' doesn't have a license field
2025-06-14 16:17:28.981250119 +00:00:00 [WARN] unable to synthesize license expression for 'pet 0.1.0': no `license` specified, and no license files were found
2025-06-14 16:17:28.981369754 +00:00:00 [WARN] unable to synthesize license expression for 'pet-conda 0.1.0': no `license` specified, and no license files were found
2025-06-14 16:17:28.981489999 +00:00:00 [WARN] unable to synthesize license expression for 'pet-core 0.1.0': no `license` specified, and no license files were found
2025-06-14 16:17:28.981588764 +00:00:00 [WARN] unable to synthesize license expression for 'pet-env-var-path 0.1.0': no `license` specified, and no license files were found
2025-06-14 16:17:28.981688941 +00:00:00 [WARN] unable to synthesize license expression for 'pet-fs 0.1.0': no `license` specified, and no license files were found
2025-06-14 16:17:28.98180019 +00:00:00 [WARN] unable to synthesize license expression for 'pet-global-virtualenvs 0.1.0': no `license` specified, and no license files were found
2025-06-14 16:17:28.981893475 +00:00:00 [WARN] unable to synthesize license expression for 'pet-homebrew 0.1.0': no `license` specified, and no license files were found
2025-06-14 16:17:28.981973134 +00:00:00 [WARN] unable to synthesize license expression for 'pet-jsonrpc 0.1.0': no `license` specified, and no license files were found
2025-06-14 16:17:28.982083561 +00:00:00 [WARN] unable to synthesize license expression for 'pet-linux-global-python 0.1.0': no `license` specified, and no license files were found
2025-06-14 16:17:28.982208735 +00:00:00 [WARN] unable to synthesize license expression for 'pet-mac-commandlinetools 0.1.0': no `license` specified, and no license files were found
2025-06-14 16:17:28.982308693 +00:00:00 [WARN] unable to synthesize license expression for 'pet-mac-python-org 0.1.0': no `license` specified, and no license files were found
2025-06-14 16:17:28.982407808 +00:00:00 [WARN] unable to synthesize license expression for 'pet-mac-xcode 0.1.0': no `license` specified, and no license files were found
2025-06-14 16:17:28.982522173 +00:00:00 [WARN] unable to synthesize license expression for 'pet-pipenv 0.1.0': no `license` specified, and no license files were found
2025-06-14 16:17:28.982644973 +00:00:00 [WARN] unable to synthesize license expression for 'pet-pixi 0.1.0': no `license` specified, and no license files were found
2025-06-14 16:17:28.982765018 +00:00:00 [WARN] unable to synthesize license expression for 'pet-poetry 0.1.0': no `license` specified, and no license files were found
2025-06-14 16:17:28.982863112 +00:00:00 [WARN] unable to synthesize license expression for 'pet-pyenv 0.1.0': no `license` specified, and no license files were found
2025-06-14 16:17:28.982959382 +00:00:00 [WARN] unable to synthesize license expression for 'pet-python-utils 0.1.0': no `license` specified, and no license files were found
2025-06-14 16:17:28.983064278 +00:00:00 [WARN] unable to synthesize license expression for 'pet-reporter 0.1.0': no `license` specified, and no license files were found
2025-06-14 16:17:28.983157193 +00:00:00 [WARN] unable to synthesize license expression for 'pet-telemetry 0.1.0': no `license` specified, and no license files were found
2025-06-14 16:17:28.983262901 +00:00:00 [WARN] unable to synthesize license expression for 'pet-venv 0.1.0': no `license` specified, and no license files were found
2025-06-14 16:17:28.983362548 +00:00:00 [WARN] unable to synthesize license expression for 'pet-virtualenv 0.1.0': no `license` specified, and no license files were found
2025-06-14 16:17:28.983464549 +00:00:00 [WARN] unable to synthesize license expression for 'pet-virtualenvwrapper 0.1.0': no `license` specified, and no license files were found
2025-06-14 16:17:28.983569165 +00:00:00 [WARN] unable to synthesize license expression for 'pet-windows-registry 0.1.0': no `license` specified, and no license files were found
2025-06-14 16:17:28.983672228 +00:00:00 [WARN] unable to synthesize license expression for 'pet-windows-store 0.1.0': no `license` specified, and no license files were found
+ set +x
generate-licenses completed. See /build/source/assets/licenses.md
cargoBuildHook flags: -j 4 --target x86_64-unknown-linux-gnu --offline --profile release --package=zed --package=cli --package=remote_server
   Compiling proc-macro2 v1.0.95
   Compiling unicode-ident v1.0.18
   Compiling libc v0.2.172
   Compiling serde v1.0.219
   Compiling autocfg v1.4.0
   Compiling typeid v1.0.3
   Compiling cfg-if v1.0.0
   Compiling quote v1.0.40
   Compiling syn v2.0.101
   Compiling shlex v1.3.0
   Compiling lock_api v0.4.12
   Compiling version_check v0.9.5
   Compiling jobserver v0.1.33
   Compiling memchr v2.7.4
   Compiling cc v1.2.19
   Compiling typenum v1.18.0
   Compiling parking_lot_core v0.9.10
   Compiling generic-array v0.14.7
   Compiling getrandom v0.2.15
   Compiling libm v0.2.11
   Compiling once_cell v1.21.3
   Compiling itoa v1.0.15
   Compiling num-traits v0.2.19
   Compiling scopeguard v1.2.0
   Compiling slab v0.4.9
   Compiling crossbeam-utils v0.8.21
   Compiling allocator-api2 v0.2.21
   Compiling rand_core v0.6.4
   Compiling foldhash v0.1.5
   Compiling equivalent v1.0.2
   Compiling subtle v2.6.1
   Compiling thiserror v2.0.12
   Compiling pin-project-lite v0.2.16
   Compiling const-oid v0.9.6
   Compiling getrandom v0.3.2
   Compiling rustix v1.0.7
   Compiling crypto-common v0.1.6
   Compiling block-buffer v0.10.4
   Compiling futures-core v0.3.31
   Compiling digest v0.10.7
   Compiling ring v0.17.14
   Compiling serde_json v1.0.140
   Compiling synstructure v0.13.1
   Compiling bytes v1.10.1
   Compiling serde_derive v1.0.219
   Compiling zeroize_derive v1.4.2
   Compiling tracing-attributes v0.1.28
   Compiling tokio-macros v2.5.0
   Compiling futures-macro v0.3.31
   Compiling thiserror-impl v2.0.12
   Compiling zerofrom-derive v0.1.6
   Compiling pkg-config v0.3.32
   Compiling yoke-derive v0.7.5
   Compiling aho-corasick v1.1.3
   Compiling byteorder v1.5.0
   Compiling regex-syntax v0.8.5
   Compiling serde_fmt v1.0.3
   Compiling erased-serde v0.4.6
   Compiling smallvec v1.15.0
   Compiling bitflags v2.9.0
   Compiling value-bag-serde1 v1.11.1
   Compiling value-bag v1.11.1
   Compiling log v0.4.27
   Compiling hashbrown v0.15.3
   Compiling parking_lot v0.12.3
   Compiling indexmap v2.9.0
   Compiling either v1.15.0
   Compiling regex-automata v0.4.9
   Compiling zerovec-derive v0.10.3
   Compiling displaydoc v0.2.5
   Compiling cpufeatures v0.2.17
   Compiling futures-io v0.3.31
   Compiling anyhow v1.0.98
   Compiling heck v0.5.0
   Compiling zerocopy v0.8.24
   Compiling time-core v0.1.4
   Compiling rustix v0.38.44
   Compiling num-conv v0.1.0
   Compiling icu_locid_transform_data v1.5.1
   Compiling time-macros v0.2.22
   Compiling crunchy v0.2.3
   Compiling icu_provider_macros v1.5.0
   Compiling tiny-keccak v2.0.2
   Compiling ryu v1.0.20
   Compiling icu_properties_data v1.5.1
   Compiling icu_normalizer_data v1.5.1
   Compiling const-random-macro v0.1.16
   Compiling cmake v0.1.54
   Compiling ahash v0.8.11
   Compiling fs_extra v1.3.0
   Compiling dunce v1.0.5
   Compiling aws-lc-sys v0.29.0
   Compiling semver v1.0.26
   Compiling fastrand v2.3.0
   Compiling signal-hook-registry v1.4.5
   Compiling zeroize v1.8.1
   Compiling aws-lc-rs v1.13.1
   Compiling futures-sink v0.3.31
   Compiling mio v1.0.3
   Compiling socket2 v0.5.9
   Compiling tokio v1.44.2
   Compiling pin-utils v0.1.0
   Compiling stable_deref_trait v1.2.0
   Compiling tracing-core v0.1.33
   Compiling httparse v1.10.1
   Compiling rustls v0.23.26
   Compiling tracing v0.1.41
   Compiling iovec v0.1.4
   Compiling crc32fast v1.4.2
   Compiling bytes v0.4.12
   Compiling futures v0.1.31
   Compiling tokio-io v0.1.13
   Compiling futures-channel v0.3.31
   Compiling tinyvec_macros v0.1.1
   Compiling futures-task v0.3.31
   Compiling thiserror v1.0.69
   Compiling tinyvec v1.9.0
   Compiling futures-util v0.3.31
   Compiling fnv v1.0.7
   Compiling thiserror-impl v1.0.69
   Compiling linux-raw-sys v0.9.4
   Compiling const-random v0.1.18
   Compiling powerfmt v0.2.0
   Compiling zerocopy v0.7.35
   Compiling untrusted v0.9.0
   Compiling deranged v0.4.0
   Compiling sha2 v0.10.8
   Compiling bstr v1.12.0
   Compiling zerofrom v0.1.6
   Compiling num_threads v0.1.7
   Compiling yoke v0.7.5
   Compiling time v0.3.41
   Compiling ppv-lite86 v0.2.21
   Compiling zerovec v0.10.4
   Compiling percent-encoding v2.3.1
   Compiling hashbrown v0.14.5
   Compiling unicode-normalization v0.1.24
   Compiling num-integer v0.1.46
   Compiling tinystr v0.7.6
   Compiling writeable v0.5.5
   Compiling litemap v0.7.5
   Compiling form_urlencoded v1.2.1
   Compiling simd-adler32 v0.3.7
   Compiling icu_locid v1.5.0
   Compiling rustls v0.21.12
   Compiling tokio-util v0.7.14
   Compiling icu_collections v1.5.0
   Compiling icu_provider v1.5.0
   Compiling rand_chacha v0.3.1
   Compiling icu_locid_transform v1.5.0
   Compiling home v0.5.11
   Compiling adler2 v2.0.0
   Compiling linux-raw-sys v0.4.15
   Compiling miniz_oxide v0.8.8
   Compiling icu_properties v1.5.1
   Compiling rand v0.8.5
   Compiling utf8_iter v1.0.4
   Compiling utf16_iter v1.0.5
   Compiling write16 v1.0.0
   Compiling http v0.2.12
   Compiling icu_normalizer v1.5.0
   Compiling rustc_version v0.4.1
   Compiling parking v2.2.1
   Compiling zlib-rs v0.5.0
   Compiling libz-rs-sys v0.5.0
   Compiling idna_adapter v1.2.0
   Compiling hmac v0.12.1
   Compiling idna v1.0.3
   Compiling flate2 v1.1.1
   Compiling http-body v0.4.6
   Compiling concurrent-queue v2.5.0
   Compiling rustls-pki-types v1.12.0
   Compiling spin v0.9.8
   Compiling url v2.5.4
   Compiling http v1.3.1
   Compiling arrayvec v0.7.6
   Compiling same-file v1.0.6
   Compiling unicode-segmentation v1.12.0
   Compiling walkdir v2.5.0
   Compiling cfg_aliases v0.2.1
   Compiling event-listener v5.4.0
   Compiling clap_derive v4.5.32
   Compiling termcolor v1.4.1
   Compiling rustversion v1.0.20
   Compiling syn v1.0.109
   Compiling tempfile v3.20.0
   Compiling http-body v1.0.1
   Compiling base64ct v1.7.3
   Compiling vcpkg v0.2.15
   Compiling lazy_static v1.5.0
   Compiling bigdecimal v0.4.8
   Compiling rayon-core v1.12.1
   Compiling siphasher v1.0.1
   Compiling target-lexicon v0.13.2
   Compiling try-lock v0.2.5
   Compiling rust_decimal v1.37.1
   Compiling want v0.3.1
   Compiling phf_shared v0.11.3
   Compiling regex v1.11.1
   Compiling sha1 v0.10.6
   Compiling bytemuck_derive v1.9.3
   Compiling winnow v0.7.6
   Compiling tower-service v0.3.3
   Compiling cranelift-isle v0.116.1
   Compiling wasmparser v0.221.3
   Compiling atomic-waker v1.1.2
   Compiling phf_generator v0.11.3
   Compiling cranelift-codegen-shared v0.116.1
   Compiling sha1_smol v1.0.1
   Compiling openssl-probe v0.1.6
   Compiling outref v0.5.2
   Compiling vsimd v0.8.0
   Compiling uuid v1.16.0
   Compiling base64-simd v0.8.0
   Compiling cranelift-codegen-meta v0.116.1
   Compiling http-body-util v0.1.3
   Compiling rustls-webpki v0.101.7
   Compiling sct v0.7.1
   Compiling bytes-utils v0.1.4
   Compiling async-trait v0.1.88
   Compiling base64 v0.21.7
   Compiling rustls-pemfile v1.0.4
   Compiling aws-smithy-types v1.3.0
   Compiling cranelift-codegen v0.116.1
   Compiling h2 v0.3.26
   Compiling serde_urlencoded v0.7.1
   Compiling itertools v0.12.1
   Compiling wasmtime-versioned-export-macros v29.0.1
   Compiling httpdate v1.0.3
   Compiling hyper v0.14.32
   Compiling tokio-rustls v0.24.1
   Compiling rustls-native-certs v0.6.3
   Compiling heck v0.4.1
   Compiling aws-types v1.3.6
   Compiling toml_datetime v0.6.9
   Compiling serde_spanned v0.6.8
   Compiling utf8parse v0.2.2
   Compiling object v0.36.7
   Compiling hex v0.4.3
   Compiling toml_write v0.1.1
   Compiling toml_edit v0.22.26
   Compiling hyper-rustls v0.24.2
   Compiling anstyle-parse v0.2.6
   Compiling libsqlite3-sys v0.30.1
   Compiling num-bigint v0.4.6
   Compiling colorchoice v1.0.3
   Compiling is_terminal_polyfill v1.70.1
   Compiling anstyle v1.0.10
   Compiling rustls-webpki v0.103.1
   Compiling anstyle-query v1.1.2
   Compiling cpp_demangle v0.4.4
   Compiling anstream v0.6.18
   Compiling phf_macros v0.11.3
   Compiling aws-smithy-async v1.2.5
   Compiling strsim v0.11.1
   Compiling iana-time-zone v0.1.63
   Compiling chrono v0.4.41
   Compiling aws-smithy-runtime-api v1.7.4
   Compiling strum_macros v0.26.4
   Compiling terminal_size v0.4.2
   Compiling der v0.6.1
   Compiling encoding_rs v0.8.35
   Compiling clap_lex v0.7.4
   Compiling static_assertions v1.1.0
   Compiling crc-catalog v2.4.0
   Compiling crc v3.2.1
   Compiling clap_builder v4.5.37
   Compiling spki v0.6.0
   Compiling event-listener-strategy v0.5.4
   Compiling webpki-roots v0.26.8
   Compiling futures-lite v2.6.0
   Compiling crossbeam-queue v0.3.12
   Compiling tokio-stream v0.1.17
   Compiling futures-intrusive v0.5.0
   Compiling hashlink v0.10.0
   Compiling base64 v0.22.1
   Compiling paste v1.0.15
   Compiling sqlx-core v0.8.5
   Compiling pkcs8 v0.9.0
   Compiling clap v4.5.37
   Compiling wasmtime-fiber v29.0.1
   Compiling h2 v0.4.9
   Compiling futures-executor v0.3.31
   Compiling atoi v2.0.0
   Compiling crypto-bigint v0.4.9
   Compiling block-padding v0.3.3
   Compiling ff v0.12.1
   Compiling itertools v0.10.5
   Compiling enumflags2_derive v0.7.11
   Compiling nanorand v0.7.0
   Compiling leb128 v0.2.5
   Compiling prettyplease v0.2.32
   Compiling unicode-bidi v0.3.18
   Compiling unicode-properties v0.1.3
   Compiling base16ct v0.1.1
   Compiling unicode-width v0.2.0
   Compiling jiff v0.2.10
   Compiling codespan-reporting v0.12.0
   Compiling sec1 v0.3.0
   Compiling stringprep v0.1.5
   Compiling flume v0.11.1
   Compiling hyper v1.6.0
   Compiling prost-derive v0.9.0
   Compiling group v0.12.1
   Compiling inout v0.1.4
   Compiling zvariant_utils v3.2.0
   Compiling tokio-rustls v0.26.2
   Compiling proc-macro-crate v3.3.0
   Compiling hkdf v0.12.4
   Compiling md-5 v0.10.6
   Compiling memoffset v0.9.1
   Compiling unicode-xid v0.2.6
   Compiling dotenvy v0.15.7
   Compiling id-arena v2.2.1
   Compiling wasmtime-component-util v29.0.1
   Compiling whoami v1.6.0
   Compiling wit-parser v0.221.3
   Compiling sqlx-postgres v0.8.5
   Compiling zvariant_derive v5.4.0
   Compiling cipher v0.4.4
   Compiling elliptic-curve v0.12.3
   Compiling hyper-util v0.1.11
   Compiling sqlx-sqlite v0.8.5
   Compiling rfc6979 v0.3.1
   Compiling async-lock v3.4.0
   Compiling wasmtime v29.0.1
   Compiling aws-smithy-eventstream v0.60.8
   Compiling rustls-native-certs v0.8.1
   Compiling naga v25.0.1
   Compiling signature v1.6.4
   Compiling cranelift-bitset v0.116.1
   Compiling sync_wrapper v1.0.2
   Compiling wasmtime-component-macro v29.0.1
   Compiling async-task v4.7.1
   Compiling tower-layer v0.3.3
   Compiling tower v0.5.2
   Compiling cranelift-entity v0.116.1
   Compiling ecdsa v0.14.8
   Compiling hyper-rustls v0.27.5
   Compiling aws-smithy-http v0.62.0
   Compiling sqlx-macros-core v0.8.5
   Compiling aes v0.8.4
   Compiling wasmtime-wit-bindgen v29.0.1
   Compiling async-channel v2.3.1
   Compiling aws-credential-types v1.2.2
   Compiling polling v3.7.4
   Compiling nix v0.29.0
   Compiling crossbeam-epoch v0.9.18
   Compiling proc-macro2-diagnostics v0.10.1
   Compiling cobs v0.2.3
   Compiling ucd-trie v0.1.7
   Compiling pest v2.8.0
   Compiling postcard v1.1.1
   Compiling globset v0.4.16
   Compiling sqlx-macros v0.8.5
   Compiling async-io v2.4.0
   Compiling p256 v0.11.1
   Compiling aws-smithy-http-client v1.0.1
   Compiling prost v0.9.0
   Compiling enumflags2 v0.7.11
   Compiling strum v0.26.3
   Compiling aws-smithy-observability v0.1.2
   Compiling piper v0.2.4
   Compiling bytemuck v1.22.0
   Compiling euclid v0.22.11
   Compiling crypto-bigint v0.5.5
   Compiling gimli v0.31.1
   Compiling inherent v1.0.12
   Compiling trait-variant v0.1.2
   Compiling bumpalo v3.17.0
   Compiling rustc-hash v2.1.1
   Compiling endi v1.1.0
   Compiling num-bigint-dig v0.8.4
   Compiling yansi v1.0.1
   Compiling arbitrary v1.4.1
   Compiling zvariant v5.4.0
   Compiling cranelift-control v0.116.1
   Compiling regalloc2 v0.11.2
   Compiling aws-sigv4 v1.3.0
   Compiling lyon_geom v1.0.6
   Compiling aws-smithy-runtime v1.8.1
   Compiling blocking v1.6.1
   Compiling prost-types v0.9.0
   Compiling pest_meta v2.8.0
   Compiling rust-embed-utils v8.7.0
   Compiling crossbeam-deque v0.8.6
   Compiling cranelift-bforest v0.116.1
   Compiling phf v0.11.3
   Compiling async-attributes v1.1.2
   Compiling proc-macro-error-attr2 v2.0.0
   Compiling proc-macro-error2 v2.0.1
   Compiling aws-runtime v1.5.6
   Compiling rust-embed-impl v8.7.0
   Compiling pest_generator v2.8.0
   Compiling lyon_path v1.0.7
   Compiling ouroboros_macro v0.18.5
   Compiling aws-smithy-json v0.61.3
   Compiling rand_core v0.9.3
   Compiling async-stream-impl v0.3.6
   Compiling bit-vec v0.8.0
   Compiling regex-lite v0.1.6
   Compiling bit-set v0.8.0
   Compiling rand_chacha v0.9.0
   Compiling pest_derive v2.8.0
   Compiling sea-bae v0.2.1
   Compiling async-signal v0.2.10
   Compiling async-executor v1.13.1
   Compiling wasm-encoder v0.221.3
   Compiling wasmprinter v0.221.3
   Compiling half v2.6.0
   Compiling ordered-float v4.6.0
   Compiling spirv v0.3.0+sdk-1.3.268.0
   Compiling rustc-hash v1.1.0
   Compiling urlencoding v2.1.3
   Compiling xmlparser v0.13.6
   Compiling hexf-parse v0.2.1
   Compiling rustc-demangle v0.1.24
   Compiling wasmtime-environ v29.0.1
   Compiling aws-smithy-xml v0.60.9
   Compiling cranelift-frontend v0.116.1
   Compiling cranelift-native v0.116.1
   Compiling aws-smithy-query v0.60.7
   Compiling sea-query v0.32.4
   Compiling async-process v2.3.0
   Compiling sea-orm-macros v1.1.10
   Compiling rand v0.9.1
   Compiling sqlx v0.8.5
   Compiling itertools v0.13.0
   Compiling wasmtime-asm-macros v29.0.1
   Compiling data-encoding v2.9.0
   Compiling float_next_after v1.0.0
   Compiling utf-8 v0.7.6
   Compiling aliasable v0.1.3
   Compiling minimal-lexical v0.2.1
   Compiling event-listener v2.5.3
   Compiling deflate64 v0.1.9
   Compiling async-channel v1.9.0
   Compiling async-compression v0.4.22
   Compiling nom v7.1.3
   Compiling ouroboros v0.18.5
   Compiling tungstenite v0.26.2
   Compiling lyon_tessellation v1.0.15
   Compiling sea-query-binder v0.7.0
   Compiling rayon v1.10.0
   Compiling wasmtime-cranelift v29.0.1
   Compiling aws-sdk-sts v1.65.0
   Compiling async-global-executor v2.4.1
   Compiling aws-sdk-sso v1.64.0
   Compiling aws-sdk-ssooidc v1.65.0
   Compiling async-stream v0.3.6
   Compiling lyon_algorithms v1.0.5
   Compiling lyon_extra v1.0.3
   Compiling rust-embed v8.7.0
   Compiling memfd v0.6.4
   Compiling num-iter v0.1.45
   Compiling wasmtime-jit-icache-coherence v29.0.1
   Compiling wasmtime-math v29.0.1
   Compiling kv-log-macro v1.0.7
   Compiling sptr v0.3.2
   Compiling wasmtime-slab v29.0.1
   Compiling async-std v1.13.1
   Compiling aws-config v1.6.1
   Compiling handlebars v4.5.0
   Compiling lyon v1.0.1
   Compiling sea-orm v1.1.10
   Compiling async-tungstenite v0.29.1
   Compiling futures v0.3.31
   Compiling tokio-socks v0.5.2
   Compiling num-rational v0.4.2
   Compiling workspace-hack v0.1.0 (/build/source/tooling/workspace-hack)
   Compiling memmap2 v0.9.5
   Compiling nix v0.30.1
   Compiling pin-project-internal v1.1.10
   Compiling libloading v0.8.6
   Compiling serde_json_lenient v0.2.4
   Compiling async-fs v2.1.2
   Compiling convert_case v0.4.0
   Compiling derive_more v0.99.19
   Compiling async-net v2.0.0
   Compiling http_client v0.1.0 (/build/source/crates/http_client)
   Compiling fastrand v1.9.0
   Compiling waker-fn v1.2.0
   Compiling futures-lite v1.13.0
   Compiling pin-project v1.1.10
   Compiling serde_derive_internals v0.29.1
   Compiling schemars v0.8.22
   Compiling new_debug_unreachable v1.0.6
   Compiling smol v2.0.2
   Compiling schemars_derive v0.8.22
   Compiling dirs-sys v0.3.7
   Compiling dyn-clone v1.0.19
   Compiling dirs v4.0.0
   Compiling collections v0.1.0 (/build/source/crates/collections)
   Compiling dlib v0.5.2
   Compiling itertools v0.14.0
   Compiling unicase v2.8.1
   Compiling command-fds v0.3.1
   Compiling async_zip v0.0.17
   Compiling strum_macros v0.27.1
   Compiling wayland-sys v0.31.6
   Compiling slotmap v1.0.7
   Compiling take-until v0.2.0
   Compiling util v0.1.0 (/build/source/crates/util)
error[E0658]: use of unstable library feature `anonymous_pipe`
  --> crates/util/src/shell_env.rs:79:32
   |
79 |     let (mut reader, writer) = std::io::pipe()?;
   |                                ^^^^^^^^^^^^^
   |
   = note: see issue #127154 <https://github.com/rust-lang/rust/issues/127154> for more information

   Compiling wayland-backend v0.3.8
For more information about this error, try `rustc --explain E0658`.
error: could not compile `util` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
error: Cannot build '/nix/store/kiic6k3kcwi90k6drz1052b0xwylla8l-zed-editor-0.190.6.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/cvwwm66yxg9kz9qkz7zm5ra3hkbs2cqv-zed-editor-0.190.6-remote_server
         /nix/store/yc0kyklhd57bxv63q874warspi6jkkdc-zed-editor-0.190.6
       Last 25 log lines:
       >    Compiling dyn-clone v1.0.19
       >    Compiling dirs v4.0.0
       >    Compiling collections v0.1.0 (/build/source/crates/collections)
       >    Compiling dlib v0.5.2
       >    Compiling itertools v0.14.0
       >    Compiling unicase v2.8.1
       >    Compiling command-fds v0.3.1
       >    Compiling async_zip v0.0.17
       >    Compiling strum_macros v0.27.1
       >    Compiling wayland-sys v0.31.6
       >    Compiling slotmap v1.0.7
       >    Compiling take-until v0.2.0
       >    Compiling util v0.1.0 (/build/source/crates/util)
       > error[E0658]: use of unstable library feature `anonymous_pipe`
       >   --> crates/util/src/shell_env.rs:79:32
       >    |
       > 79 |     let (mut reader, writer) = std::io::pipe()?;
       >    |                                ^^^^^^^^^^^^^
       >    |
       >    = note: see issue #127154 <https://github.com/rust-lang/rust/issues/127154> for more information
       >
       >    Compiling wayland-backend v0.3.8
       > For more information about this error, try `rustc --explain E0658`.
       > error: could not compile `util` (lib) due to 1 previous error
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run:
         nix log /nix/store/kiic6k3kcwi90k6drz1052b0xwylla8l-zed-editor-0.190.6.drv

```

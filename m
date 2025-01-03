From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Fri, 03 Jan 2025 13:19:01 +0000
Message-ID: <368739.c2569211451@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2569211451
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Copy-paste probably suffers because /tmp is on the same / partition.

I see..

> I suspect your reproduction is highly dependent on which directory metadata goes where on your BtrFS right now to lock up allocations…

umm.. could you dumb it down for me?

> But nice that you found something to remove which was removable (it's sometimes complicated with CoW) and also unblocked the situation.

😊

> Can you do GC and balance now?

Uh-oh..

I can successfully do GC
```
[Kihsir@NixOS:~]$ sudo nix-collect-garbage -d
[sudo] password for Kihsir: 
removing old generations of profile /nix/var/nix/profiles/per-user/root/channels
removing profile version 16
removing profile version 17
removing profile version 18
removing old generations of profile /nix/var/nix/profiles/system
removing profile version 65
removing old generations of profile /nix/var/nix/profiles/per-user/root/channels
finding garbage collector roots...
removing stale link from '/nix/var/nix/gcroots/auto/pl00n4qijgdbydh0ikcjkqxvpp4qyswk' to '/nix/var/nix/profiles/system-65-link'
removing stale link from '/nix/var/nix/gcroots/auto/xw9izvwrzv6rry77whfn971wvlc1a1rc' to '/nix/var/nix/profiles/per-user/root/channels-16-link'
removing stale link from '/nix/var/nix/gcroots/auto/nq1c63sxxzsfi0cj1r776zvqm4m34p09' to '/nix/var/nix/profiles/per-user/root/channels-17-link'
removing stale link from '/nix/var/nix/gcroots/auto/q2jkvis5gzrl5xyzbz0q8syhnzhv9iki' to '/nix/var/nix/profiles/per-user/root/channels-18-link'
removing stale link from '/nix/var/nix/gcroots/auto/m96a1kh2mx3rvc18hrw9llsiz7avi08l' to '/tmp/nix-build-61991-0/result'
removing stale link from '/nix/var/nix/gcroots/auto/rbi4snksi2rc3n5cjm5c1azr3gwrqza1' to '/tmp/nixos-rebuild.4gPx6Y/nix.drv'
removing stale link from '/nix/var/nix/gcroots/auto/mrw6191krqp5qxzifkmq30780dzly3lc' to '/tmp/nixos-rebuild.4gPx6Y/nix'
removing stale link from '/nix/var/nix/gcroots/auto/xzy1wqhqcpjklx609y343dgpngbwk7j2' to '/tmp/nix-build-62252-0/result'
removing stale link from '/nix/var/nix/gcroots/auto/97shh8yf11qr719ld6syxdasxggwmc1j' to '/tmp/nix-build-85799-0/result'
removing stale link from '/nix/var/nix/gcroots/auto/z10hbr1hgimcl9gqaim0vx4w7nabnxv2' to '/tmp/nixos-rebuild.F1WDeK/nix.drv'
removing stale link from '/nix/var/nix/gcroots/auto/m0j5swmqa7l28sdb9y70jhzkqmcns8qb' to '/tmp/nixos-rebuild.F1WDeK/nix'
removing stale link from '/nix/var/nix/gcroots/auto/56yfqlpdh9vc5kqdgkykw3m9d7yddp5r' to '/tmp/nix-build-85861-0/result'
deleting garbage...
deleting '/nix/store/ymsi5688nmjkzc7m596sz57hy6815qa7-nixos.drv'
deleting '/nix/store/gp1xgbnbapdh8diqz2scpygn69cjvlkg-nixexprs.tar.xz'
deleting '/nix/store/6m496jfk69hfiqxajj3pbh4091h8nqap-user-environment.drv'
deleting '/nix/store/60lryv8k9xfp55r3f5f03azkyi1pha38-user-environment'
deleting '/nix/store/z4sj61n7hai1llsx61svzhi2mag8zc0f-env-manifest.nix'
deleting '/nix/store/vmy84j08312bxyi3fj260403acsvxl6z-nixos'
deleting '/nix/store/pfcgynf7ibgi5pavdj415d6jgbyiwxyz-nixpkgs.drv'
deleting '/nix/store/sa1c63vgis3d48fr3rqbfaknaawkrx8s-nixexprs.tar.xz'
deleting '/nix/store/8f4mwimmd7w63wx18f0d86w7vl4lby81-user-environment.drv'
deleting '/nix/store/18y0lls420jba0bpzjvh47gnzs0d0883-user-environment'
deleting '/nix/store/9364vk566gxqqi7z89dndwn2vda281pq-env-manifest.nix'
deleting '/nix/store/954r468cj04jj70pllh0m14dck004khk-nixpkgs'
deleting '/nix/store/vk0g3jpmzf75rryfczkpdbb2wfflbdw0-nixos-unstable'
deleting '/nix/store/l35r64fc5sadzziai3m1xams2vv5va3i-nixpkgs-unstable'
deleting '/nix/store/f2hk20im2kb5xqglv2fpy2lzkn0f4ij2-nixpkgs.drv'
deleting '/nix/store/d42qa4a1hvad9fy0p8drn1hlgl2r1yr9-user-environment'
deleting '/nix/store/b94qbs1vairk2i1c3p7000kfwbgs0qli-nixexprs.tar.xz'
deleting '/nix/store/4rwf9z2fgdd69cs1jk6208s4ssqwn2vc-user-environment.drv'
deleting '/nix/store/7i0151syrq7vfvplspp2dzmxxf117d08-env-manifest.nix'
deleting '/nix/store/zga89k0wph2z6kzvw1pf84gbqh81lhaf-nixpkgs'
deleting '/nix/store/d0gfdcag8bxzvg7ww4s7px4lf8sxisyx-stdenv-linux'
deleting '/nix/store/4ig84cyqi6qy4n0sanrbzsw1ixa497jx-stdenv-linux'
deleting '/nix/store/d29r1bdmlvwmj52apgcdxfl1mm9c5782-update-autotools-gnu-config-scripts-hook'
deleting '/nix/store/1m67ipsk39xvhyqrxnzv2m2p48pil8kl-gnu-config-2024-01-01'
deleting '/nix/store/6fh284hiym458bvsrprpvf00ldg1md3r-install-shell-files'
deleting '/nix/store/fp6cjl1zcmm6mawsnrb5yak1wkz2ma8l-gnumake-4.4.1'
deleting '/nix/store/c4rj90r2m89rxs64hmm857mipwjhig5d-file-5.46'
deleting '/nix/store/srfxqk119fijwnprgsqvn68ys9kiw0bn-patchelf-0.15.0'
deleting '/nix/store/v8a7hfqcp99xd7s6h6w36cgrsw21r6p6-xonsh-0.19.0.drv'
deleting '/nix/store/c0r06p6kydgcclglh7y96q9hf87lv4bk-python3-3.12.8-env.drv'
deleting '/nix/store/l27hcs07cbnkwqnq6pz77ql7alnjpwnn-python3.12-xonsh-0.19.0.drv'
deleting '/nix/store/xbsb970s8h266zgqlb00693ahzf18kc8-python3.12-pyte-0.8.2.drv'
deleting '/nix/store/7126n0bpbv75dl3wx7551c0ks4yy9mb4-source.drv'
deleting '/nix/store/q0bj74mr8mmxd0171c15kjdwlw1x13rf-unit-script-network-local-commands-start.drv'
deleting '/nix/store/a4ckg47hc4g2qnhqvllipmmswyj9hx2n-glibc-2.40-36-source.drv'
deleting '/nix/store/hgigx5lpwbpnwyxwab81qsmg8vn8j717-firefox_versions.json'
deleting '/nix/store/kg6a3bras9j56i6zwkvv5172ynnq9cd1-firefox-135.0a1.en-US.linux-x86_64.buildhub.json'
deleting '/nix/store/9a7p3zcw38b445bj3d2rw6mas2yfkaa2-firefox-135.0a1.en-US.linux-x86_64.checksums'
deleting '/nix/store/z5dvh5ffx1b9492r2j2ib8r1xyk4lgpp-ensure-all-wrappers-paths-exist'
deleting '/nix/store/iykmj9bjx0maavkgn3h9667qpirbw733-check-sshd-config'
deleting '/nix/store/wf5zj2gbib3gjqllkabxaw4dh0gzcla3-builder.pl'
deleting '/nix/store/iaarrcvwrm14085hkwj4ymy5ppi4zkis-amd-ucode-20241210'
deleting '/nix/store/h9ay2f44jix4zlj83xrv01xklsbfvpmw-dummy-xdg-mime-dirs1'
deleting '/nix/store/w5pqhrxgpi2zj9bzaggij4r7xamy6zyp-dummy-xdg-mime-dirs2'
deleting '/nix/store/8ivhyn1qjccdgb0b5f9r218a1mm189q7-busybox-1.36.1'
deleting '/nix/store/5f5linrxzhhb3mrclkwdpm9bd8ygldna-curl-8.11.0-dev'
deleting '/nix/store/agvks3qmzja0yj54szi3vja6vx3cwkkw-curl-8.11.0-man'
deleting '/nix/store/myxrz643gbkrybfyad765hyqg37p8099-extra-hosts'
deleting '/nix/store/i6xvq9ml1akqldpn23vzi5h1h1msy086-extra-hwdb-file'
deleting '/nix/store/lbm230i0l9ws2nqfvkjlk7pmyrxk05ra-extra-udev-rules'
deleting '/nix/store/9cdcy8k4zp8zm03kpqf49xghfk1c451l-make-shell-wrapper-hook'
deleting '/nix/store/0nmsi40rfxgv5r2c7673c9lv42rxvpb3-wrap-gapps-hook'
deleting '/nix/store/ba8g7jzqh1ispk24ml5qlr7m9zvjw0bg-make-binary-wrapper-hook'
deleting '/nix/store/qj9sknibkcml9b4v8gwljh4ph3yg9ssb-die-hook'
deleting '/nix/store/zb3006ch1sxashxhfvvcwbyrbs129mzi-extract-binary-wrapper-cmd'
deleting '/nix/store/iivsc2vg77qyjaravxxp23xni4igpvmk-ipv6-privacy-extensions.rules'
deleting '/nix/store/fj63hmcs9mx87xmlk7nbmka0kc5dji1b-documentation-highlighter'
deleting '/nix/store/ckl47w38za6d1jhnq1lpbwkvv02qllrz-ipv6-privacy-extensions.rules'
deleting '/nix/store/zb22nh2flj3lr8bsxvhpkf7k86rf1l3p-localhost-hosts'
deleting '/nix/store/hpp04ky1msrc16ccnyci9hbivazb7m0n-egl-wayland-1.1.17-dev'
deleting '/nix/store/cqgqzidp0ckbwkzncxhr5f39xyhnd3h2-eglexternalplatform-1.2'
deleting '/nix/store/rckfjiqi7i7mf7a6lxibgh6qnz3nc4ab-alsa-lib-1.2.13-dev'
deleting '/nix/store/izxwf2w2l23pzikngl86zbcmlih1ap1p-policies.json'
deleting '/nix/store/nn0dvrb15qcia5s4033n4dnwfh0fvk5y-string-hosts'
deleting '/nix/store/pihp3v6w3jkkd3knsw1yxpjp0h2951f0-auto-patchelf-hook'
deleting '/nix/store/7y4kj0cxj5knj1lrzgir18rakbivv2c1-binutils-wrapper-2.43.1'
deleting '/nix/store/sym9yd4ydqxlk99l8yl2jfdadh2ny0yy-expand-response-params'
deleting '/nix/store/yxcw7ajngmhw8mvv4r4k10jm11ma2l3x-stage-2-init.sh'
deleting '/nix/store/wr56cgmgl9yvv9bwi9xa85n1vrg7ijn0-unit-console-getty.service-disabled'
deleting '/nix/store/lgpa2pza2dlharmpzy1xjpcsl34xrq71-unit-pipewire.service-disabled'
deleting '/nix/store/va4rczfhy2lcryqpf37zi6rkialk2zgx-unit-pipewire.socket-disabled'
deleting '/nix/store/c3cp9axgl1ghshfn17fjsgq70s5d91rc-unit-wireplumber.service-disabled'
deleting '/nix/store/kq6nj8bjxkdvw1s0qsyld4h0pj0b9k26-font-alias-1.0.5'
deleting '/nix/store/l6i4iwrsa4adqxg1cyxdb6mlfd0n414r-font-util-1.4.1'
deleting '/nix/store/w1lc6r2zy35sgg64xfiqnlyhsb4i8wqs-getconf-glibc-2.40-36'
deleting '/nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116'
deleting '/nix/store/l89iqc7am6i60y8vk507zwrzxf0wcd3v-gcc-14-20241116'
deleting '/nix/store/xmbv8s4p4i4dbxgkgdrdfb0ym25wh6gk-isl-0.20'
deleting '/nix/store/2a3anh8vl3fcgk0fvaravlimrqawawza-libmpc-1.3.1'
deleting '/nix/store/qs22aazzrdd4dnjf9vffl0n31hvls43h-mpfr-4.2.1'
deleting '/nix/store/kryrg7ds05iwcmy81amavk8w13y4lxbs-gmp-6.3.0'
deleting '/nix/store/4nrxcmjis6bahcr6gphczjfhz12f2vnd-jq-1.7.1-dev'
deleting '/nix/store/kz2jrylr6pv9fzvkx8xw3mm4y8nk5ph5-kmod-31-dev'
deleting '/nix/store/8xxz3zmhii2mw570nqdazijng8h16cj6-libXdmcp-1.1.5-dev'
deleting '/nix/store/ybhnafgxj1zx5jhyx08i1vghm6v8y0vl-libtirpc-1.3.6-dev'
deleting '/nix/store/w8hmp439nydihsmvgl4m9x5ki7hq7kpk-firefox-nightly.desktop'
deleting '/nix/store/8skmh9rh55inx3sqj59br860fqm7pa14-libXres-1.2.2-dev'
deleting '/nix/store/i1admq5da3glfmpdy2nd92bs6ycjc920-libepoxy-1.5.10-dev'
deleting '/nix/store/w2kgsyycqk3s0pyf6g3bfzrb922kpbd2-glu-9.0.3-dev'
deleting '/nix/store/66j4zj5gzfmk7ws34sx5877yhs44w46s-libxkbfile-1.1.3-dev'
deleting '/nix/store/ckqaamnjzciyl1wgmh99cjlpdjmzvaiz-libxslt-1.1.42-bin'
deleting '/nix/store/kgvisnggngawlvxc2m1i4492nxvyr77q-lndir-1.0.5'
deleting '/nix/store/fv7gpnvg922frkh81w5hkdhpz0nw3iiz-mirrors-list'
deleting '/nix/store/w33p46xlfrwllsxmih039xinl18475f5-mkfontscale-1.2.3'
deleting '/nix/store/x03mjshc8nydcznqza7hbybjhgvfbc6g-libXaw-1.0.16-dev'
deleting '/nix/store/c87925sbvpdl62wzpqva5pb1c1358cs3-libXaw-1.0.16'
deleting '/nix/store/5wjwj5zz4nrzg861bhbcwj2k2hm5gkbg-libXpm-3.5.17-dev'
deleting '/nix/store/gwab4yi874brl5h1gcxxpis0ignxs4ah-libXpm-3.5.17-bin'
deleting '/nix/store/dz97fw51rm5bl9kz1vg0haj1j1a7r1mr-nghttp2-1.64.0-dev'
deleting '/nix/store/grixvx878884hy8x3xs0c0s1i00j632k-nghttp2-1.64.0'
deleting '/nix/store/p123cq20klajcl9hj8jnkjip5nw6awhz-curl-8.11.0-bin'
deleting '/nix/store/pkc7mb4a4qvyz73srkqh4mwl70w98dsv-curl-8.11.0'
deleting '/nix/store/qcghigzrz56vczwlzg9c02vbs6zr9jkz-nghttp2-1.64.0-lib'
deleting '/nix/store/byvgvqlh007flwk940c99zfgzrjg0zsg-ninja-1.12.1'
deleting '/nix/store/1yjg1h05kawiczaw89gim3zm2ny4g8sf-nixos-test-driver-docstrings'
deleting '/nix/store/d7zhcrcc7q3yfbm3qkqpgc3daq82spwi-libssh2-1.11.1-dev'
deleting '/nix/store/kqm7wpqkzc4bwjlzqizcbz0mgkj06a9x-openssl-3.3.2-dev'
deleting '/nix/store/qq5q0alyzywdazhmybi7m69akz0ppk05-openssl-3.3.2-bin'
deleting '/nix/store/b56mswksrql15knpb1bnhv3ysif340kd-krb5-1.21.3-dev'
deleting '/nix/store/milph81dilrh96isyivh5n50agpx39k2-krb5-1.21.3'
deleting '/nix/store/v9c1s50x7magpiqgycxxkn36avzbcg0g-krb5-1.21.3-lib'
deleting '/nix/store/8675pnfr4fqnwv4pzjl67hdwls4q13aa-libssh2-1.11.1'
deleting '/nix/store/9l9n7a0v4aibcz0sgd0crs209an9p7dz-openssl-3.3.2'
deleting '/nix/store/6nl0s7dr1q9nn3650vx606nxk4kzrms3-options.json'
deleting '/nix/store/jww5y4y2pd61mh7lgf07amq83ila3k5f-options.json'
deleting '/nix/store/0k0sa36zw15rdmfamjwskiaffa84kiv3-patchelf-0.18.0-unstable-2024-11-18'
deleting '/nix/store/1a2m8fdsz59vczks7bzbrx955mr52vpc-perl-5.40.0-env'
deleting '/nix/store/8nc8ws6hc0ypkp8nalv890la0cgh0di9-perl5.40.0-Config-IniFiles-3.000003'
deleting '/nix/store/r9l32nn8xv67p2syzpfyv1gg9g4w6l9m-perl5.40.0-IO-Stringy-2.113'
deleting '/nix/store/ixwyfddsia31qxchy5rjm3nz0j0f4011-systemd-256.8-dev'
deleting '/nix/store/9sprjp4mliklys34xvzcv4z12idasivz-systemd-boot'
deleting '/nix/store/z67xxbk8aq9278zzlry76k1apl828ajl-systemd-default-tmpfiles'
deleting '/nix/store/p0ssg9dhg5s5bkilkn44s77y59m79mya-nuke-references'
deleting '/nix/store/5i4nwjkw306z2i75gqh0xgqc8hvmjmn6-texinfo-7.1.1'
deleting '/nix/store/bwwcm2rgbx513y8sd06br7xbmll3na3w-egl-wayland-1.1.17'
deleting '/nix/store/pfi8kgbn9sadlrrx5a7y2pascrf371a9-wayland-scanner-1.23.1-dev'
deleting '/nix/store/kfyq3zaa9wnd3jkyz8bdwg4sdqpbpj5s-wayland-scanner-1.23.1'
deleting '/nix/store/qqzq7ci4iqlaiicfph4hhh58vfb0i9ck-wayland-scanner-1.23.1-bin'
deleting '/nix/store/nbyhwxv8mk2dim39pyz7rpgbi4kqxags-libXmu-1.2.1-dev'
deleting '/nix/store/mfkfh5cq421ky28z3q2sa1f1m5rv3w98-libxshmfence-1.3.2-dev'
deleting '/nix/store/y15a1rwx3wskjld4f5bl1s972axidsww-xtrans-1.5.1'
deleting '/nix/store/azp0cx1qflphy16pdy7gmp4i2q767g8x-xwayland-24.1.4.tar.xz'
deleting '/nix/store/jfl8wq4mm6srlxv2702hvjhw0v6cw0d1-libunwind-1.8.1-dev'
deleting '/nix/store/1lrvrfkb4mskwhyf8b4krkxc89azccad-libdecor-0.2.2-dev'
deleting '/nix/store/9r6pzy7b6v98s1dwh2bizvcjb4rigq79-firefox-135.0a1.en-US.linux-x86_64.tar.xz.asc'
deleting '/nix/store/83g19nx1axgwz5w21bf511nd1w5l2qz6-KEY'
deleting '/nix/store/dbiz4jcs87kv0w42vc0jmp51184mgs3h-firefox-135.0a1.en-US.linux-x86_64.tar.xz'
deleting '/nix/store/1pyks99k77z5sp5g9mv2wvynihw3zw8k-options.json'
deleting '/nix/store/73a9v6pmgq8r0pvycqlxy3b18pwv65nr-mesa-24.3.2-dev'
deleting '/nix/store/2b4nwr50g08b1j5c1ixbf419sjp33kdc-meson-1.6.0'
deleting '/nix/store/4xfk14f1xjbwc0pdqyi7qc37l3s9dvgi-nixos-render-docs-0.0'
deleting '/nix/store/n4cyx9c6fwm48xb8i3m5wk8apb6ib3px-python3.12-mdit-py-plugins-0.4.2'
deleting '/nix/store/qffmg51rnap0b9x1paqrhm0x41bjayzh-python3.12-markdown-it-py-3.0.0'
deleting '/nix/store/f3a35ljg6yaxf4cxb5fqc562r3v978x7-python3.12-mdurl-0.1.2'
deleting '/nix/store/ya9926d70aq2xjq44a0pnqs8sp2v7vry-auto-patchelf-0-unstable-2024-08-14'
deleting '/nix/store/afp9bxkchnf3c4b3232r70abjxswfdyx-python3-3.12.8-env'
deleting '/nix/store/9b5fjaw8nd9927bqrwfmg6165489i4pi-python3.12-pyelftools-0.31'
deleting '/nix/store/x2z325bbmkq8c59p8rj9rcvsqnr1j38d-activation-script'
deleting '/nix/store/15qa3chi0ycwvyq257p3h6cbl6gs5i6j-dbus-glib-0.112-dev'
deleting '/nix/store/14hq85v2q1nccqd5h7kjbf9k1xgqklz8-boot.json'
deleting '/nix/store/3cfms9zynbgniyjfyi0idnahfwnql7wd-nixpkgs-unstable'
deleting unused links...
note: currently hard linking saves 0.00 MiB
151 store paths deleted, 1017.28 MiB freed
```

However i still cant do `balance`

```
sudo btrfs balance start -dusage=1 -musage=1 /
ERROR: error during balancing '/': No space left on device
There may be more info in syslog - try dmesg | tail
```

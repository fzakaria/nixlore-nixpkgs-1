From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: coreutils
Date: Fri, 12 Apr 2024 18:44:04 +0000
Message-ID: <303680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303680
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

1. Run `nix shell nixpkgs#coreutils`
2. An error occurs

### Build log

https://gist.github.com/Pandapip1/51223b7b81b00d156bbfaa559b7fd4d0

### Additional context

`nix` is installed as a standalone binary. There is custom configuration:
```console
gavinjohn@login:~ $ cat ~/.config/nix/nix.conf 
experimental-features = nix-command flakes
use-xdg-base-directories = true
require-sigs = false
store = local?store=/ref/djslab/software/nix/store&state=/ref/djslab/software/nix/state&log=/scratch/djslab/nix/log
ssl-cert-file = /etc/ssl/certs/ca-bundle.crt
substituters = https://cache.nixos.org/
trusted-substituters = https://cache.nixos.org/
fallback = true
http-connections = 0
gavinjohn@login:~ $ cat ~/.config/nix/channels
https://nixos.org/channels/nixpkgs-unstable nixpkgs
```
The test that fails is `tests/df/total-verify.sh`:
```
FAIL: tests/df/total-verify
===========================

Filesystem                                                           1K-blocks          Used     Available Use% Mounted on
192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ 4817648218112 3521079906304 1296568311808  74% /
/dev/sda7                                                            446590920       3291740     443299180   1% /build
devtmpfs                                                             395599444             0     395599444   0% /dev/kvm
none                                                                 395616896             0     395616896   0% /dev/shm
Filesystem                                                          512-blocks          Used     Available Capacity Mounted on
192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ 9635296436224 7042159812608 2593136623616      74% /
/dev/sda7                                                            893181840       6583752     886598088       1% /build
devtmpfs                                                             791198888             0     791198888       0% /dev/kvm
none                                                                 791233792             0     791233792       0% /dev/shm
total                                                            9637772050744 7042166396360 2595605654384      74% -
Filesystem                                                           Inodes      IUsed     IFree IUse% Mounted on
192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ 1064131782          -         -     - /
/dev/sda7                                                         223404544       5140 223399404    1% /build
devtmpfs                                                           98899861        539  98899322    1% /dev/kvm
none                                                               98904223          1  98904222    1% /dev/shm
total                                                            1485340410 1064137462 421202948   72% -
5680  != 1064137462 at check-df line 15, <> line 6.
1180 1140 0:50 /djslab/software/nix/store/pp0nm1q8d5njp8cc9x8kf5xnwmvllb34-coreutils-9.4.drv.chroot / rw,noatime,nodiratime - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1181 1180 0:50 /djslab/software/nix/store/pp0nm1q8d5njp8cc9x8kf5xnwmvllb34-coreutils-9.4.drv.chroot/ref/djslab/software/nix/store /ref/djslab/software/nix/store rw,noatime,nodiratime shared:290 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1182 1181 0:50 /djslab/software/nix/store/040ygvxb4a56v0jyvvvh9z9ladrvk17x-gmp-with-cxx-6.3.0 /ref/djslab/software/nix/store/040ygvxb4a56v0jyvvvh9z9ladrvk17x-gmp-with-cxx-6.3.0 rw,noatime,nodiratime shared:291 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1183 1181 0:50 /djslab/software/nix/store/0cysp5a79sfrmxjvv7rmxy9hf7hflchc-libtool-2.4.7-lib /ref/djslab/software/nix/store/0cysp5a79sfrmxjvv7rmxy9hf7hflchc-libtool-2.4.7-lib rw,noatime,nodiratime shared:316 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1184 1181 0:50 /djslab/software/nix/store/0znimakfaw4pv5v04j1sn56ydl5qgrml-glibc-2.39-5-dev /ref/djslab/software/nix/store/0znimakfaw4pv5v04j1sn56ydl5qgrml-glibc-2.39-5-dev rw,noatime,nodiratime shared:317 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1185 1181 0:50 /djslab/software/nix/store/1c75jl7ck7k0xcb5q8ldp71hnwqwrcib-zlib-1.3.1 /ref/djslab/software/nix/store/1c75jl7ck7k0xcb5q8ldp71hnwqwrcib-zlib-1.3.1 rw,noatime,nodiratime shared:318 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1186 1181 0:50 /djslab/software/nix/store/1slkkzjjfkjg9npbwifb1f4wfz2qyfys-bash-5.2p26 /ref/djslab/software/nix/store/1slkkzjjfkjg9npbwifb1f4wfz2qyfys-bash-5.2p26 rw,noatime,nodiratime shared:319 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1187 1181 0:50 /djslab/software/nix/store/1yhrzcddbka3xawazzvgkiz7fbhm8sbx-libidn2-2.3.7 /ref/djslab/software/nix/store/1yhrzcddbka3xawazzvgkiz7fbhm8sbx-libidn2-2.3.7 rw,noatime,nodiratime shared:320 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1188 1181 0:50 /djslab/software/nix/store/34k9dr5m8lkx8iiwhxv6cbd714kq1cyh-patchelf-0.15.0 /ref/djslab/software/nix/store/34k9dr5m8lkx8iiwhxv6cbd714kq1cyh-patchelf-0.15.0 rw,noatime,nodiratime shared:359 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1189 1181 0:50 /djslab/software/nix/store/36c4c0hgrn1sc2nq6d0sy0f71hnlfrqc-bootstrap-stage4-stdenv-linux /ref/djslab/software/nix/store/36c4c0hgrn1sc2nq6d0sy0f71hnlfrqc-bootstrap-stage4-stdenv-linux rw,noatime,nodiratime shared:360 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1190 1181 0:50 /djslab/software/nix/store/3ddr3f83dl0sg5l5jr70cb17faz4kqhm-move-lib64.sh /ref/djslab/software/nix/store/3ddr3f83dl0sg5l5jr70cb17faz4kqhm-move-lib64.sh rw,noatime,nodiratime shared:370 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1191 1181 0:50 /djslab/software/nix/store/4gynv5pm44czwvrvldgca2v63426zk1g-bootstrap-stage4-gcc-wrapper-13.2.0 /ref/djslab/software/nix/store/4gynv5pm44czwvrvldgca2v63426zk1g-bootstrap-stage4-gcc-wrapper-13.2.0 rw,noatime,nodiratime shared:378 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1192 1181 0:50 /djslab/software/nix/store/4mhmjpjmqk4qavvhmgn1pl8ig04i2hvq-isl-0.20 /ref/djslab/software/nix/store/4mhmjpjmqk4qavvhmgn1pl8ig04i2hvq-isl-0.20 rw,noatime,nodiratime shared:385 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1193 1181 0:50 /djslab/software/nix/store/4rh902lh1kr2ykkksfpff1aphm784gza-gettext-0.21.1 /ref/djslab/software/nix/store/4rh902lh1kr2ykkksfpff1aphm784gza-gettext-0.21.1 rw,noatime,nodiratime shared:386 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1194 1181 0:50 /djslab/software/nix/store/51cpakihb53fs1mkm0ysgj4y11j6lqcp-strip.sh /ref/djslab/software/nix/store/51cpakihb53fs1mkm0ysgj4y11j6lqcp-strip.sh rw,noatime,nodiratime shared:387 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1195 1181 0:50 /djslab/software/nix/store/5k65ir7pb51mnpspaqn5a1jkyy7ai0hq-multiple-outputs.sh /ref/djslab/software/nix/store/5k65ir7pb51mnpspaqn5a1jkyy7ai0hq-multiple-outputs.sh rw,noatime,nodiratime shared:388 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1196 1181 0:50 /djslab/software/nix/store/5wkg985xl5991g26l4694dv30fw9lrfk-xz-5.4.6-bin /ref/djslab/software/nix/store/5wkg985xl5991g26l4694dv30fw9lrfk-xz-5.4.6-bin rw,noatime,nodiratime shared:389 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1197 1181 0:50 /djslab/software/nix/store/624rwlvrhfcpnvfncmf1wlw8q95yghff-file-5.45-dev /ref/djslab/software/nix/store/624rwlvrhfcpnvfncmf1wlw8q95yghff-file-5.45-dev rw,noatime,nodiratime shared:390 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1198 1181 0:50 /djslab/software/nix/store/8bixzfsdc0rm163li7ij91ad6xyl9n9i-xz-5.4.6-bin /ref/djslab/software/nix/store/8bixzfsdc0rm163li7ij91ad6xyl9n9i-xz-5.4.6-bin rw,noatime,nodiratime shared:391 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1199 1181 0:50 /djslab/software/nix/store/8i6yw7y37l9nxcx1310hz8501g1d6ck9-libmpc-1.3.1 /ref/djslab/software/nix/store/8i6yw7y37l9nxcx1310hz8501g1d6ck9-libmpc-1.3.1 rw,noatime,nodiratime shared:392 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1200 1181 0:50 /djslab/software/nix/store/90r8f0flqfa7pnzcvsq6njwjd8mdrf9x-file-5.45 /ref/djslab/software/nix/store/90r8f0flqfa7pnzcvsq6njwjd8mdrf9x-file-5.45 rw,noatime,nodiratime shared:393 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1201 1181 0:50 /djslab/software/nix/store/9769qvghrk4wg8bz86w5x1niwg00aj83-gmp-6.3.0 /ref/djslab/software/nix/store/9769qvghrk4wg8bz86w5x1niwg00aj83-gmp-6.3.0 rw,noatime,nodiratime shared:394 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1202 1181 0:50 /djslab/software/nix/store/9zxv3jhn9cgm0l9wrmv61yg7wq1hazjy-xgcc-13.2.0-libgcc /ref/djslab/software/nix/store/9zxv3jhn9cgm0l9wrmv61yg7wq1hazjy-xgcc-13.2.0-libgcc rw,noatime,nodiratime shared:395 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1203 1181 0:50 /djslab/software/nix/store/a1mx8dy4f1lr0kal5x8lhpx7yxnb553x-gcc-13.2.0 /ref/djslab/software/nix/store/a1mx8dy4f1lr0kal5x8lhpx7yxnb553x-gcc-13.2.0 rw,noatime,nodiratime shared:396 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1204 1181 0:50 /djslab/software/nix/store/a7x89zcjnsnx0fsj9iljh84bisvg0giz-gcc-13.2.0-lib /ref/djslab/software/nix/store/a7x89zcjnsnx0fsj9iljh84bisvg0giz-gcc-13.2.0-lib rw,noatime,nodiratime shared:397 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1205 1181 0:50 /djslab/software/nix/store/alf2c5pxyka41fa09mcahwgmiqs4ji6b-attr-2.5.2 /ref/djslab/software/nix/store/alf2c5pxyka41fa09mcahwgmiqs4ji6b-attr-2.5.2 rw,noatime,nodiratime shared:399 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1206 1181 0:50 /djslab/software/nix/store/ck763h4nf3nmgmj6ssa5hpfq326a9sm6-prune-libtool-files.sh /ref/djslab/software/nix/store/ck763h4nf3nmgmj6ssa5hpfq326a9sm6-prune-libtool-files.sh rw,noatime,nodiratime shared:400 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1207 1181 0:50 /djslab/software/nix/store/cnyx2ssigbv9dv3nnsc2aqx9h3nx8isy-mpfr-4.2.1 /ref/djslab/software/nix/store/cnyx2ssigbv9dv3nnsc2aqx9h3nx8isy-mpfr-4.2.1 rw,noatime,nodiratime shared:401 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1208 1181 0:50 /djslab/software/nix/store/cpvw2dpvh46w1v7ph2qi03m24cwa0m3r-zlib-1.3.1 /ref/djslab/software/nix/store/cpvw2dpvh46w1v7ph2qi03m24cwa0m3r-zlib-1.3.1 rw,noatime,nodiratime shared:402 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1209 1181 0:50 /djslab/software/nix/store/d62z85xns18rq3nalzm2c891gcaxm1wk-bootstrap-tools /ref/djslab/software/nix/store/d62z85xns18rq3nalzm2c891gcaxm1wk-bootstrap-tools rw,noatime,nodiratime shared:403 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1210 1181 0:50 /djslab/software/nix/store/f1j8rvmfx02kj19zkkif24lhb9cfmb2c-xgcc-13.2.0-lib /ref/djslab/software/nix/store/f1j8rvmfx02kj19zkkif24lhb9cfmb2c-xgcc-13.2.0-lib rw,noatime,nodiratime shared:405 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1211 1181 0:50 /djslab/software/nix/store/f3bj6l5rgivfpsi23s689x0wbac0l3w6-acl-2.3.2-dev /ref/djslab/software/nix/store/f3bj6l5rgivfpsi23s689x0wbac0l3w6-acl-2.3.2-dev rw,noatime,nodiratime shared:413 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1212 1181 0:50 /djslab/software/nix/store/f6wh52c1nz9rispvg47g47h9rxrd8wkg-attr-2.5.2-dev /ref/djslab/software/nix/store/f6wh52c1nz9rispvg47g47h9rxrd8wkg-attr-2.5.2-dev rw,noatime,nodiratime shared:414 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1213 1181 0:50 /djslab/software/nix/store/flkp9vxqxc1bh09svl1d2jxdjbgrgl6b-update-autotools-gnu-config-scripts-hook /ref/djslab/software/nix/store/flkp9vxqxc1bh09svl1d2jxdjbgrgl6b-update-autotools-gnu-config-scripts-hook rw,noatime,nodiratime shared:415 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1214 1181 0:50 /djslab/software/nix/store/franc8kpywi8abp0micvs6y946pbinxx-gnu-config-2023-09-19 /ref/djslab/software/nix/store/franc8kpywi8abp0micvs6y946pbinxx-gnu-config-2023-09-19 rw,noatime,nodiratime shared:416 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1215 1181 0:50 /djslab/software/nix/store/fx12kz25vsz0fb4a6l0g0gcs3nxk1vfs-libunistring-1.1 /ref/djslab/software/nix/store/fx12kz25vsz0fb4a6l0g0gcs3nxk1vfs-libunistring-1.1 rw,noatime,nodiratime shared:417 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1216 1181 0:50 /djslab/software/nix/store/g144f9xjh4xjvd9waxzxgjw5pg81h423-move-systemd-user-units.sh /ref/djslab/software/nix/store/g144f9xjh4xjvd9waxzxgjw5pg81h423-move-systemd-user-units.sh rw,noatime,nodiratime shared:418 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1217 1181 0:50 /djslab/software/nix/store/g9yrs7bmbqr9yjkgzg048217b3ffbclg-bootstrap-stage0-glibc-bootstrapFiles /ref/djslab/software/nix/store/g9yrs7bmbqr9yjkgzg048217b3ffbclg-bootstrap-stage0-glibc-bootstrapFiles rw,noatime,nodiratime shared:419 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1218 1181 0:50 /djslab/software/nix/store/gq4q44ndz1ph895cb4qkyzgcb8f7inv3-xz-5.4.6 /ref/djslab/software/nix/store/gq4q44ndz1ph895cb4qkyzgcb8f7inv3-xz-5.4.6 rw,noatime,nodiratime shared:420 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1219 1181 0:50 /djslab/software/nix/store/grcqmqnm66kzw3mvkprjpd11sw4d031g-binutils-2.41 /ref/djslab/software/nix/store/grcqmqnm66kzw3mvkprjpd11sw4d031g-binutils-2.41 rw,noatime,nodiratime shared:421 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1220 1181 0:50 /djslab/software/nix/store/h1gh854w4pqw2x1v1250cvpvh2ph68ba-compress-man-pages.sh /ref/djslab/software/nix/store/h1gh854w4pqw2x1v1250cvpvh2ph68ba-compress-man-pages.sh rw,noatime,nodiratime shared:422 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1221 1181 0:50 /djslab/software/nix/store/h4jmwgj53ra6vqg1b69kx5nhk5bhixx4-gnum4-1.4.19 /ref/djslab/software/nix/store/h4jmwgj53ra6vqg1b69kx5nhk5bhixx4-gnum4-1.4.19 rw,noatime,nodiratime shared:423 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1222 1181 0:50 /djslab/software/nix/store/im1g73lcmvzwjv4rnk7z3ikk2az0rzmj-glibc-2.39-5 /ref/djslab/software/nix/store/im1g73lcmvzwjv4rnk7z3ikk2az0rzmj-glibc-2.39-5 rw,noatime,nodiratime shared:431 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1223 1181 0:50 /djslab/software/nix/store/j8wb422gs3s6xa5znx75fqgjqqb8hmpl-gcc-13.2.0-libgcc /ref/djslab/software/nix/store/j8wb422gs3s6xa5znx75fqgjqqb8hmpl-gcc-13.2.0-libgcc rw,noatime,nodiratime shared:439 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1224 1181 0:50 /djslab/software/nix/store/jcrzsmnjkq0384lycvy0gf0m6ljk0jj6-automake-1.16.5 /ref/djslab/software/nix/store/jcrzsmnjkq0384lycvy0gf0m6ljk0jj6-automake-1.16.5 rw,noatime,nodiratime shared:440 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1225 1181 0:50 /djslab/software/nix/store/k0a1w17cvdgvcf86ck7caii9qp7kmkmm-move-docs.sh /ref/djslab/software/nix/store/k0a1w17cvdgvcf86ck7caii9qp7kmkmm-move-docs.sh rw,noatime,nodiratime shared:441 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1226 1181 0:50 /djslab/software/nix/store/k2njn98ikxa90g9y80lvzfn90a78dsdr-expand-response-params /ref/djslab/software/nix/store/k2njn98ikxa90g9y80lvzfn90a78dsdr-expand-response-params rw,noatime,nodiratime shared:442 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1227 1181 0:50 /djslab/software/nix/store/kh050nd8kfqf2yz3wnv8j1wdav9xaqi7-libtool-2.4.7 /ref/djslab/software/nix/store/kh050nd8kfqf2yz3wnv8j1wdav9xaqi7-libtool-2.4.7 rw,noatime,nodiratime shared:443 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1228 1181 0:50 /djslab/software/nix/store/khjyc2fx3443aga1xanrqxyfff9pqbmi-gmp-with-cxx-6.3.0-dev /ref/djslab/software/nix/store/khjyc2fx3443aga1xanrqxyfff9pqbmi-gmp-with-cxx-6.3.0-dev rw,noatime,nodiratime shared:444 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1229 1181 0:50 /djslab/software/nix/store/kqmb32bg0y1wprha05zp0m8lz0z4nwqy-binutils-2.41-lib /ref/djslab/software/nix/store/kqmb32bg0y1wprha05zp0m8lz0z4nwqy-binutils-2.41-lib rw,noatime,nodiratime shared:445 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1230 1181 0:50 /djslab/software/nix/store/l579q6870nh6ip7xaay1nqq2x21rz0k6-linux-headers-6.7 /ref/djslab/software/nix/store/l579q6870nh6ip7xaay1nqq2x21rz0k6-linux-headers-6.7 rw,noatime,nodiratime shared:446 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1231 1181 0:50 /djslab/software/nix/store/mp706h9p7ailmwcqh5q4fy9bj6zrslw3-coreutils-9.4.tar.xz /ref/djslab/software/nix/store/mp706h9p7ailmwcqh5q4fy9bj6zrslw3-coreutils-9.4.tar.xz rw,noatime,nodiratime shared:447 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1232 1181 0:50 /djslab/software/nix/store/ndb1ngvcx1y626s36dwffkwmlpgiiib8-autoconf-2.72 /ref/djslab/software/nix/store/ndb1ngvcx1y626s36dwffkwmlpgiiib8-autoconf-2.72 rw,noatime,nodiratime shared:448 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1233 1181 0:50 /djslab/software/nix/store/p0gljzdhcg7abpwxmy7x3sw16903pbgs-set-source-date-epoch-to-latest.sh /ref/djslab/software/nix/store/p0gljzdhcg7abpwxmy7x3sw16903pbgs-set-source-date-epoch-to-latest.sh rw,noatime,nodiratime shared:449 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1234 1181 0:50 /djslab/software/nix/store/qcjynkxd6vz079s6lq8s1a2fpfayga41-make-symlinks-relative.sh /ref/djslab/software/nix/store/qcjynkxd6vz079s6lq8s1a2fpfayga41-make-symlinks-relative.sh rw,noatime,nodiratime shared:450 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1235 1181 0:50 /djslab/software/nix/store/qdmbay78sv2ihmydcmjycq3mgi5msb03-default-builder.sh /ref/djslab/software/nix/store/qdmbay78sv2ihmydcmjycq3mgi5msb03-default-builder.sh rw,noatime,nodiratime shared:451 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1236 1181 0:50 /djslab/software/nix/store/qjixlpry5m9ba135qybz3d7sy7xcx2xa-move-sbin.sh /ref/djslab/software/nix/store/qjixlpry5m9ba135qybz3d7sy7xcx2xa-move-sbin.sh rw,noatime,nodiratime shared:452 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1237 1181 0:50 /djslab/software/nix/store/qq113wd49lwvyxfxgxqg6fjnfs5afa9z-busybox /ref/djslab/software/nix/store/qq113wd49lwvyxfxgxqg6fjnfs5afa9z-busybox rw,noatime,nodiratime shared:453 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1238 1181 0:50 /djslab/software/nix/store/qqvx4aqh6mz6pdm217rzy49hp3bhdjiy-attr-2.5.2-bin /ref/djslab/software/nix/store/qqvx4aqh6mz6pdm217rzy49hp3bhdjiy-attr-2.5.2-bin rw,noatime,nodiratime shared:454 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1239 1181 0:50 /djslab/software/nix/store/rsf5qfkwlff1p40h4kdyk0i8vdx7m5ng-reproducible-builds.sh /ref/djslab/software/nix/store/rsf5qfkwlff1p40h4kdyk0i8vdx7m5ng-reproducible-builds.sh rw,noatime,nodiratime shared:455 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1240 1181 0:50 /djslab/software/nix/store/rysr3m0a45p3fplvjgffck8064bmky4q-patch-shebangs.sh /ref/djslab/software/nix/store/rysr3m0a45p3fplvjgffck8064bmky4q-patch-shebangs.sh rw,noatime,nodiratime shared:456 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1241 1181 0:50 /djslab/software/nix/store/va32x193jzqdcwxj6d5y5npr6jqx1x2n-glibc-2.39-5-bin /ref/djslab/software/nix/store/va32x193jzqdcwxj6d5y5npr6jqx1x2n-glibc-2.39-5-bin rw,noatime,nodiratime shared:457 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1242 1181 0:50 /djslab/software/nix/store/vq0mz0ami6vaa48f69za6fza189jnal5-separate-debug-info.sh /ref/djslab/software/nix/store/vq0mz0ami6vaa48f69za6fza189jnal5-separate-debug-info.sh rw,noatime,nodiratime shared:458 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1243 1181 0:50 /djslab/software/nix/store/w138l9y79nfdzjy7xsdas46bxhibpziz-autoreconf-hook /ref/djslab/software/nix/store/w138l9y79nfdzjy7xsdas46bxhibpziz-autoreconf-hook rw,noatime,nodiratime shared:459 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1244 1181 0:50 /djslab/software/nix/store/wgrpfv8xvcv8kqwwxaml3pisqngpqw45-audit-tmpdir.sh /ref/djslab/software/nix/store/wgrpfv8xvcv8kqwwxaml3pisqngpqw45-audit-tmpdir.sh rw,noatime,nodiratime shared:460 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1245 1181 0:50 /djslab/software/nix/store/x470qazfqfxf3pyzp37l7wbzrx1caps7-xz-5.4.6 /ref/djslab/software/nix/store/x470qazfqfxf3pyzp37l7wbzrx1caps7-xz-5.4.6 rw,noatime,nodiratime shared:461 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1246 1181 0:50 /djslab/software/nix/store/xia76y72814kbrsx47p7r2l0j399ngfy-acl-2.3.2-bin /ref/djslab/software/nix/store/xia76y72814kbrsx47p7r2l0j399ngfy-acl-2.3.2-bin rw,noatime,nodiratime shared:462 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1247 1181 0:50 /djslab/software/nix/store/ybhhjbhm0k3fr1vaqjbs7fw2f3nk5mq1-binutils-patchelfed-ld-wrapper-2.41 /ref/djslab/software/nix/store/ybhhjbhm0k3fr1vaqjbs7fw2f3nk5mq1-binutils-patchelfed-ld-wrapper-2.41 rw,noatime,nodiratime shared:463 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1248 1181 0:50 /djslab/software/nix/store/ypd4q9hb7566qxqdqynn81vi3c0s77iq-binutils-patchelfed-ld-2.41 /ref/djslab/software/nix/store/ypd4q9hb7566qxqdqynn81vi3c0s77iq-binutils-patchelfed-ld-2.41 rw,noatime,nodiratime shared:464 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1249 1181 0:50 /djslab/software/nix/store/z5q5r2c1gai9pnb7dblyd7j5f7vqmjwv-perl-5.38.2 /ref/djslab/software/nix/store/z5q5r2c1gai9pnb7dblyd7j5f7vqmjwv-perl-5.38.2 rw,noatime,nodiratime shared:465 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1250 1181 0:50 /djslab/software/nix/store/zd406ylc7vjrwbaf7jksf9h46mgq0ha0-acl-2.3.2 /ref/djslab/software/nix/store/zd406ylc7vjrwbaf7jksf9h46mgq0ha0-acl-2.3.2 rw,noatime,nodiratime shared:466 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1251 1181 0:50 /djslab/software/nix/store/zz9s339mx8p1sk2g82rj5bjb3xxy65yl-expand-response-params /ref/djslab/software/nix/store/zz9s339mx8p1sk2g82rj5bjb3xxy65yl-expand-response-params rw,noatime,nodiratime shared:467 - ceph 192.168.165.151:6789,192.168.165.152:6789,192.168.165.153:6789:/ rw,name=admin,secret=<hidden>,fsid=8aed30b7-e2c0-413f-959f-f2e7dcf7a2fb,nocrc,rbytes,noacl,mds_namespace=ref
1252 1180 8:7 /tmpfs/12323982/.12323982/nix-build-coreutils-9.4.drv-0 /build rw,relatime - xfs /dev/sda7 rw,attr2,inode64,logbufs=8,logbsize=32k,noquota
1253 1180 0:6 /full /dev/full rw,nosuid - devtmpfs devtmpfs rw,size=395599444k,nr_inodes=98899861,mode=755
1254 1180 0:6 /kvm /dev/kvm rw,nosuid - devtmpfs devtmpfs rw,size=395599444k,nr_inodes=98899861,mode=755
1255 1180 0:6 /null /dev/null rw,nosuid - devtmpfs devtmpfs rw,size=395599444k,nr_inodes=98899861,mode=755
1256 1180 0:6 /random /dev/random rw,nosuid - devtmpfs devtmpfs rw,size=395599444k,nr_inodes=98899861,mode=755
1257 1180 0:6 /tty /dev/tty rw,nosuid - devtmpfs devtmpfs rw,size=395599444k,nr_inodes=98899861,mode=755
1258 1180 0:6 /urandom /dev/urandom rw,nosuid - devtmpfs devtmpfs rw,size=395599444k,nr_inodes=98899861,mode=755
1259 1180 0:6 /zero /dev/zero rw,nosuid - devtmpfs devtmpfs rw,size=395599444k,nr_inodes=98899861,mode=755
1260 1180 0:57 / /proc rw,relatime - proc none rw
1261 1180 0:59 / /dev/shm rw,relatime - tmpfs none rw,size=395616896k,uid=1301,gid=1301
1262 1180 0:60 / /dev/pts rw,relatime - devpts none rw,mode=620,ptmxmode=000
FAIL tests/df/total-verify.sh (exit status: 1)
```
### Notify maintainers

@das_j

### Metadata

> Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

I would, but it depends on coreutils.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303680

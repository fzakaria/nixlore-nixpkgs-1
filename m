From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/65] default-gcc-version: 12 -> 13 if !isDarwin && !isAarch64
Date: Fri, 17 Nov 2023 11:43:20 +0000
Message-ID: <268097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268097
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixpk.gs/pr-tracker.html?pr=268097

## Did this PR break your package?  Please read before posting.

Please accept my apologies.

This PR is expected to break up to 321 out of the 16,938 packages in nixpkgs.  I fixed all of the non-leaf packages, but there were simply too many for me to handle all of the leaf packages by myself.

Before posting below, please try these easy fixes:

1. Wrap `disable-warnings-if-gcc13` around your package.  Example:
   https://github.com/NixOS/nixpkgs/blob/9855b101b3f2e7759ca8daaa9ff6cca1c90a4a7d/pkgs/top-level/all-packages.nix#L12535-L12537
2. Wrap `pin-to-gcc12-if-gcc13` around your package.  Example:
   https://github.com/NixOS/nixpkgs/blob/9855b101b3f2e7759ca8daaa9ff6cca1c90a4a7d/pkgs/top-level/all-packages.nix#L2792

Thanks, and again, sorry about the breakage.

---

:warning: I intend to merge this at or shortly after `0900 UTC` today (`2023-Dec-07`) unless somebody objects.  I don't think anybody else has the compute to test this PR, so I will take all the blame for any breakage.  See next section for what I expect.

## Testing against `staging` (i.e. "as-will-be-merged")

Note: a "job" means one top-level attrpath, like `python3Packages.pycairo`, on one platform (currently `x86_64-linux`).  This corresponds to one derivation and many outpaths.  Not every derivation corresponds to a job; there are about 115,167 derivations in the closure of the 16,938 jobs' derivations -- I think Hydra counts every derivation in the closure as a "job".

For the `release-combined` jobset for `x86_64-linux` built at 195e99083c124b1ca2cc731d8f6650eb25150b1e as of `Thu Dec  7 05:56:55 UTC 2023`
```
16938   (100%)  total jobs
15830   (93.4%) built jobs
787     (4.6%)  still running jobs ("long tail" builds: chromium, electron, vscode, etc)
321     (1.8%)  failed jobs
```
Not all 321 failures are due to this PR -- that number includes any packages that *already* failed to build on `x86_64-linux` as of 7629c42f3bf7529c3e592509b34d5363d79ca227.  The rest will require individual attention from their maintainers.  I applied fixes (either `-Wno-error` or pinning to `gcc12Stdenv`) to all of the non-leaf packages that were broken.  What remains is going to require ~321 individual fixes from the maintainers of those packages, and I'm getting a little bit burned out.

In a few cases (mainly `deepin`) the package expressions were so complicated that I could not figure out *how* to properly override with `stdenv = gcc12Stdenv`.  Big thanks to @Madouura for doing most of that (and showing me how to do the rest) for `rocmPackages`.

Job lists as of `Thu Dec  7 03:12:05 UTC 2023`:
- [all jobs](https://github.com/NixOS/nixpkgs/files/13594929/i3sddxn6d62fd40vfsdxp9mhbihlx44w-nixpkgs-release-114e769adf5ac55bcda42cc1e2383559a6876bb0-drvpaths.txt.gz)
- [jobs not yet built](https://github.com/NixOS/nixpkgs/files/13594920/failed-or-still-running.json.gz) (includes both failed and still-in-progress)

## Earlier testing against `release-23.11` branch

More than 99% of the full release jobset builds correctly with this PR (less than 1% fail), so I think it's getting to the point of diminishing returns for pre-merge fixes... right now `staging`/`master` are starting to diverge faster than I can fix things.  So I would like to proceed with merging this.

- [x] `release-small` jobset has [built successfully](https://github.com/NixOS/nixpkgs/pull/268097#issuecomment-1817822520) on Shesha.
- [x] `release-combined` jobset is complete

Out of **51,255 derivations**, [using `release-23.11` as the base branch](https://github.com/NixOS/nixpkgs/pull/271101):
- [x] 2023-Dec-02: 715 derivations fail to build
- [x] 2023-Dec-03: 583 derivations fail to build, ([rocm](https://github.com/NixOS/nixpkgs/issues/271943) temporarily disabled)
- [x] 2023-Dec-04: 412 derivations fail to build (rocm temporarily disabled)List of failed derivations
<pre>
/nix/store/qvywkwx50jz373sbmkkx56lvcpz17la5-MIDIVisualizer-7.0.drv
/nix/store/qjz78wdcmihi3qd2ijsxbpxb74fhrlda-SPAdes-3.15.5.drv
/nix/store/dx3ccs6c6c73s2qnrzahkhwikl2pz5fm-ablog-0.11.4.post1.drv
/nix/store/kdp3w1gi93xx6cimpxa8zvxz16r3vd28-ocaml4.14.1-advi-2.0.0.drv
/nix/store/rxqlpdwr0gdb9jikb84jwf4ciy4irwm3-aeon-0.14.2.2.drv
/nix/store/wjixxd5hvnl83cz8qlv8ylam7wdg8rks-afl-2.57b.drv
/nix/store/si2vnjnhx69h359gc7p5g6yxdbf6a67r-aitrack-0.6.5.drv
/nix/store/72g5m1jf7jnj0cvwf6fvmlx9z9rzpnxh-amazon-qldb-shell-2.0.1.drv
/nix/store/mvsad1rb90yyb869wh5naz6gwy14m9rs-amazon-ssm-agent-3.2.1798.0.drv
/nix/store/ic9d2l3fnc50sipjw3xx7i92yyzgdz73-anbox-unstable-2023-02-03.drv
/nix/store/4y6x2r5id99x1m64d6mrbghq4v7s843s-android-file-transfer-4.2.drv
/nix/store/8i6rvaqbkmx9g2d5pprzbpr6h4mngsx8-ani-cli-4.6.drv
/nix/store/6fllfckjiwsbr1s2zib88ih0rb0h9lr9-ANTs-2.5.0.drv
/nix/store/zwlc6cvmhl7pjprjmlz3p94w8pdn6l36-apmplanner2-2.0.28.drv
/nix/store/pwlp7lmvwi0330z74r0b40wdhj131ziz-apostrophe-2.6.3.drv
/nix/store/nfqmmw0rmig26sfyrqvpr25v981fw9aa-appcsxcad-unstable-2023-01-06.drv
/nix/store/zh2pv5fnibdmgjaxiw9yna47g1qm9s48-arangodb-3.10.5.2.drv
/nix/store/xvndq713dmarcicfzr8nkd1dbwh22fk9-arc_unpacker-unstable-2021-08-06.drv
/nix/store/rjr971sqgshdam886zd9xzwqni1q0xsv-armagetronad-0.2.9.1.1.drv
/nix/store/s19mr52y3b4cjd1jljbrvib58h5x3ixd-armagetronad-dedicated-0.2.9.1.1.drv
/nix/store/s8d5qcflgfhhlnmri5ikhgy85pbr46yi-arrayfire-3.7.3.drv
/nix/store/hzyca56wqac4726prphrxzdq6v71yi0i-ashuffle-3.13.6.drv
/nix/store/62j68f682k50zc99xfhf8wdkjfb9skcn-audiobookshelf-2.5.0.drv
/nix/store/inqnswc9fkss6fpmcy93yrdmgzdnfpl8-avrdude-7.2.drv
/nix/store/igss2al2a06pklwbw5qqvxch5abbsjff-avrdudess-2.14.drv
/nix/store/g9w4251ykwivk3v35pkwj3xzr45a9dbn-aws-encryption-sdk-cli-4.1.0.drv
/nix/store/611ra3s34ykv9wg1qb4kmq18gijf9hdx-barrier-2.4.0.drv
/nix/store/sb4cyjmgckfqqsaahhd1dg9vjj3h6kwm-binaryen-116.drv
/nix/store/iq7x7zf3s7qfs88n6ak7p3km9xw0yxhn-bitcoin-abc-0.26.2.drv
/nix/store/gn149nahxaz79bqlc5d3vgp6dc6fgy24-bitcoind-abc-0.26.2.drv
/nix/store/di1abvmw6ilf9hx2y35xnlmlx0ijqkkd-bitcoind-knots-23.0.knots20220529.drv
/nix/store/7d4qnahbkbb6rfpvvy79gl1lcd1jhr18-blahtexml-1.0.drv
/nix/store/fxw7p9x8j9m732689r7823srcz77wygg-blender-4.0.1.drv
/nix/store/1ynqr0ywvdiwpc27n8ky1w4y9600sf5c-blender-4.0.1.drv
/nix/store/s1adrpmpc98x6n43n7vgj46ifc7md4di-bloaty-1.1.drv
/nix/store/sgd06f8kkv6j8czaxp94c73zdpgfmm9i-bluej-5.2.0.drv
/nix/store/rljhjirsv3bjw6frda3nmsfhlj20sd3c-bluespec-2023.01.drv
/nix/store/knifv4khw3vak3jhn6fy9q8yb3fp6870-box64-0.2.4.drv
/nix/store/hgphkb25dczay09aamwnprmcqvpmfr6r-bs-platform-8.2.0.drv
/nix/store/n583sydnrrd1kqafmvbjld4jdrldh5lg-bsnes-hd-10.6-beta.drv
/nix/store/331q8s9mbgivizg1jhf8dvksxnx2n5r2-btcdeb-unstable-2022-04-03.drv
/nix/store/bjsxh998zb2777rmcpj23li8fwj48qpm-bugdom-1.3.3.drv
/nix/store/f84491mv09c354s4r1fax8npkdl8xi5k-buildah-wrapper-1.32.2.drv
/nix/store/3dri5lpa9ild91a9pcpfxs1694ylqpfk-bun-1.0.13.drv
/nix/store/2amn5rdxqnnw5srkb4jgy2nlkfibj0hj-c2ffi-llvm-11.0.0-unstable-2021-06-15.drv
/nix/store/dal2jd51b3fivss0izrn0kk099h1wch1-c3c-unstable-2021-07-30.drv
/nix/store/bzj5pybr7g1gg77kfja9vxflv9mdcbna-c3d-unstable-2021-09-14.drv
/nix/store/sh85svwc3lbgp287z32lk937n51vrfkr-cakelisp-0.1.0.drv
/nix/store/577ny4skiahvlp2bsyklnjzph87khaiq-calligra-3.2.1.drv
/nix/store/k35r6gyixacyrjpk9l18ch2ipfv5aij7-cardboard-unstable-2021-05-10.drv
/nix/store/81c0fsypz5596gjs110chlnrmcjniwal-cataclysm-dda-0.G.drv
/nix/store/n1p7cxvr1pgmcyd8p3bhnh2fkpndm6bd-cataclysm-dda-git-2022-08-20.drv
/nix/store/a51dpksd16lpz8z0lkcab5hz532pajrd-cataract-1.1.0.drv
/nix/store/gwma1mg7cm8aiia5afl9assxbjk3kjv8-cataract-unstable-2016-10-18.drv
/nix/store/20c4i18l7sf7640bvpwisjwawqlx2gxd-catt-0.12.11.drv
/nix/store/3dyma860cj7qadymy8rh4iqmf5dk152n-cb2bib-2.0.0.drv
/nix/store/yfgrz5i7shgn69vn858vyf2p7qcqx78d-cc65-2.19.drv
/nix/store/581rkl9kkf12wmickg8z0ywfry5nmzbc-cctag-1.0.3.drv
/nix/store/9cj5lmfc7nc3nfjas130yv62nhxb36y1-celluloid-0.26.drv
/nix/store/42nivqz0wzjb00y1pg7px3zcmiyivdqz-chia-plotter-1.1.8.drv
/nix/store/d7x23zl2fp6zjhpvhcs11f01w4j7gn4a-cie-middleware-linux-1.5.0.drv
/nix/store/g5angy3zbcjzqs7dwlvw086psigvryhl-citations-0.5.2.drv
/nix/store/rv0q3l81xq9xf1jxcbg5mhan4aah67d3-clang-tools-11.1.0.drv
/nix/store/bx32p05g456i3xsn9674lan8hb1w1xqr-clang-wrapper-11.1.0.drv
/nix/store/wyk2fw4hp5snz6aw046441is05f0n1dv-clboss-0.12.drv
/nix/store/2f8nw6gknphf3zj33za6rlm79xzv93hr-clipgrab-3.9.7.drv
/nix/store/y70nk8sb2a3x6cqla2inaw6zqwawyj8k-colobot-0.2.0-alpha.drv
/nix/store/wfmdg0ia9k9k00bddvlzzhk3l9sv052l-commandergenius-2.3.3.drv
/nix/store/b926p368xj2chc3is8ny4b34pk3rqk0y-compactor-1.2.3.drv
/nix/store/iv6dqmjr12ycwsxd7m87v996k5c3nxzx-contour-0.3.1.200.drv
/nix/store/n6j6nr103iaz7qzijmvs05iwivigi3xl-corrscope-0.8.1.drv
/nix/store/vxsiglr5x7maqcgj20fwyg9cib3pphhi-cowsql-1.15.4.drv
/nix/store/ylik9kgwmwckcx6wxwlswyrnb9hs3ypw-cp2k-2023.2.drv
/nix/store/djg7372bvvsq6ksh5ijxqgvq7fwpm0mj-cplay-ng-5.2.0.drv
/nix/store/py7kadgmji2xcwz6fq999m5c28j0d13n-cri-o-wrapper-1.28.2.drv
/nix/store/0gisca8ifnjnzn1skihklfmfaapmbr1y-criu-3.17.1.drv
/nix/store/8akpcsxjcdxk2anq3hfl1v1f46j3cy7k-crossfire-server-22111.drv
/nix/store/a46mnm8y1cnbr6wblmd5s44dkl0w56j2-crun-1.11.1.drv
/nix/store/9zsljyb45p25pbv2kibyj01q88r9cqnl-csvs-to-sqlite-1.3.drv
/nix/store/kb31gabw1m630v4ay6clgj7x8f19h8nn-csxcad-unstable-2022-05-18.drv
/nix/store/58qrm38s5cx5pwvfahcs3jicn76fjpri-curaengine-4.13.1.drv
/nix/store/cgr51xyp4pc81cxr1kidikvg6hg7mbrg-curl-impersonate-0.5.4.drv
/nix/store/7dmhaiswpcizcvzr6rk6jlsgkh3ki4rn-curseradio-0.2.drv
/nix/store/6pjb1l88d9qawndaw91rlzm2vdbx04x9-dart-sass-embedded-1.62.1.drv
/nix/store/wlrf5l0sngiq5vvr7f8rywqs68wv1jrh-deadbeef-1.9.5.drv
/nix/store/p6d6a0hh6wyvcjh4ailxy776xnb3f0xr-deadbeef-with-plugins-1.9.5.drv
/nix/store/nglysarcrwhrybvkrvyi9qqchygi0rph-deliantra-arch-3.1.drv
/nix/store/hsk6cnbif9wj7pyhb2lwfbkvcpvw55a9-deliantra-maps-3.1.drv
/nix/store/j80050la0yqcafhk7z9m7hangq21rza6-deliantra-server-3.1.drv
/nix/store/rwhj32c53qaxksjds7c5075zb6qpc15q-djv-2.0.8-unstable-2021-07-31.drv
/nix/store/pjyj6pa8vgcdfsbj3prvrmg0amdqqpl4-DL_POLY_Classic-1.10.drv
/nix/store/kg30nh1sj6gidfmz1id2db7blw2yc3mf-dmarc-metrics-exporter-0.9.4.drv
/nix/store/nv58ld9qyipz2pid54z68h9niy371vn8-dmlive-5.3.1.drv
/nix/store/40hfbvjvkl9h97ab19hy3821w3f4d9nh-dra-cla-unstable-2023-10-10.drv
/nix/store/vy00kn0rayp4pn8dfrkrj6214gx83243-draco-1.5.6.drv
/nix/store/g99iyizqsm6k4fxrl8c00s695ywxz7vy-drumgizmo-0.9.20.drv
/nix/store/7ah7lrdgzc5cwy4rx7khf4whaj9a38h4-dvdstyler-3.2.1.drv
/nix/store/sxj2i80n1nlrc2i6jzd9p3nyvmp891ai-dxx-rebirth-unstable-2023-03-23.drv
/nix/store/fbvz4k0czlfps3nacjjwxrc2h858vjas-easyabc-1.3.8.6.drv
/nix/store/250dxwj3ndikic6kfmyy0zd71bs40qlx-edb-1.3.0.drv
/nix/store/ajq1z014ffy7akzv4gbcvrrc05rh62r2-efficient-compression-tool-0.9.1.drv
/nix/store/w1shb5zzh9kjx45fsvg4rjqjpkkd4gpl-elastix-5.1.0.drv
/nix/store/r5w31lpvm1wjf50l7f5z2zn5yp41cj29-elmerfem-unstable-2023-09-18.drv
/nix/store/s9zkk6yfyzx4a5xzggxlgrpycj2vzvdw-emscripten-3.1.47.drv
/nix/store/knqksd2wm8lgkg0r0awv35djl6fmkslc-endless-sky-0.9.16.1.drv
/nix/store/az5dl829y4i5f2ggga6wbh2zg4fcwp8x-ensemble-chorus-unstable-15-02-2019.drv
/nix/store/04b65xy27q18wrs642w06whpq603by7n-envoy-1.27.1.drv
/nix/store/8v98ckdxxda0f6n6qqbhzbr8sgrxlb39-escrotum-unstable-2020-12-07.drv
/nix/store/04qp7ihlldk8fjw2j3gmh6ipr1pdfr81-esdm-1.0.0.drv
/nix/store/3w698rh36j6gada47ljjjrrgdnyi2r67-evtest-qt-0.2.0.drv
/nix/store/48kigsi9d7n7ggg1v13jq4iiap8cbvpz-f3d-2.2.1.drv
/nix/store/l0745g73lzn61l5mqxdvzrqm6i90hm50-far2l-2.4.1.drv
/nix/store/hq9nl54nxbrbrggmdfhh0ws16i5fxbyz-fasttext-0.9.2.drv
/nix/store/qmfi996zs0ysbc03xxpr34s9a6d2mchw-faust-2.59.6.drv
/nix/store/qmfi996zs0ysbc03xxpr34s9a6d2mchw-faust-2.59.6.drv
/nix/store/84yj1rwzmksc3xdx1rwcpj9jy3jp3w5v-faust2alqt-2.59.6.drv
/nix/store/10bzsk936vqll4dqq7a2hxxw1393p145-faust2alsa-2.59.6.drv
/nix/store/r5ncrxdrfsqp5ppv1wjl6422mp62vlqb-faust2csound-2.59.6.drv
/nix/store/1hwfbxj4s33akr790idbzfmwwikycjx9-faust2firefox-2.59.6.drv
/nix/store/i53sssqvzf8awsvxfp4c0wpzh06c0pp5-faust2jack-2.59.6.drv
/nix/store/ckgp314zdjvag098vharwp4130w591c8-faust2jackrust-2.59.6.drv
/nix/store/s967hiigjmqzlvkw4pmfqx6jv9119nsz-faust2jaqt-2.59.6.drv
/nix/store/bysllz890kw5q95dwwgbg874mmm3lyzy-faust2ladspa-2.59.6.drv
/nix/store/r9hzgsy49f8ifz5sz9y1m2w2fa0pw4bq-faust2lv2-2.59.6.drv
/nix/store/0wip0rc7lfjj5ddf3zavvyhvg26r3h2q-faust2sc.py-2.59.6.drv
/nix/store/zmlq9hzn6cqds38ffjk6h633slyn4gc9-faustPhysicalModeling-2.68.1.drv
/nix/store/1yk1f0vyzv16b2ws3ijg6cd4ddlcyv0j-faustlive-2.5.16.drv
/nix/store/29a4q60ic1v61ayqb8z3vn8zbr33841c-fbjni-0.5.1.drv
/nix/store/pipsi3dc87ywjzag91qjdxc62rnk2hks-fceux-2.6.4.drv
/nix/store/mjy2y3l8ab659zkd4qxxszl0jrcxgq11-feishin-0.5.1.drv
/nix/store/fbykkyj3nbyil1by9mqv9vhn3d5z1n6m-ff2mpv-4.0.0.drv
/nix/store/6mqhk7k684nv86x2igpf2zj70mdrf5v1-ffcast-2.5.0.drv
/nix/store/gk47rajwndiz5j0ybar5s7zhzz8fiwfq-ffmpeg-full-6.0.drv
/nix/store/rcfzdysjhalpapxg755ymaxqyr9l87k0-ffmpeg-full-4.4.4.drv
/nix/store/f40pcp1gg3y7ahc1skprxpk2jimfcn2p-ffmpeg-full-5.1.3.drv
/nix/store/gk47rajwndiz5j0ybar5s7zhzz8fiwfq-ffmpeg-full-6.0.drv
/nix/store/smw7n2208v9wmvvidr0l8fz4iywg7bhg-filezilla-3.63.1.drv
/nix/store/xmazia746bmn1f30qcap1yh0mk8wy5bh-flashmq-1.4.5.drv
/nix/store/80yqbf7iyfmkwli0as4dm7wi95k8v7n9-floorp-unwrapped-11.6.0.drv
/nix/store/sgxgwz5245ck7n9c38ns02msi827ycc9-flowtime-3.1.drv
/nix/store/ihkyk14s2md4hjl8w2zavxrpd488kbhi-fontmatrix-0.9.100.drv
/nix/store/5ws8a2c50c2hrp248y7d9cybx2kk87gq-foxotron-2023-07-16.drv
/nix/store/5s0936wnrwjaanp9cfvlaydqdv77drgf-freecad-0.21.2.drv
/nix/store/z835kjv5403hkzrbz4917ri280prjn3k-g810-led-0.4.3.drv
/nix/store/755sklg0gmfska59wzbmipzjry78c5w6-gallery-dl-1.26.2.drv
/nix/store/01jvhm0shis937qw2s3d162pn711w12c-garble-0.8.0.drv
/nix/store/6hjaxx9njdjqjfiz5i7jzfzas0kbv30g-gdcm-3.0.22.drv
/nix/store/qz7lvqacrmf0s9v61pic1hnprsjqhcnr-geos-3.9.2.drv
/nix/store/5n3fbb54dya6dsii71mfzgxk3dmmgv68-getdp-3.5.0.drv
/nix/store/5bdln0pp4f09yvlms8l0cds3hsswyc5k-ghdl-llvm-3.0.0.drv
/nix/store/8vhaacnzwr4wb4nlbbnpsx821jgr5h7d-gigedit-1.1.1.drv
/nix/store/jg5q9jdza04cf9zg2y6dg3rrzcsrr1vk-gimx-unstable-2021-08-31.drv
/nix/store/i1dhxqljg17h6zhqqz1d74q5nj8pqxp3-git-annex-metadata-gui-0.2.0.drv
/nix/store/fadjajav15yh53givhdwyyasibc73sb0-gitlab-16.5.1.drv
/nix/store/qnck606h5wrrpnqjf8570gbnkz6avfjc-python3.11-python-glanceclient-4.4.0.drv
/nix/store/vbf2m8f0vbyifiv2cn63515p9sh766g8-gllvm-1.3.1.drv
/nix/store/i8711mdkb7hf87h02afh8kh3jwxr6hab-glow-lang-unstable-2023-10-06.drv
/nix/store/bi05c9hw24gsg9cy44lqfl3wv2irzmqx-glslviewer-1.6.8.drv
/nix/store/69d3k3ichyz91xvgf3y1r9b2z1yxk0f9-gmni-1.0.drv
/nix/store/yzl3nks7z2i7jkg3q4k0l27fzpjhy2g3-gmsh-4.11.1.drv
/nix/store/aq7lrip1x9sg02s74wr3sqy9brnwj5sn-gnat-wrapper-11.4.0.drv
/nix/store/smnmdar7wr8k5c06dhz7pwz2drl707fl-gnss-sdr-0.0.17.drv
/nix/store/npcd8dgjh9vppypq9ivm68plyn7ynv48-gnuradio-wrapped-3.8.5.0.drv
/nix/store/b4g8i2j2mjz0wmmv8r2v7hmh83c1fz4g-gnuradio-3.8.5.0.drv
/nix/store/34ykgrgz7ddk1mcx72k4wgh1bcd587q4-gnuradio-wrapped-3.9.8.0.drv
/nix/store/9azc2ir0difzxhh9hd0q4zbskyignr8x-gobang-0.1.0-alpha.5.drv
/nix/store/qa6wmj4dqg2a76kqjyjm2w9aj1nm3hsb-goldberg-emu-0.2.5.drv
/nix/store/0h4jfbl5qk2042nwm4w1csh93wniis18-goldendict-1.5.0.drv
/nix/store/q9dkkgsf7fz94rfykn3g8p39dxmc6bvs-gonic-0.15.2.drv
/nix/store/nq72c7jp6nym993jf6z5652d5rdqk7sr-amber-unstable-2022-04-21.drv
/nix/store/lzzmkalwlfaycd8q92l0rvxaknvmas4q-gpuvis-20211204.drv
/nix/store/cd86ydk79yzvb9j4p2p419fgpngc5xv8-grandorgue-3.11.0.drv
/nix/store/2ic4gr5qd96yk2ikhnkdzhnv8nsyfzdk-graphia-3.2.drv
/nix/store/d6sslrbvcdim8rdvvdv49xnwscncy33a-greenfoot-3.8.1.drv
/nix/store/fq5zhz4c3bkg6v4hh970k44n8xjph6rp-grip-search-0.8.drv
/nix/store/r3820pbyvmrr9rg9zv4rmcglm8bb0hld-python3.11-gruut-2.3.4.drv
/nix/store/ywgxwy8gk2wrg6whcv4p8d4x691cb73r-perl5.38.0-pipe-viewer-0.3.0.drv
/nix/store/0pljhax05nwidqvg0rb63b1kg7da6y52-guitarix-0.44.1.drv
/nix/store/ra6kw0smadkw8dj12q7hzb844cziwwla-hal-hardware-analyzer-4.2.0.drv
/nix/store/p0n7zfqrhmpnl8khxv7aza5z4yiplqkr-handbrake-1.6.1.drv
/nix/store/6xh8fh2q1vd11r1a60wqgj84vw2s234z-haruna-0.12.2.drv
/nix/store/zyhifhirjwrz5l124d2wavav48xhiybz-haven-cli-3.0.7.drv
/nix/store/bazzx7in6w7lnwbqb50xmwln5122dv8f-hdrmerge-unstable-2023-01-04.drv
/nix/store/xgwp2lf960rr126mpd9zmb2a34n6699b-hdt-1.3.3.drv
/nix/store/52rdmyk7vzh9i6dwzzp1dpwph78mr8ik-hebbot-2.1.drv
/nix/store/9mnklr1hmzkh82hj4qj0iqkkfqpvjq94-hfst-ospell-0.5.3.drv
/nix/store/laafbx40cxa3n34w3mh6blr7rbghaj2n-hh-suite-3.3.0.drv
/nix/store/rrv5w7yxg8glisdq60iqnfswwpsha32w-higan-115+unstable=2021-08-18.drv
/nix/store/i1mscmn1hicb39d2qpvdnbf0ifvfkdf3-hobbes-unstable-2023-06-03.drv
/nix/store/nf6ndx48dlnngmwpb2bzc71pi77jxbs4-homeassistant-cli-0.9.6.drv
/nix/store/wzwyi0ndshkd1wcwf3a2i9cf3pkpww2q-hpx-1.8.1.drv
/nix/store/5hs3bmaypqbm5hkynd2ck2dbxplx29w8-HybridReverb2-2.1.2.drv
/nix/store/lslv0pv741yrgv3hc718czpy6s3pp2zr-hypnotix-3.7.drv
/nix/store/rfzw6sndnd3prxx88zlkzrypabq1c401-python3.11-ifcopenshell-230915.drv
/nix/store/512ck6aa96z6kkhqbn74rnfkq1cp0h7v-imagination-3.6.drv
/nix/store/wrvnsgjm5jnaz7mr72h8pcag1a6ymyc1-incus-0.2.drv
/nix/store/4r56y1d9zaxf475vr875fdik6k293xg3-incus-unwrapped-0.2.drv
/nix/store/8r45qhl61k9gk27g2fgkc8c5rj7g2wq8-indradb-client-unstable-2021-01-05.drv
/nix/store/yqask5kax0zyabjgvl1dq2bcya8pvn8h-indradb-server-unstable-2021-01-05.drv
/nix/store/mxa0zbvxjc2qs73gcvjbrpkq315kw6gh-input-leap-unstable-2023-05-24.drv
/nix/store/nk46v0y92jpx3s71ai5qvz96jij0am3r-inspectrum-0.2.3.drv
/nix/store/hqyyrv0x2hs8dlif81d5mlqv54409ww3-intel-compute-runtime-23.30.26918.20.drv
/nix/store/7czczj05y711inwgqxnky7xn17l76k0s-intel-media-sdk-23.2.2.drv
/nix/store/mb7n7bxpfb797zrpv73629nhm9s7phpp-invoice2data-0.4.4.drv
/nix/store/b726sw64bx45vncxfdjg3kfbclyvds6q-ite-backlight-1.1.drv
/nix/store/ll5s5ffz64pixf5m04mnbvjhi21cph06-itk-5.3.0.drv
/nix/store/ll5s5ffz64pixf5m04mnbvjhi21cph06-itk-5.3.0.drv
/nix/store/4ai9862bmzdxyin7w25kigxx2ayjrlwk-itk-5.2.1.drv
/nix/store/6jkhiz51xjisfsycvpihzhnsf41gjih0-j-904-beta-c.drv
/nix/store/6f59gms2zgqy3rfjsxcym6dx3p4jwwkr-j4-dmenu-desktop-2.18.drv
/nix/store/ndr49wd05q3pzmw1ascnhy6pramcl6c2-ja2-stracciatella-0.17.0.drv
/nix/store/k3gw06l5j3k9mx59jqgr48xy3brmzspp-jconvolver-1.1.0.drv
/nix/store/rnnh2zn4fkpj8ngdbfqci0hqw94gncz4-jellyfin-10.8.13.drv
/nix/store/29i3pj13hr7v7pmgvz10wwrxpw5s1wxv-jellyfin-ffmpeg-6.0-7.drv
/nix/store/7ky2sqknyn34q8vpr53sjwjxk1g1y46m-jellyfin-media-player-1.9.1.drv
/nix/store/9l50kss8r6883zac4ja6vibbz0frgp8x-jellyfin-mpv-shim-2.6.0.drv
/nix/store/gkkv763rph4qx68iy2n9cqn9hjq7nv7v-jftui-0.7.2.drv
/nix/store/0pw15p440hvq2mwasajnc299xgimsb5j-julia-1.8.5.drv
/nix/store/gyaq4v2zni5gmmib6a0knqlniyhcl66g-kaidan-0.8.0.drv
/nix/store/pc08ysk7jppmd2h5rj67h437llz4hkgm-kapitonov-plugins-pack-1.2.1.drv
/nix/store/684vw1d5cyg5kl087cdf83ar4yb8nl02-kdeltachat-unstable-2023-01-31.drv
/nix/store/lks0y9cwqyjh51if24gh7rx1fhb9giqi-kexi-3.2.0.drv
/nix/store/vwanlrccwqypafdqsgp1gkpcb9ly6wsq-kismet-2023-07-R1.drv
/nix/store/8843sg0if4h184jjjwqi4xq1p6fr55xl-klee-3.0.drv
/nix/store/rc7g8havrbx13zih17ay3jzjl6jdn85i-klipper-firmware-mcu-unstable-2023-11-16.drv
/nix/store/sc80qs7i3b15icbdf93m3nr4mdcf78i6-klipper-flash-mcu.drv
/nix/store/a1cpy85cfymxwa53p3m7mspn3545c2jg-KlipperScreen-0.3.2.drv
/nix/store/7zp15a2hj4kwv6mwg30rvs919m8jpjgi-kodi-20.2.drv
/nix/store/yplaqrgnjfswbp7yjd0vcwn8ss8y3vvl-kotatogram-desktop-1.4.9.drv
/nix/store/wcrv7dzs77hssny1ql25wpn2x8qz77vq-kotatogram-desktop-with-webkit-1.4.9.drv
/nix/store/mrqcxi957s8lbw13nd9f73y05wjf6d94-krunvm-0.2.3.drv
/nix/store/ndgnrn0f9qks52ny5kinw651ifi5bnnk-lean-3.51.0.drv
/nix/store/ndgnrn0f9qks52ny5kinw651ifi5bnnk-lean-3.51.0.drv
/nix/store/40y2mh9wp878j3j29n475v5wawr2kqky-leanify-unstable-2022-12-04.drv
/nix/store/1b28p1p3l3yx0fayisin2iakh1l3vchl-libe57format-2.2.0.drv
/nix/store/3xq2nb28crkl0x8xckkhfq0633h9jm0j-libhv-1.3.2.drv
/nix/store/8hpk9lwn7v3a8q701hc5cnyk3r4fnmxp-liboqs-0.8.0.drv
/nix/store/pa0mkzm8422x2w8kgi21ylxknb4dq5ks-libpointmatcher-1.3.1.drv
/nix/store/7236dmmf0yxmd7ssmr0wnjvikggq8752-librealsense-2.45.0.drv
/nix/store/2h9yj96kqa20l8cnd4xlwv4gzx1hc9f8-libresprite-1.0.drv
/nix/store/7zbkjf1x1cpi8sz7nka4f33wbaqwsqwx-libtins-4.4.drv
/nix/store/30d93vsmwhsif0czqq82nm1yf8m28qhi-libubox-unstable-2023-05-23.drv
/nix/store/wlb6ywc275975xyg736gq6hdfmyxy6ky-libvoikko-4.3.2.drv
/nix/store/d0qbk5gv0g0adw012da4f3kl2qx68h46-libxls-1.6.2.drv
/nix/store/gavbmw6y72f5ng68195rkyiahfk80qhf-linux-wallpaperengine-unstable-2023-09-23.drv
/nix/store/gwbpbim5jdrd4z719wlghw2x7k9akyy5-linux-6.5.13-bcachefs-unstable-2023-06-28.drv
/nix/store/xn2mgjr257zbm42xxz3wl2ldzsvq4ll1-liquidsoap-2.2.2.drv
/nix/store/lkll1qnvq08jnlc53y57v4q6g69v7ic6-litecoin-0.21.2.2.drv
/nix/store/niac064caw4fg6bi93lbmj86nkhs906y-litecoind-0.21.2.2.drv
/nix/store/r4k870b086grkb743i6hgfzd9jqhxy7b-livecaptions-0.4.1.drv
/nix/store/i6l951xzcy9giqz3c0ifp5r2y1znqqq7-lldap-0.5.0.drv
/nix/store/i8czkayilrwnd90gxn83h662qskcrxry-localproxy-3.1.0.drv
/nix/store/mr13jm1w8y6nx68v5bs5v5r3v2fb21mr-lokinet-0.9.11.drv
/nix/store/plxpg9bnwryy2dcadzqv0il4wwjlmcd3-lsd2dsl-0.5.4.drv
/nix/store/7kbwlc7q4mihbb9qhf1ap6ba1yj39m0p-lxc-4.0.12.drv
/nix/store/yqxqzvg0xw0gy09blc5532w4abnmmljx-lxd-5.19.drv
/nix/store/vqdybg40hiqdxdrj0qk4pvn3ssb1kqs9-lxd-unwrapped-5.19.drv
/nix/store/94azgk87kgy1xx810i7xk8s3hzq0rh17-lzwolf-unstable-2022-12-26.drv
/nix/store/2zrz8372kbivp7ibbhz0fyz1ybr9n7cy-m17-cxx-demod-2.3.drv
/nix/store/0a434rjgagik6nbrzgkz2iqjic3zxdmr-M33-Linux-unstable-2016-06-23.drv
/nix/store/dmzy5zhqkhhybgjndqycv2dg3a0j815v-magma-2.7.2.drv
/nix/store/dmzy5zhqkhhybgjndqycv2dg3a0j815v-magma-2.7.2.drv
/nix/store/76qh6sdcvrdhrnxdkxw9qpg3nil9sp33-magma-2.6.2.drv
/nix/store/dmzy5zhqkhhybgjndqycv2dg3a0j815v-magma-2.7.2.drv
/nix/store/jj2xi8d29cnl0gndc57n031dzl09m2wj-maker-panel-0.12.4.drv
/nix/store/6cfw29f2n0avbm8b6zpsklgvfr4hxh8g-manaplus-2.1.3.17.drv
/nix/store/22rij808rs3k0p4w130030jihndnkqwx-manta-1.6.0.drv
/nix/store/jlwgchr8jqici6iwl1d98hh1i7z7kf3x-mbutil-0.3.0.drv
/nix/store/dbwjzwc5jmvsk24bwcg3km95fiq484mm-mcrl2-202206.drv
/nix/store/f5rjdnbvi1bnw96bs29ijaldjwa5cdsl-media-downloader-4.0.0.drv
/nix/store/mhrqw061zv11hikkmis8vp29hhr3qics-megahit-1.2.9.drv
/nix/store/mg1f2fcrd18w65j4vzxdsi2hfyg4dlxi-memento-1.2.1.drv
/nix/store/794pyq03mdcdpkxm8zhppdm7whh9sj3p-meshlab-2022.02.drv
/nix/store/n8byx7qjw6r2xq91f9ja3ni743z02xl1-messer-slim-4.0.1.drv
/nix/store/chpvy36fk5hmlxd7j1rlgd93jrm09mfc-micromamba-1.4.4.drv
/nix/store/xv8s7wp85sh833v16zpg2g7yh7dbyd45-mikutter-4.1.4.drv
/nix/store/0ll1v2rbig34q5s9ybgi2grcq4xfaysd-minijail-tools-18.drv
/nix/store/6svsnlqc49c49aj42r6cf39j5cdzqqva-minitube-3.9.3.drv
/nix/store/v0mzmhfq4hwqgz0fk4dj4rd46hhzpgf4-minizinc-ide-2.5.5.drv
/nix/store/dklaz9f18852q3c5jig5dqkvp1ifv5zc-mir-2.15.0.drv
/nix/store/n68k1xsqzsb63lzf7i04yqqhz2rajjbg-miriway-unstable-2023-08-30.drv
/nix/store/5whh7yyj76isr4m1w3rqpm6f5r2p09bv-mirtk-unstable-2022-07-22.drv
/nix/store/11vwvi2pyysmf9545hbwl8a5a5bbvylc-modern-cpp-kafka-2023.03.07.drv
/nix/store/10nkyznjh37kcjq5m4sl3091izi5mdx3-mold-2.3.3.drv
/nix/store/2dpbf5n9sikmqphp0r6dgvjyw574lh4r-mold-wrapper-2.3.3.drv
/nix/store/naxajlw7wdqsavsdbn9yj0lanmdmqjzn-monado-unstable-2023-08-22.drv
/nix/store/n25bywfq2jxd9ivlhw0srcaycbjdac24-monophony-2.3.1.drv
/nix/store/x0mw1y1534r7yz4wzhcgvxy85kk1lpkk-mooSpace-unstable-2020-06-10.drv
/nix/store/3vzzhgkv8y1x5n8vxk5gaw43ys8mfjpc-mpc-qt-23.02.drv
/nix/store/9hz085zkab83l54xkfiz96zz08zv93c3-mps-1.118.0.drv
/nix/store/bq5l21njlr5k2qmybyybx770vbvi7llb-mpv-with-scripts-0.36.0.drv
/nix/store/hfbdm2bifd5vfznzjdyg7byhdakcd40h-mpvpaper-1.3.drv
/nix/store/2xighjfd3nb414yakvm5iwkd9r3cxxvd-mrtrix-3.0.4.drv
/nix/store/z94b9s0biadb4lzn6f3l7wvkkcwr0cn3-mrxvt-0.5.4.drv
/nix/store/5r4rlnjznb5n54g3jnrq48i5nbfiq279-mstflint-4.26.0-1.drv
/nix/store/jghv5b0s877vnkcqnijaknl8p5n9k8c0-multipass-1.12.2.drv
/nix/store/6vy43g84rkv6ry2af26hvzfwcq8lcjms-nano-wallet-25.1.drv
/nix/store/0bazrhkqw8vr5jc6lvn5prx48b9zw86y-nanosaur-unstable-2021-12-03.drv
/nix/store/q08h2g19fxg493wnwb4rwhsypb105mvk-nanosaur2-2.1.0.drv
/nix/store/75d5w58rg7api80asv1bkby8v6wdiw8k-natron-2.5.0.drv
/nix/store/p11cn5w5736q4fck100yfz46fw1123cz-ne-3.3.3.drv
/nix/store/f5sbjj1wgj9mgrl4ill0vyjgy5fykqdk-nearcore-1.30.1.drv
/nix/store/95ja2ps8lwdishmkb93q73h5ybx8y9ld-netcoredbg-2.2.0-961.drv
/nix/store/lish4zpan8riy10n9rbh4j96dr1d3bmp-netevent-20201018.drv
/nix/store/i2b1bqwvlr7qr76vj4gkjlibaly3ji95-nixnote2-2.0.2.drv
/nix/store/s2jm5fbpgxjpqm0fswq08a5114r4bz6n-non-unstable-2021-01-28.drv
/nix/store/828djx4s3qc2l8nss686jzyw5mshg3dd-notejot-3.5.1.drv
/nix/store/w6za724b7dvk0krpzvvpv110y180hcg4-nsjail-3.4.drv
/nix/store/n0a8i7fmr2qyd21xd9xc99d1pla0148r-ntfy-sh-2.8.0.drv
/nix/store/cxpm0lffw6599wd5szc1xrmgadzkhxhf-nuraft-2.1.0.drv
/nix/store/j40r5rqhmmf96v0ms4jvxvybar6nl4rg-nuweb-1.62.drv
/nix/store/p1p1wiq328q2jizyprlnplmcqqbx2vxh-obs-studio-29.1.3.drv
/nix/store/13whgg3makbggzknc3g5k7xyzgv4b1xh-oclgrind-21.10.drv
/nix/store/rlzrghx3jr08h2pjwwajl9a65wq6g01f-octopus-0.7.4.drv
/nix/store/n4hz6ys59kx6kc5z9nvfmivhad38hz42-omorfi-0.9.9.drv
/nix/store/p3mfgb2bnf8p57wsrii8yr6v7klrvghy-onnxruntime-1.15.1.drv
/nix/store/bg3fsbgksm6wlrf93g85s5anaxykm2w7-opcua-client-gui-0.8.4.drv
/nix/store/fm9mk6rqr601g53a88l924xzwkxn25k5-openboardview-9.95.0.drv
/nix/store/hgym1xlphfrypxafyg9ik1mlvb0mbhgy-opencbm-0.4.99.104.drv
/nix/store/gisr9fmc8yb0n09fv4hjlsk30ikncas0-opencollada-1.6.68.drv
/nix/store/j7fbv7f3kwqjwrwqg7jwcdha5nn5lff5-opencomposite-helper.drv
/nix/store/914r5y8zgf3af7x4mx95fq0bgcpnrw3c-opencpn-5.6.2.drv
/nix/store/7bf9wbrjwd0l3am4r1hblmf19x9yv74h-openems-unstable-2020-02-15.drv
/nix/store/9fqag6ickirq2p97ajld9hxv6g2m6bx2-openethereum-3.3.5.drv
/nix/store/85fldyxshsqqmnv6iabw8nvivzraqdzc-openjfx-modular-sdk-15.0.1+1.drv
/nix/store/2bbaxv550m8gim0aw5vrkiylnkzrzkzm-OpenJK-unstable-2022-01-30.drv
/nix/store/g6imh7c5cy3z81ric4c9a0dl7lmdsppm-openloco-23.02.drv
/nix/store/3zlzircg678y0f7irrd6gqi3hb8hxp96-openmvs-2.2.0.drv
/nix/store/bbjb30brx2wg999d48jj7lqgv03l8c47-openmw-tes3mp-0.8.1.drv
/nix/store/f9jr4rsafhzcdgqsr15nwp81x0kgfxm3-OpenSYCL-0.9.4.drv
/nix/store/zh1sr6396y47q5vs2fb1aqn4p121fbgy-opentoonz-1.5.0.drv
/nix/store/r9x1y71sdn7g51ik0mhlr5l1ns9dr8h8-opentx-2.3.15.drv
/nix/store/yqwq43h93m9f6irw78gpgqf24bxp6csy-openvino-2023.0.0.drv
/nix/store/gc450msp3yc6qxpr5wsabngr7lfgc8ra-openvpn-auth-ldap-2.0.4.drv
/nix/store/vf1f6yjm85730cy383wiff9685wawiz0-organicmaps-2023.11.17-17.drv
/nix/store/bqy9msrw47iq03wfch3zzfrmgiwpanpq-osm2xmap-2.0.drv
/nix/store/bsl3y7xdnf3651j4qrz699wq1ip1p9jq-osmscout-server-3.0.0.drv
/nix/store/ib53fpamxi0dcq23fn7amk5kjg6k7sqj-osrm-backend-5.26.0.drv
/nix/store/vk37q746mb4gw39jhrc5w27q6yfafrpm-otel-cli-0.4.1.drv
/nix/store/s043y9z8mzz4vqfvs8v8akdz9khj5swv-OttoMatic-4.0.1.drv
/nix/store/qnxs1amjgghk49pc3wdaksmknmayh7m2-out-of-tree-2.1.1.drv
/nix/store/xs4mkzrdg9hlv4rgh2xih0rk3hxr24r8-p4c-1.2.4.1.drv
/nix/store/m8lk7izr0mssfk2wc7x7g5r60rdw2rwd-p4est-unstable-2021-06-22.drv
/nix/store/gy6h16q6qlm728nn6m2y0cc93468rzm8-p4est-dbg-unstable-2021-06-22.drv
/nix/store/g43gwfg9sz66hlky0lf44kxfcan7nn7p-pagefind-1.0.3.drv
/nix/store/y37c5bbpd0kjzp8sb528mw72fgmc24cv-pangolin-0.8.drv
/nix/store/98rwsmfjl4wyf5gadg7f7hk715c76fys-pangomm-2.42.2.drv
/nix/store/k9q6njgjj5kr8r9a906laza6mxvvbj09-parrot-1.6.0.drv
/nix/store/yad9g4k98v53v3fkd1vnj971s7l1k264-particl-core-23.0.3.0.drv
/nix/store/lnn1d8zhjwj5ki6in5c9p2s7qz59k7ra-pcl-1.13.0.drv
/nix/store/rzspsmb47q79z0rappayi1w047rh64k4-pdfmixtool-1.1.1.drv
/nix/store/mkl9bakxi1zlyhgiwpxd2p8wb9j5l7lc-pdfslicer-1.8.8.drv
/nix/store/i5xlpql7km4r5s4lg4d37lh8vys6ri8b-peek-1.5.1.drv
/nix/store/a5kmmbv7mrrmkpci1nq9jk323s9ygjzf-percona-xtrabackup-8.0.34-29.drv
/nix/store/a5kmmbv7mrrmkpci1nq9jk323s9ygjzf-percona-xtrabackup-8.0.34-29.drv
/nix/store/v1a6cgfwf0rap48aiglvm796vdghi3a4-persepolis-3.2.0.drv
/nix/store/ipmvpvvmbw9lwqsh1yv54i39bd80p60z-photoqt-3.4.drv
/nix/store/3jbgskhrj1d0sq4sish3rzvs2k4jfyrd-phpdocumentor-3.4.1.drv
/nix/store/n1z6lvyky0wgv37znyilpznz8iana31f-pingus-unstable-0.7.6.0.20191104.drv
/nix/store/qi6y18aab1xd5dp0xdqh7yyd4k454h79-perl5.38.0-pipe-viewer-0.3.0.drv
/nix/store/2dnhm2nd59kgr2sjrw8jjz821diwlgr1-piper-phonemize-2023.11.14-4.drv
/nix/store/fsfw34cr2fc96kl752lycnxar0dxhr9d-piper-2023.11.14-2.drv
/nix/store/l2gbcvyjypq2h3zpzqygc3i2yarawi50-pipework-2017-08-22.drv
/nix/store/yimxcc1x1yv5ka01h615qqgl9z9cmhhq-pitivi-2023.03.drv
/nix/store/jrpfrwffp8khc42yhdrrz13gg9x0pjsz-pktgen-22.07.1.drv
/nix/store/rrw3432r5b1z2gq1s3avy959pqxh8lgb-plex-media-player-2.58.1.drv
/nix/store/7n0ayp2izkn2qg0hrppxq45wdv5jxjra-plex-mpv-shim-1.11.0.drv
/nix/store/y6mf6qzv4c1pdaijacspckn7ybm9s8li-poac-0.5.1.drv
/nix/store/4aqr5ff712gvsxpcw2lpb58hhq0p1r97-podman-4.7.2.drv
/nix/store/zslnarhmainxl6635a12whlxr6l216v4-polkadot-1.3.0.drv
/nix/store/dw05lrg9m869nhifg5vw23h5xr2dw8j1-pomerium-0.23.0.drv
/nix/store/sp2pk6xs9acywh0bv07z9qhwm35l5w6w-corral-0.8.0.drv
/nix/store/4lds643152c0yml0ihvm8xszjrxg74xi-ponyc-0.54.0.drv
/nix/store/n5w58ynkjfk319skf99119mpsb7hz8ib-popsicle-1.3.2.drv
/nix/store/dsx4wvhh288aznpgrcw4ai4z5zix6r1b-printrun-2.0.0.drv
/nix/store/y7nbw3ih5qm6qq9bvb3ygykydfd3m9mj-proj-7.2.1.drv
/nix/store/bvbnzn7ni77irf75kl15ryr3qhj009jk-prometheus-2.48.0.drv
/nix/store/jr30ipgypnagg7jgzpscidc034gqjc90-prometheus-nats-exporter-0.13.0.drv
/nix/store/agnw1hw5hcr53a8ndp1ipgpp9f11zmym-prusa-slicer-2.7.0.drv
/nix/store/ynxrnyqvp7s7kwnd0kxixjjhmnd6mymd-psi-plus-1.5.1650.drv
/nix/store/aknh8bk8fydnrhlr5f1wpnnyahjmzb4z-psw-0.2.0.drv
/nix/store/0x7sp7h2fl9w692cc7csy9330g57isg0-pubs-0.9.0.drv
/nix/store/7bldymqhm240plfqgbf1n01z8m74qp12-pure-maps-3.2.0.drv
/nix/store/jnbair0lz1lcyqb2m25xlpcr0mf4rn2r-pw-viz-0.2.0.drv
/nix/store/0avz6kdfr6wvjifq34ckc0jhqdfd3gp5-pynac-0.7.29.drv
/nix/store/2507bkgfb8g5mwsasdz83a1mcp5q01j3-qimgv-1.0.3-alpha.drv
/nix/store/jgghcza1vnxq1c3apnhkmkv9kyzm9jqf-qlcplus-4.12.3.drv
/nix/store/8rvphab45x00fgq9q03kp5i71s8yacdx-qmk-1.1.2.drv
/nix/store/9b5mijv8s0m9q1nd7yl11v0illfjdw2b-qradiolink-0.8.11-1.drv
/nix/store/269yglxy3gfp3b3hrgpw3pzlny7dkwzd-quiterss-0.19.4.drv
/nix/store/0ah8s03afnklvph5dzwy9z6p7qy6c64n-quorum-23.4.0.drv
/nix/store/7f472dy7si76xqzk1p60a6lqkz11q4gw-radioboat-0.3.0.drv
/nix/store/npfdkk8srb1zz31f7lbmzw139yj9yj75-radiotray-ng-0.2.8.drv
/nix/store/2hkr38v0dviffyxwylpkn5fh12vqczw5-raft-cowsql-0.18.2.drv
/nix/store/dm9zlw9bq7jm9dynrjhdsrarkvc4lwnm-rdfind-1.5.0.drv
/nix/store/8avvvw1xhrllzbkx39l4h3j7sf04s679-re-Isearch-unstable-2022-03-24.drv
/nix/store/5j7fyb64qbn790a44xvn3s5lld5jz6va-reactphysics3d-0.9.0.drv
/nix/store/mnlhx9fs5i4d34z7aagvwl0vq19ja4bp-readstat-1.1.9.drv
/nix/store/8618l7arbv2lfa42b0nx4ihd9p1g1pqn-relibc-latest.drv
/nix/store/y2v9i26cw2jkxh08px6icg5im1s9p6ci-restream-1.2.0.drv
/nix/store/y3wjim222jgn96dwj4w3v26rdb6v9qmd-rethinkdb-2.4.3.drv
/nix/store/xpbwpm3x12rmijihmv9hr7rjgkbyc9l7-retroarch-with-cores-1.16.0.3.drv
/nix/store/4m57if89k1zpbqwbifcvfpg1qy3028qv-retroshare-0.6.6.drv
/nix/store/c56m4xl2kgh91zdm0idxbimdi2a5g4al-ripes-2.2.6.drv
/nix/store/m3anvm2hh47vcv4pd36hnw4faxbag8d0-rippled-1.9.4.drv
/nix/store/dz6wjfc7lqi7sc591649cgw40c6sygmd-rippled-validator-keys-tool-0.3.2.drv
/nix/store/w0rja8y9y3jvzxi01v7ckl92yri3qilz-rng-tools-6.16.drv
/nix/store/8zklvky5azcswp6qgr0nz4y561xz7rb4-robo-4.0.4.drv
/nix/store/6gjpfnq4y2h694dql7y7lilfiiq381w2-rofi-screenshot-2023-07-02.drv
/nix/store/88kb06h3rh3wx29draijsndr0ydl42za-rtabmap-0.21.0.drv
/nix/store/xij23bvzs9kxblpnxjssy188i2pgj6f7-rustc-1.73.0.drv
/nix/store/vlqsm5b1z1i3gmcghcy5g76c8g65cgzx-rustplayer-unstable-2022-12-29.drv
/nix/store/x7wpliiyj2s99m7yl52jmqz6zcrj88qg-sc-im-0.8.3.drv
/nix/store/35ml8ia8acfrbmff54iv0p62smdkd6w1-scite-5.2.2.drv
/nix/store/fdasyybxf8hvyfnwh768m8mfrlwsm6ji-python3.11-scudcloud-1.65.drv
/nix/store/yvwgxz251kr6k09figbgk7fb8riamkz8-seaweedfs-3.59.drv
/nix/store/9lv4c4zny8jpfpln2kjnw504xnbxz3vj-sedutil-1.20.0.drv
/nix/store/84l33h8a8fndbvk7zxbbp8rhlrbmr3i1-seq66-0.90.5.drv
/nix/store/zy2xxjd978b0xk3v0q1xbygrh5b11xrc-sequoia-sqv-1.1.0.drv
/nix/store/xll3fkbh5il3z15lzvp1ydkz64k76gcn-sfizz-1.2.1.drv
/nix/store/nin61d6axzzh7r1bbbr0r9dv0wyxvaf6-azure-dcap-client-1.11.2.drv
/nix/store/7c2vm537gca1jbrv1w6v080yj2ih8wy7-sgx-psw-2.16.100.4.drv
/nix/store/hbamk1iw8b6jzy7gydbiwz2dlm7qg6y8-sgx-sdk-2.16.100.4.drv
/nix/store/mmnia7z94iwh5l7i00x42172izphfksq-sgx-ssl-2.16_1.1.1l.drv
/nix/store/cggch6y9kqzypfrsmkh9g7sp9y5pfbv8-shaq-0.0.1.drv
/nix/store/gaafnxy8h9ln15xmnkyda66m1fpj39dh-Sharedown-5.3.1.drv
/nix/store/c4n5gwmq0i661zhmzwy75fqa9j03m8kw-showoff-0.20.1.drv
/nix/store/zsqnjsyig1v70b9y60dkdpaizw61dvgl-sigal-2.3.drv
/nix/store/mdzlwdk5zc3b2cjf697l9hxn9f020vfh-simpleitk-2.3.1.drv
/nix/store/bxamdlciaajr7fly1akwj5l3bfm80khb-SIRIUS-7.4.3.drv
/nix/store/0sjjrzj0y60c8gj9rz9bjv2xn2cvicyv-sirula-1.0.0.drv
/nix/store/4rzylsadkv6352kg9k7mk4n6bxsz1psx-smtube-21.10.0.drv
/nix/store/1z5ry5amzgq5gbz8azqc3y241bz14q1g-snapcast-0.27.0.drv
/nix/store/yg0216vr7dh9lwvas3npsn65mhm1xjl2-solana-cli-1.14.23.drv
/nix/store/4yrylmh513ybwq6bx8gpkgg3md7434pw-solana-validator-1.10.35.drv
/nix/store/3kdpqdh281yxi7qrzk2b9ahpwyh9yrpj-somafm-cli-0.3.1.drv
/nix/store/iqh0dh74i0i0qccrsc7sk49d0fxvdijr-SonyHeadphonesClient-1.3.2.drv
/nix/store/17x8ac95q7mwbqrx0bvrqzzybn1vz6g6-sortmerna-4.2.0.drv
/nix/store/8389wks9wa6ny1ajnlv30d3nq3w9vz3c-soundkonverter-3.0.1.drv
/nix/store/pkp0mag992j5xyp603nj5p0a6hk6lhgy-soundux-0.2.7.drv
/nix/store/bns9zilpyk8kqlp5ls6cm7wwivq5q31n-sourcekit-lsp-5.8.drv
/nix/store/85dwghrr26garq3ppjwi35jii5kgmgja-sptk-4.1.drv
/nix/store/1m7bdj284rj0bn0rslxw841m6mc3ch6a-sqlcheck-1.3.drv
/nix/store/v1blmfqnn7739n5ncyzadfxa9y10v620-squawk-0.24.2.drv
/nix/store/f0zjmxbkrr58b9za8xlvfjxwg63i2i0q-srsran-23.04.1.drv
/nix/store/ll62qivkbj7ivrlwfcb1cqyhdagdcfqq-srvc-0.20.0.drv
/nix/store/365avdmdfvxpafyqv76icpyj2r3cws9g-stabber-unstable-2020-06-08.drv
/nix/store/3ga2651rbng5fb38plj3zy6s9zdbyhr0-steamback-0.3.6.drv
/nix/store/m6jmpbnbj44gvj9mc7d7f9sv16hvna5n-stellar-core-19.14.0.drv
/nix/store/184015jf3yza019l4dw1j52hj98as5bj-stenc-1.1.1.drv
/nix/store/5cz9his0km29smz6llh1a4hgvc79kicp-stone-phaser-0.1.2.drv
/nix/store/h0k0pzsqm137whdk8wmb3ynbi4m629hr-stp-2.3.3.drv
/nix/store/746lz5snc9rc3pbjzp2a93an7k1bysfv-stratis-cli-3.6.0.drv
/nix/store/w01zirgi4zqgbkicaag07n4ccjd7zsip-stremio-shell-4.4.142.drv
/nix/store/w959467hax4gvi4q127jqr3w2i1yw5lh-string-machine-unstable-2020-01-20.drv
/nix/store/92zp6z7q7bn81ghlmcsrm5665wpj826m-sublime-music-0.12.0.drv
/nix/store/j8kynwpzjzr8z13p1a27vb61bml1fx0s-sumokoin-0.8.1.0.drv
/nix/store/93pxzqwk3mxjnrqwnclpig985qanf4xz-sunshine-0.21.0.drv
/nix/store/5sdj47ld9sb2hnha8zgbaz5q6v93r4q3-super-slicer-2.3.57.12.drv
/nix/store/rvn0sp1cwvvyyfdvzipxa8vp6fhnpbf3-super-slicer-2.5.59.2.drv
/nix/store/i4cszc7wh2xfy6s9k4k81b38v9ypz9sv-super-slicer-2.4.58.5.drv
/nix/store/f27bw4x8vj04iqkak14ig4bi506msysm-supertuxkart-1.4.drv
/nix/store/lkzls5f38vvfg9d02zyzghqk4fmwndd6-supertag-0.1.4.drv
/nix/store/zj0ic8ak7jwcvaaym8lwvbnq95qg0kcy-surge-XT-1.2.0.drv
/nix/store/yccz0fpal423s917cjvjppzxl9jx0bj4-svaba-1.1.0.drv
/nix/store/pag6jbvh0w7ard23mr30jmc8shs9l5x6-swftools-0.9.2.drv
/nix/store/cml5lxbdn3xfcj9p6ad5dpxk23cx6yf9-swift-wrapper-5.8.drv
/nix/store/yj511fmg59dj52nqcxp06mz1bcqp25km-swift-corelibs-libdispatch-5.8.drv
/nix/store/w9wiy8a5fpjvh6m6z7j3gqk2ncjzdl93-swift-format-5.8.drv
/nix/store/n4q2amm4ikv33nf6yf14gaqlmlswzf3h-swiftpm-5.8.drv
/nix/store/jiddm3dhdvmyiavgkc6b19i3w746ciwb-Tambura-1.0.drv
/nix/store/x0i684385dcrj4z0sikcm44jlvs1vi95-tartan-unstable-2021-12-23.drv
/nix/store/7a84k0xjwzndamggha7yb02r8nnsl509-tbb-2021.8.0.drv
/nix/store/qbgwig2qgpzkpkkkvn4908d2a4izl7id-tensorflow-lite.drv
/nix/store/b1c30x6ijbv4z0kq0pifxqysb7j9rh4j-termcolor-2.1.0.drv
/nix/store/qqnwply4lxg3v5li1asahyq9rp5z0gc6-termonad-with-packages-9.4.8.drv
/nix/store/ddpy26436rlih3i8jcwbv87asx89bs6i-tev-1.26.drv
/nix/store/472rp9kbcvdxnfrls5xzp7pc8rcp9nms-texlive-2022-env.drv
/nix/store/pxixbxrnxyca2ichx90vmvwxsb7mv5dk-texlive-2022-env.drv
/nix/store/hgy6yl5z4jvr3dbfxlnclmml20jjw8xi-textual-paint-0.1.0.drv
/nix/store/3pabicazaixbb1q34hqcqz7vl2xh1idn-the-powder-toy-97.0.352.drv
/nix/store/4iq9a3sq33zsz2sna3ibbg2fw41w7hhf-therion-6.1.8.drv
/nix/store/3xlcb5zq86bzvia04rhmpbr45g7bvhyf-thrift-0.10.0.drv
/nix/store/186zijqll0a4l33b1r5apgdpi721mmrj-tidal-dl-2022.10.31.1.drv
/nix/store/bagfw2zsm32gx38n115jrghljww98d53-tiledb-2.8.3.drv
/nix/store/nj1wbz8jws0zh57cwgajz9ds3rygmxf2-timeloop-unstable-2022-11-29.drv
/nix/store/s7lrg2xw3khx9jwap9l2jzbfx4cbny8s-tinygo-0.30.0.drv
/nix/store/d68wzj5ckdgh15b0hjx8b5cpzjvnxzks-tiscamera-1.0.0.drv
/nix/store/kdm9lpw3s6lhjxk0lkpk55m678jd1p6n-tomato-c-unstable-2023-08-21.drv
/nix/store/888kg13cjcqwm271286n9fmxgwryhg6k-ton-2023.06.drv
/nix/store/f9zvby477za347szvdxpwa9dzvhwbl1i-tone-0.1.5.drv
/nix/store/8xrb85k6g2casnx4995sfwwq0xa7vb60-toppler-1.3.drv
/nix/store/sj3hxc1gn2880hm1fzr5limv86hpwj5h-tremor-language-server-0.12.4.drv
/nix/store/6rqhc6b9rwsan3d3df6bpjnwas6xhc3z-tremor-0.12.4.drv
/nix/store/aqxym2h210ayi6vpjs022h5rizkv257r-trojita-unstable-2022-08-22.drv
/nix/store/qr5r2ljs25pr1qq6ky1ijgmx4l0f0j6w-tulip-5.7.2.drv
/nix/store/vyp494n32pdfk0fmllqi5rad48ly75m5-turbo-1.10.16.drv
/nix/store/pkqwc006lhf4jn1nav97fn1hgf3q7vfh-ueberzugpp-2.9.2.drv
/nix/store/5vjjkcxzrjg874qnvaq8c0lb75mal8wq-umr-unstable-2022-08-23.drv
/nix/store/4gps39an2sprg1ijn63kxrxyhix5byy8-libunicap-0.9.12.drv
/nix/store/hj65r29v699q84xhg9syd8nf6czn5hxp-urbackup-client-2.5.24.drv
/nix/store/ia9lzqsvcj115iwc460d1kcp26nspfhg-usbguard-1.1.2.drv
/nix/store/3d423d8k52lm7gzk9x4ing3cx8zhmc5s-usbguard-notifier-0.1.0.drv
/nix/store/3z9ivn2hp416h5indl7qm7sfpbpjcpqf-ustream-ssl-unstable-2023-02-25.drv
/nix/store/f40l7slzwkylw6zrafdcf68rmfcspvg6-vacuum-im-unstable-2021-12-09.drv
/nix/store/6ngmgrxaypwc3k147rcg2nmjhfag1rlx-valent-unstable-2023-08-26.drv
/nix/store/8n326j24rwzq5v9l8h5pcrsfzjgffw96-valhalla-3.4.0.drv
/nix/store/kaqb6a3n37ygl2kdx84gmzvs3wz6y2qp-vertcoin-0.18.0.drv
/nix/store/73gidx6lxj02kw6mnxwb26zf1gzlzjay-vertcoind-0.18.0.drv
/nix/store/8jj3wmv5j41yhrg78dzz0cc9sqmsadwi-veusz-3.6.2.drv
/nix/store/iff4rgmsbbp03dp80k6irprvw3mq1ys3-video-trimmer-0.8.1.drv
/nix/store/7baflyqg2wgdv0jylkxpi8pif92cbx1b-virtscreen-0.3.1.drv
/nix/store/vbk168c1bbvack9iskgv03iqm2nfmmfa-virtualbox-7.0.12.drv
/nix/store/y8ag9bjfblxgf0bivarjrj5hndmkida5-virtualbox-7.0.12.drv
/nix/store/c2bi4n676j5iaz9dbpfm71mj13vlgf8h-virtualbox-7.0.12.drv
/nix/store/adfyg68jsync277qhdbzw22b7xzd1djd-vivictpp-0.3.1.drv
/nix/store/zaj1vmpl0ccsc141k0wfjn9bss2bw0v9-vkdt-0.6.0.drv
/nix/store/pm9rm6lhqywn4fxcvgdp6wilv2mshgr2-vkdt-0.6.0.drv
/nix/store/pk4l8n7r1ld0z9p5i9lam0zxa0qg672f-vkmark-unstable-2022-09-09.drv
/nix/store/8fksfllqs5j351ksm1yngfvzf23dcd0r-vlang-weekly.2023.44.drv
/nix/store/5sb65rfcpxkj4bis02ln5bfgi4j35ha8-python3.11-vncdo-1.1.0.drv
/nix/store/0mcmfhdpgnrkf350dn6aiyg21r0avsr4-vokoscreen-2.5.8-beta.drv
/nix/store/z34abmaxrfd5zc3g0zjqp9kb252lklhf-vowpal-wabbit-9.6.0.drv
/nix/store/aah6w3iqra9mz90wxpc2zyqzspfxd1mx-vtk-9.2.6.drv
/nix/store/ggvmzhir3r22lks5x7lyigyjpg7lqv99-vtk-qvtk-9.2.6.drv
/nix/store/aah6w3iqra9mz90wxpc2zyqzspfxd1mx-vtk-9.2.6.drv
/nix/store/ggvmzhir3r22lks5x7lyigyjpg7lqv99-vtk-qvtk-9.2.6.drv
/nix/store/1rm304zm7yfxp0l50h2jmgbn5ih9cg8a-wavm-2022-05-14.drv
/nix/store/kp7rksf01b32h4czmh81manvhdz3r6n1-waydroid-1.4.1.drv
/nix/store/n5dpvpkqsz4vwwqnaph83dra9dkmzr2i-webmacs-0.8.drv
/nix/store/fwx7sjz2wm1m0m9f548rb684qhc0ba8r-whisper-2.0.1.drv
/nix/store/icp9gnzqgipk3vh4kff7j1whs4czxik8-whitebox_tools-2.2.0.drv
/nix/store/cszghqvffzbqv5n57dis3savfqkixmcs-windmill-1.210.1.drv
/nix/store/bw0p9gmxa0izha2ib6bipn72fz2k51n7-wkhtmltopdf-0.12.6.drv
/nix/store/y928fjc30fgc2gwn6zs10awfljws550p-wlcs-1.6.1.drv
/nix/store/fmm1pmklvyini678wjri6ir284cmghvx-wownero-0.11.0.1.drv
/nix/store/xl0v50xg4hpq8rsygn5g6hxmnjhv0nf8-wrangler-3.15.0.drv
/nix/store/7wf6h68ijjqjvz4x0x0av6jk5k1rb3w2-wtwitch-2.6.3.drv
/nix/store/pdhxbm4lm30wdj6djs8dkxxji0l0izif-wxSVG-1.5.24.drv
/nix/store/zs5mfhv1s5hgn90df1j762ys56wyjjxh-x16-rom-44.drv
/nix/store/3clqjm50z562wfki0r9qbkxakhnkldsp-run-x16-44.drv
/nix/store/1s8a9rh0172gdhd3gg505k03yazb3c36-xcodebuild-0.1.2-pre.drv
/nix/store/9wdwslbpvlc4kkdgqb2063h3v02hvh5y-xcbuild6-hook.drv
/nix/store/nvgnm7dx9mg2ky4525h2bgqv7f2b9ki5-xcbuild-hook.drv
/nix/store/1s8a9rh0172gdhd3gg505k03yazb3c36-xcodebuild-0.1.2-pre.drv
/nix/store/rlb7lrhhgfr2ymsaam4qz9w2n138xpsr-xcodebuild-0.1.2-pre.drv
/nix/store/465j1xhsg0224qbdxfbhfqd4vmzz4qrs-xmr-stak-2.10.8.drv
/nix/store/9m4afi1r2sp0dwpdb1q9faky4vxw0iij-xmrig-mo-6.20.0-mo1.drv
/nix/store/pyfi0zn9cj49786apr739y28ic8yjyw8-xmrig-proxy-6.20.0.drv
/nix/store/hvzp78n9chgnkp1kky27pk6nv739aw7p-xyce-7.6.0.drv
/nix/store/kxjs689spwjnnh4sp5c9dbgswqidd0gb-xyce-7.6.0.drv
/nix/store/dprds2jv8xb9czvs1qz2gf180541zdhi-xygrib-unstable-2022-05-16.drv
/nix/store/19c8ljm3grx993p7j808vfjh658icpbq-yabridge-5.0.5.drv
/nix/store/5dbhz5g2dn1g115vbd2p6c2wc0md2k1r-yambar-1.10.0.drv
/nix/store/z19s6qama5dh4nllpdf5qqh24d0np12g-ycmd-unstable-2022-08-15.drv
/nix/store/s5aqqd2djvv6hryp5g5z36schhw21nxf-yosys-bluespec-2021.09.08.drv
/nix/store/aiqq6yh58gv6vrbppakvbywbq8k7k77i-youtube-tui-0.8.0.drv
/nix/store/w2qwzn4a845cf33m04440fswhm5x1maz-python3.11-yt-dlp-2023.11.16.drv
/nix/store/a0g5jgkzd1ri5299gl4zp52arzvigkg4-python3.11-yt-dlp-2023.11.16.drv
/nix/store/bzqkznzv2xm31b7bf3qq1yqpnwjg9l0g-ytcc-2.6.1.drv
/nix/store/lpbb56vm01gxrkhh3jysxibz52failnz-ytfzf-2.6.1.drv
/nix/store/621jkknzwyaikjslh26ym6g01agj7q3x-ytui-music-2.0.0-rc1.drv
/nix/store/llz2b1lsrxj57yq1vr029mk0vwkf334m-z3-4.12.2.drv
/nix/store/r1rai3bsv65q5imqppn43iv04x0q29sq-zenith-0.14.0.drv
/nix/store/8mxkf719knrq4024h22829hz980y2f98-zenith-0.14.0.drv
/nix/store/ky2swfsq1w2xpp3mglla9800b26x054c-zerobin-1.0.5.drv
/nix/store/nrgg8bylkqwc4mmhp8whpxypz2kp9ibd-zettlr-3.0.2.drv
/nix/store/sx7sghz2sfrzr1msq5c9h2rlgbpyxm62-zitadel.drv
/nix/store/jy9salgxd9r18snzyl55fjfdd8awgs8n-zrythm-1.0.0-beta.4.9.1.drv
/nix/store/ka1gnr2ddsnk8gmfb5lw0jrh3fvq206p-zynaddsubfx-3.0.6.drv
/nix/store/xxvdakzkas64959bfxxhpcb7iwkg62if-zynaddsubfx-3.0.6.drv
/nix/store/cms8z26mdvzq4nsgv9n7mhibar2f8f5i-zynaddsubfx-3.0.6.drv
</pre>

- [x] 2023-Dec-05: 341 derivations fail to build (rocm disabled)

Will need Hydra for the Darwin builds.

Includes:

- https://github.com/NixOS/nixpkgs/pull/271954

<img width=66% src=https://github.com/NixOS/nixpkgs/assets/54836058/c7e8dfab-ec01-472e-87bf-f872e2cfe6a1>&nbsp;<img width=33% src=https://github.com/NixOS/nixpkgs/assets/54836058/21b50142-2e01-495b-a410-e4a6a3c0faf0>

## Description of changes

## Things done

- Built on platform(s)
  - [x] `x86_64-linux` `tests.cross.sanity`
  - [x] `x86_64-linux` workstation+server
  - [x] `powerpc64le-linux` workstation+server
  - [x] `aarch64-linux` workstation (cross from `x86_64-linux`)
  - [x] `mips64el-linux` router (cross from `x86_64-linux`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/268097
base-commit: de97011ef551fec35a192b9dc6b3d189eed5dc2a

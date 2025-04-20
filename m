From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: drop uses of `libsoup_2_4` where possible
Date: Sun, 20 Apr 2025 08:21:42 +0000
Message-ID: <398783.c2817058959@nixpkgs.nixlore.dev>
In-Reply-To: <398783@nixpkgs.nixlore.dev>
References: <398783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398783#issuecomment-2817058959
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging a bunch of things into this, i get the following list of intersecting libsoups:
```
shared: /nix/store/ilrf950ylh238m6gb17w9fvl06c7nar3-gthumb-3.12.7.drv
shared: /nix/store/9694wmq68v7wr27b4kz644qv8hivbakr-notes-up-2.0.6.drv
shared: /nix/store/fpwq55yc8l33dksh2if4kgx569fx75np-trillian-im-6.3.0.1.drv
shared: /nix/store/gqqgj6nm232x83whfmxyp5gl8cak2y4c-xiphos-4.2.1.drv
shared: /nix/store/4knd9zb9n0wfvvp1723kqq20fsy06jpr-ansel-0-unstable-2025-03-27.drv
shared: /nix/store/lbyhy5j5ni1kzhfk7jj45xa64xyyzzbn-holochain-launcher-0.11.5.drv
shared: /nix/store/1a1n7c28ysnwcxflhmzmn3prlvbwvnsp-chicken-webview-1.0.1.drv
shared: /nix/store/jf825gzbg1s5yrkdrpiw1g4v8nhgmazk-airwin2rack-2.13.0.drv
shared: /nix/store/7rn90p3n7lwczxlf5chjd0rfxx571caq-bambu-studio-01.10.02.76.drv
shared: /nix/store/jl8xazcip6bgwjq66y724l27g91c58zz-gui-for-singbox-1.9.4.drv
shared: /nix/store/4hh4kqiwcc614k66vcgjmcxx3mjqwd14-insulator2-2.13.2.drv
shared: /nix/store/wpxm92vh94pimjcvdwfac6wqsrvxc64y-rymcast-1.0.6.drv
shared: /nix/store/ypmhwfvd5qvmn0jxi8da0fgj9nl7ck60-shotwell-0.32.10.drv
shared: /nix/store/ms2lrz2r8ph806n0ydp1a9nkiayinism-intune-portal-1.2405.17-jammy.drv
shared: /nix/store/6w8hblji70w6j0vgqrbw6pq5d3iy7pvm-gnucash-5.11.drv
shared: /nix/store/2y8d6n5r5kr7y8dfl8rh5nw6sm0vwxjm-mouse-actions-gui-0.4.5.drv
shared: /nix/store/yhprg6ds5c3564w4pmp7sjdmr52riidy-yaak-2025.1.2.drv
shared: /nix/store/0w4kdl1lc0ng2zwmrrcya8zb0k5lha96-gvfs-1.56.1.drv
shared: /nix/store/3dvmygrgm1vr8h8z55yzl7k8b6m0jxv0-gnucash-5.11.drv
shared: /nix/store/8vysl6292jgxviam1nm5ga7g8bd82pmi-citrix-workspace-24.2.0.65.drv
shared: /nix/store/lsy2y9s1g51w03zyrsg9j1plby1lrrkx-chow-kick-1.2.0.drv
shared: /nix/store/lpf08j47hjasn88a1njjz9zha6j1rn9j-cinnamon-screensaver-6.4.0.drv
shared: /nix/store/iajr90fr2am65908cismfbn86x4cc2if-en-croissant-0.11.1.drv
shared: /nix/store/3zj4xrdg73hlr4fv0bl15ray7cpfcqqb-xplorer-unstable-2023-03-19.drv
shared: /nix/store/726pfzbqgf7yrwqw00m3k4lmrmkkhhi5-citrix-workspace-24.11.0.85.drv
shared: /nix/store/wgh1rqx2j44qgyl2qla9z8bgfgm3yhnx-neohtop-1.1.2.drv
shared: /nix/store/78maba9xmnrgnphzj1xqjkzjbvkxgdv8-gnome-inform7-unstable-2021-04-06.drv
shared: /nix/store/9cv7iwm7gnq5qicxsy46rs8dyba7syqs-oidc-agent-5.2.3.drv
shared: /nix/store/kcynm0ch1wlhqz0p32dhvzs903sjfpa2-headphones-toolbox.drv
shared: /nix/store/xnz9hshp2all02qq32n1ps0n9incsivz-astroid-0.16.drv
shared: /nix/store/9y9c01f539fb6fmnjl5w94v07c6664nj-surf-display-unstable-2022-10-07.drv
shared: /nix/store/jw3k41isccj71sw6kpdqc7fh7pbr3p5d-glom-1.32.0.drv
shared: /nix/store/j2h4lw4sbizrcg3lq65035raf2a2cza3-tunefish-0-unstable-2021-12-19.drv
shared: /nix/store/z9hkjpx545jr8rsrlg8s4xigdna6vbm6-spice-up-1.9.1.drv
shared: /nix/store/2wlai409dqnc3gp1qs1xsdl2blq1cczg-gramps-5.2.4.drv
shared: /nix/store/qnkh09znd982p5bghc4qcbrjmij0i1wf-orca-slicer-v2.3.0.drv
shared: /nix/store/p4jb4fmr4nszgfkq6bapk96f0qpdxnkn-alfis-0.8.5.drv
shared: /nix/store/3s4swyv0h0j2b34qb52zlzp196b93jpz-citrix-workspace-23.9.0.24.drv
shared: /nix/store/3i7qvk6n0vaaz44bj0zi3zg3b2g1y9vd-GameHub-0.16.3-2.drv
shared: /nix/store/7z7y0mmv6i5fj17qlwgx70180b898nxj-skytemple-1.8.3.drv
shared: /nix/store/74b9a102pxfbv7a13qvm770cppz0phar-quantframe-1.3.4.drv
shared: /nix/store/j0ybx88m20wdqv35423dyfm82x40f96i-caja-with-extensions-1.28.0.drv
shared: /nix/store/6a9h776ai0spwpfiq4k9z9daiivjy6jd-tauri-1.8.1.drv
shared: /nix/store/ap1b6y48pamwkbhdfgpcjdhsnaf1xzys-nasc-0.8.0.drv
shared: /nix/store/84nvhpz8z00576512fvkxpiyv4xjvn35-tonelib-zoom-4.3.1.drv
shared: /nix/store/9lp6k8ryr1fg2v88xzj8m94pxnrfl37c-rquickshare-legacy-0.11.5.drv
shared: /nix/store/6ggp4fygfh2cpgyj9kjav2qiqrvly68r-balsa-2.6.4.drv
shared: /nix/store/7517faawj0cigqzdvq8w6ardypr6kq66-bookworm-unstable-2022-01-09.drv
shared: /nix/store/5vfd452nqb5h9wfahgn23c4kyfvjdrly-elementary-code-7.4.0.drv
shared: /nix/store/7jryj4s91mkkpg7c9clhz873pl799vjf-komorebi-2.2.1.drv
shared: /nix/store/zcmxmxpxh90phv7hkmm87dcv063fhw7m-pot-3.0.6.drv
shared: /nix/store/nsxw04k412c9di4d4x8p5208myv50vpa-fondo-1.6.1.drv
shared: /nix/store/5y23qfggsw0ij3589ypvwddiqv2gh1lv-lifeograph-2.0.3.drv
shared: /nix/store/x43d8sq8ad3vz7kwj1nc597zvnhks12x-citrix-workspace-24.8.0.98.drv
shared: /nix/store/jdlkz48vf4hdnf3c98kyxa77pk7pi41i-cog-0.8.1.drv
shared: /nix/store/7hrcfyagfr2hkpm9qqlxvd09xihkyjd7-rclone-ui-1.0.4.drv
shared: /nix/store/2j9cxxp1a2scjr44wacm1m3rivl77ph8-gnome-notes-40.1.drv
shared: /nix/store/lb13szs4gnjh202f6blqr5brq25sgpcd-sonobus-1.7.2.drv
shared: /nix/store/0yhiz4jrd2rp7z87r3gp102bxxb1wlcl-chow-tape-model-2.11.4.drv
shared: /nix/store/w0dcry6lx7n2wn0mxcr3cm46ynmghnjy-restic-browser-0.3.2.drv
shared: /nix/store/kkgnyk15dpwirp8nncnhk5wfkcrr7l17-alexandria-0.13.1.drv
shared: /nix/store/n7qa5vgd9rrbx23rv2jcfqn6aljdibbx-photoprism-250321-57590c48b.drv
shared: /nix/store/5pi64871mvx6vk271idsgmp9981y8chk-citrix-workspace-23.11.0.82.drv
shared: /nix/store/16rrp6bm3l1m4ahh9ydwzay0nqp8hw3q-geeqie-2.5.drv
shared: /nix/store/hy1prgzig32jda3j1rx61akwfblm9qp4-satisfactorymodmanager-3.0.3.drv
shared: /nix/store/cz11530zb4j4y32pywz3bmxyjk2jdl27-pytrainer-2.2.1.drv
shared: /nix/store/xmlsg2ymw24kr24677ln18g3sd5izr91-aonsoku-0.9.1.drv
shared: /nix/store/916jbmj8qj8f5yfqgmrah1nq74vxc79b-cinny-desktop-4.6.0.drv
shared: /nix/store/hyd5hxjq0vwhacdldxil0aajb16dqash-desktop-postflop-0.2.7.drv
shared: /nix/store/xygk8nnc3g78l2nkdznxrgd2ag13yd7a-themechanger-0.12.1.drv
shared: /nix/store/wcwklhw190rf5nnsx1qwspzgfp6dg9pz-gui-for-clash-1.9.5.drv
shared: /nix/store/i90bl68jj545rcn6bdnfcrwaf8qv9hg1-am2rlauncher-2.3.0-unstable-2023-11-08.drv
shared: /nix/store/c8xicbmjzqn7rdqk16prr2qsr9jqbdsf-snippetexpandergui-1.0.3.drv
shared: /nix/store/8cwpim5r0saj0s79nrpw3nxw658n2aaj-hqplayerd-5.5.0-13.drv
shared: /nix/store/clvilm1h15rhcacs63ijimsnw0vrxvgf-sparkleshare-3.38.drv
shared: /nix/store/4a4y0mcc5g5k0jmyz2v16mpzal67pf7y-dorion-5.0.1.drv
shared: /nix/store/qzaiyx9cqr1bgm9390889d75w9ln7hgj-catppuccinifier-gui-8.0.0.drv
shared: /nix/store/qanga6sw0m010ayyljng6kwgyzadvk3r-citrix-workspace-24.5.0.76.drv
shared: /nix/store/97cf8yfy338bkshw959a9pxfp6pmgq8b-gnome-recipes-2.0.4.drv
shared: /nix/store/zy6jyzln13q007rrjfksrj8c1anfbymq-meteo-0.9.9.3.drv
shared: /nix/store/nvip6izaiv2n93nps6v15cb6qnmsaikr-luakit-2.3.3.drv
shared: /nix/store/1mxzsx9dqbg45jqpb14yyw0mvjidcls1-squirreldisk-0.3.4.drv
shared: /nix/store/zz66amdrspfpsmnnn8iy7vwn2xyabl5s-gfbgraph-0.2.5.drv
shared: /nix/store/8y73lalwcx8nhg56sdfd8fiwcj0mv3zh-ario-1.6.drv
shared: /nix/store/yzvvlaz16xfs2dxi9ij2xsyv2ydma55x-gpx-viewer-0.5.0.drv
```

List of things i merged into this:
- current `master` branch (has a bunch of drops and safe updates)
- https://github.com/NixOS/nixpkgs/pull/400157
- https://github.com/NixOS/nixpkgs/pull/398018
- https://github.com/NixOS/nixpkgs/pull/398999
- https://github.com/NixOS/nixpkgs/pull/341884
- https://github.com/NixOS/nixpkgs/pull/400022
- https://github.com/NixOS/nixpkgs/pull/399416

Of the list, i am now checking `cinny-desktop` which is the most relevant. All the others probably either work (=don't use webRTC) or are not too important.

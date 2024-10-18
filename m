From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/virtualisation: add shared options, merge various diskSize options
Date: Fri, 18 Oct 2024 19:34:41 +0000
Message-ID: <341058.c2423113632@nixpkgs.nixlore.dev>
In-Reply-To: <341058@nixpkgs.nixlore.dev>
References: <341058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341058#issuecomment-2423113632
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it looks okay by now? After disabling the manual, all changes seem to be triggered by the different revisions/nixpkgs store path propagating.

 nix-diff
```
- /nix/store/p0xxb4c6xyb8aj6rqv0vzw9rdrp1zg36-all-images.drv:{out}
+ /nix/store/fnbg1hyaw6w98p67m98s5za6y0zydsh7-all-images.drv:{out}
• The input derivation named `azure-image` differs
  - /nix/store/im2zbf2dnqrqcg2qbvlx4zjmdpcnv96h-azure-image.drv:{out}
  + /nix/store/s73jwszqq264sr4p075zv0m21gg411q8-azure-image.drv:{out}
  • The input derivation named `closure-info` differs
    - /nix/store/35g8xkv4q43j85i5ilwhg3rigfqr964f-closure-info.drv:{out}
    + /nix/store/19yjlwr0fznbn28rawhnbfi3cr7df88z-closure-info.drv:{out}
    • The input derivation named `nixos-24.11pre-git` differs
      - /nix/store/dyla37z5g85hffxnmmagakw21617lz98-nixos-24.11pre-git.drv:{out}
      + /nix/store/by47mnglykkg8dyb9d9qk85brab6ydww-nixos-24.11pre-git.drv:{out}
      • The input source named `source` differs
      • The environments do not match:
          buildCommand=''
          mkdir -p $out
          cp -prd ←/nix/store/ycrlvmvi340bsqh1zhyanxdjzsxpmn1z-source←→/nix/store/khfxcvmrabhbadhsx5qpqwc50xh7q3l1-source→ $out/nixos
          chmod -R u+w $out/nixos
          if [ ! -e $out/nixos/nixpkgs ]; then
            ln -s . $out/nixos/nixpkgs
          fi
          rm -rf $out/nixos/.git
          echo -n pre-git > $out/nixos/.version-suffix
      ''
    • The input derivation named `nixos-system-unnamed-24.11pre-git` differs
      - /nix/store/534f5l9lbamj0x991qngqv3bwkgsdz8j-nixos-system-unnamed-24.11pre-git.drv:{out}
      + /nix/store/cry2jdw8zm567wpzzpziaaq9g8n3ad0g-nixos-system-unnamed-24.11pre-git.drv:{out}
      • The input derivation named `etc` differs
        - /nix/store/4bj5lvlmf0bxwq744zqsw7yif5s360kh-etc.drv:{out}
        + /nix/store/wh9scphdvyirmxmk58950bzg1h7y9ym2-etc.drv:{out}
        • The input derivation named `dbus-1` differs
          - /nix/store/35gj276gwq9vdhdvhf4slfwwqc9v1cvm-dbus-1.drv:{out}
          + /nix/store/k7p3i86f8vawl7mzi8vjdwpcp1wihhv8-dbus-1.drv:{out}
          • The input derivation named `system-path` differs
            - /nix/store/vz9j7ia6m9vhy32nw7w35rgbl2fp0dxa-system-path.drv:{out}
            + /nix/store/ww88956rfp791jbnp9rcik95zy54jnb1-system-path.drv:{out}
            • The input derivation named `nixos-version` differs
              - /nix/store/z830cg025l92i4yadiyrwvlpar8l7cyl-nixos-version.drv:{out}
              + /nix/store/hnnd3yc8nhghhvkf2xdvqd747ln5vkvv-nixos-version.drv:{out}
              • The environments do not match:
                  json=''
                  ←{"nixosVersion":"24.11pre-git","nixpkgsRevision":"1d7922b7787dc3f7c0bbcb2ac6968e31985bf4d6"}←→{"nixosVersion":"24.11pre-git","nixpkgsRevision":"94d735e0a85dfc8a41fff687c595a244cf6ef9ba"}→
              ''
                  revision=''
                  ←1d7922b7787dc3f7c0bbcb2ac6968e31985bf4d6←→94d735e0a85dfc8a41fff687c595a244cf6ef9ba→
              ''
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `system-path` differs
          • These two derivations have already been compared
        • The input derivation named `system-units` differs
          - /nix/store/iayl082l4f0ni3mw6lh1lg4r9n9klvjx-system-units.drv:{out}
          + /nix/store/pflxc29w9r85xd3p5vrydgfpaj3v58dm-system-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            - /nix/store/xyd25skmnva3nhv3sz3naijwl9kdn9rx-unit-dbus.service.drv:{out}
            + /nix/store/80ykp8m6fqrjiijz63p5v7vv821saqpp-unit-dbus.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-dbus` differs
              - /nix/store/xda4flgwvybdqjlnxkxkjzqfb2bgaihq-X-Restart-Triggers-dbus.drv:{out}
              + /nix/store/9kpbav9a1bzpl9c3dzvcnr7p166sx1kw-X-Restart-Triggers-dbus.drv:{out}
              • The input derivation named `dbus-1` differs
                • These two derivations have already been compared
              • Skipping environment comparison
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `user-units` differs
          - /nix/store/li20mb9mssxbljh7337fhlp0p8kc54bz-user-units.drv:{out}
          + /nix/store/avhghs2hp74byjng79pi3r4yrcp7psn5-user-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            - /nix/store/rir2f9ln796zcjifk1mfi9y0aijgvl4n-unit-dbus.service.drv:{out}
            + /nix/store/03lay6d0z8aa7xl9kxq5h9m1m1z0j044-unit-dbus.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-dbus` differs
              • These two derivations have already been compared
            • Skipping environment comparison
          • Skipping environment comparison
        • Skipping environment comparison
      • The input derivation named `system-path` differs
        • These two derivations have already been compared
      • Skipping environment comparison
    • Skipping environment comparison
  • The input derivation named `nixos-24.11pre-git` differs
    • These two derivations have already been compared
  • The input derivation named `nixos-system-unnamed-24.11pre-git` differs
    • These two derivations have already been compared
  • Skipping environment comparison
• The input derivation named `digital-ocean-image` differs
  - /nix/store/sxd12c4rvff8q4r35fv6fm239dhc23nv-digital-ocean-image.drv:{out}
  + /nix/store/zg00i8aarx8acds5498bvam020hrx96l-digital-ocean-image.drv:{out}
  • The input derivation named `closure-info` differs
    - /nix/store/qmpjv2a3384w374p5bw2r93mzr4422d0-closure-info.drv:{out}
    + /nix/store/l2d83r7ncjmdfnxyhz0adbi43gpd8nk8-closure-info.drv:{out}
    • The input derivation named `nixos-24.11pre-git` differs
      • These two derivations have already been compared
    • The input derivation named `nixos-system-unnamed-24.11pre-git` differs
      - /nix/store/5mb51aivwb6mxyn084v4ngsm269j72ji-nixos-system-unnamed-24.11pre-git.drv:{out}
      + /nix/store/shsmwcvlvn4x67fvj3nqk1nfn95c978d-nixos-system-unnamed-24.11pre-git.drv:{out}
      • The input derivation named `etc` differs
        - /nix/store/dnvg9h20b8i4payjpwq6m7lifrjgddpr-etc.drv:{out}
        + /nix/store/qlnpxkwq0xf0sgkbws0fg6ipsm1byss6-etc.drv:{out}
        • The input derivation named `dbus-1` differs
          - /nix/store/366yn0qpa2a8jxhrvbfcklwni9qv5y2m-dbus-1.drv:{out}
          + /nix/store/c7sx2qrbyrv1bxpwssznln0xhdq88wbv-dbus-1.drv:{out}
          • The input derivation named `system-path` differs
            - /nix/store/nf91kmmz760kyw8nhqmgj3qplp1q2cfa-system-path.drv:{out}
            + /nix/store/qh685hqjq0pwiaaj72awvzlnglgiyxd0-system-path.drv:{out}
            • The input derivation named `nixos-version` differs
              • These two derivations have already been compared
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `system-path` differs
          • These two derivations have already been compared
        • The input derivation named `system-units` differs
          - /nix/store/wl33m3d5v14bvqrz25kjc1qa8w40v675-system-units.drv:{out}
          + /nix/store/mcgyk5zsanjyq27332kiwq3x0ajczwdp-system-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            - /nix/store/vcszsj4w4lj3xyk8jdyq2hbrjb2qyrkv-unit-dbus.service.drv:{out}
            + /nix/store/17z1yrygm3gk7nv70vby5qmkr9srhpl9-unit-dbus.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-dbus` differs
              - /nix/store/9qili4d9hd7ykiq7zx4d99kd0lcgl1ny-X-Restart-Triggers-dbus.drv:{out}
              + /nix/store/a0zzdmy4p6x40pczl4sfy6nip26npykb-X-Restart-Triggers-dbus.drv:{out}
              • The input derivation named `dbus-1` differs
                • These two derivations have already been compared
              • Skipping environment comparison
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `user-units` differs
          - /nix/store/a1ami7gdgyic25n4y2iyl58i1xn1pr70-user-units.drv:{out}
          + /nix/store/c3qhmxks2by2sykhm67a2lh46cb8b8aa-user-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            - /nix/store/47b0x0ky3wakcya0dhqixm0ndl6x9ywi-unit-dbus.service.drv:{out}
            + /nix/store/9xsznvam69047f269gijizwvwq5i97i7-unit-dbus.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-dbus` differs
              • These two derivations have already been compared
            • Skipping environment comparison
          • Skipping environment comparison
        • Skipping environment comparison
      • The input derivation named `system-path` differs
        • These two derivations have already been compared
      • Skipping environment comparison
    • Skipping environment comparison
  • The input derivation named `nixos-24.11pre-git` differs
    • These two derivations have already been compared
  • The input derivation named `nixos-system-unnamed-24.11pre-git` differs
    • These two derivations have already been compared
  • Skipping environment comparison
• The input derivation named `google-compute-image` differs
  - /nix/store/wc86j2jpsz7362gp19zfilrm0rfr77fv-google-compute-image.drv:{out}
  + /nix/store/rff6a9i5mwk2r2xds4m7hh9lr0zwy0a7-google-compute-image.drv:{out}
  • The input derivation named `closure-info` differs
    - /nix/store/5082r8dc32ms8hwc3pllinvdyxdwid3i-closure-info.drv:{out}
    + /nix/store/6hrypkz0mpj0kw9cq4vdinrf0n6fgv8d-closure-info.drv:{out}
    • The input derivation named `nixos-24.11pre-git` differs
      • These two derivations have already been compared
    • The input derivation named `nixos-system-unnamed-24.11pre-git` differs
      - /nix/store/hy9fpzf7bgs88blg6ik61gviwmd92l2c-nixos-system-unnamed-24.11pre-git.drv:{out}
      + /nix/store/r0zi5n1g0jijfppdd190ql1kwh5pgnv4-nixos-system-unnamed-24.11pre-git.drv:{out}
      • The input derivation named `etc` differs
        - /nix/store/rww3s1s5xsibl4pkx894x3l22gjc22x5-etc.drv:{out}
        + /nix/store/vplpz09qarra2nfsacxl8gnrpij4m01l-etc.drv:{out}
        • The input derivation named `dbus-1` differs
          - /nix/store/nh10ccdc00qvgqc55is6xzi9zi5pzhzs-dbus-1.drv:{out}
          + /nix/store/pzv8bk03qfibly3wddndv8lckd6izjwl-dbus-1.drv:{out}
          • The input derivation named `system-path` differs
            - /nix/store/y8azvp5g5ibvykdflmnqxkgh31ldqgk2-system-path.drv:{out}
            + /nix/store/db5czykg8ikrb4lxm747zfciz83lzsj6-system-path.drv:{out}
            • The input derivation named `nixos-version` differs
              • These two derivations have already been compared
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `system-path` differs
          • These two derivations have already been compared
        • The input derivation named `system-units` differs
          - /nix/store/02ysw0ax8ls0zlfvfd044wqmm1f33wr9-system-units.drv:{out}
          + /nix/store/aimin50vh5s5g87hrw5jpm2i3n5vgh2q-system-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            - /nix/store/yx760c2vnjrz1ahrr9y66hlpjvb13hd9-unit-dbus.service.drv:{out}
            + /nix/store/zymhizqh99l48hyn73bc8m7cj64f4cmd-unit-dbus.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-dbus` differs
              - /nix/store/p5qdw4wrq6m5fnixrj9wcia8s915w8n2-X-Restart-Triggers-dbus.drv:{out}
              + /nix/store/mbia0vq6g2mm64y27dhxc0a3d8pz6qa8-X-Restart-Triggers-dbus.drv:{out}
              • The input derivation named `dbus-1` differs
                • These two derivations have already been compared
              • Skipping environment comparison
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `user-units` differs
          - /nix/store/9qiz5s1xiw4psi98b7cg7jk130dyqpkj-user-units.drv:{out}
          + /nix/store/wbhj5aizsrgcawlig0k629h9qw2l2aaj-user-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            - /nix/store/pjzk548pz3c3h7pnagbx1rnp3xjvljbr-unit-dbus.service.drv:{out}
            + /nix/store/61ffbmxijawn50jqwcs5b615ylvsrmfg-unit-dbus.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-dbus` differs
              • These two derivations have already been compared
            • Skipping environment comparison
          • Skipping environment comparison
        • Skipping environment comparison
      • The input derivation named `system-path` differs
        • These two derivations have already been compared
      • Skipping environment comparison
    • Skipping environment comparison
  • The input derivation named `nixos-24.11pre-git` differs
    • These two derivations have already been compared
  • The input derivation named `nixos-system-unnamed-24.11pre-git` differs
    • These two derivations have already been compared
  • Skipping environment comparison
• The input derivation named `linode-image` differs
  - /nix/store/lszxcyqq5rl0zsgic4d7c7ca427mp7az-linode-image.drv:{out}
  + /nix/store/0cjdkcj837n75hg7936j5d7wr2lkz7q6-linode-image.drv:{out}
  • The input derivation named `closure-info` differs
    - /nix/store/1xpb683k33rvq9f122cygf47l71lpk2h-closure-info.drv:{out}
    + /nix/store/8hyy6wgg4d43xnf670s32dzbcy2c65pw-closure-info.drv:{out}
    • The input derivation named `nixos-24.11pre-git` differs
      • These two derivations have already been compared
    • The input derivation named `nixos-system-nixos-24.11pre-git` differs
      - /nix/store/4pzx7d394s54pczz1cakw6myyhwhw6l9-nixos-system-nixos-24.11pre-git.drv:{out}
      + /nix/store/bph64yixk3422mvcbn90vziihmaf1mij-nixos-system-nixos-24.11pre-git.drv:{out}
      • The input derivation named `etc` differs
        - /nix/store/dcdiplp6g4k4drjg6qy52dp3wk3n5i19-etc.drv:{out}
        + /nix/store/rkmf6y6y142prv9x90vcnkih5i7hg7g7-etc.drv:{out}
        • The input derivation named `dbus-1` differs
          - /nix/store/z68h852kbq1qnpxdzy8biy8620a3xm8d-dbus-1.drv:{out}
          + /nix/store/c8yxzcjwxyssx3y1gy8v3d1qz5g956q7-dbus-1.drv:{out}
          • The input derivation named `system-path` differs
            - /nix/store/szqlxz66sk4y1902qfpwh4gp8nr4g5af-system-path.drv:{out}
            + /nix/store/27p3g15parpxzp0r779ympbrd26aal33-system-path.drv:{out}
            • The input derivation named `nixos-version` differs
              • These two derivations have already been compared
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `system-path` differs
          • These two derivations have already been compared
        • The input derivation named `system-units` differs
          - /nix/store/j3qf8xxpjybdlw6sinyrhjv7mn967cpi-system-units.drv:{out}
          + /nix/store/1myfqd0fs388kdc6ykkq8qvkz42j6a1f-system-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            - /nix/store/mwfls2gl363jv4xfkqkdckyia64v3p34-unit-dbus.service.drv:{out}
            + /nix/store/xfd5k5b1lpj56505npj0p8yms3mxxaf9-unit-dbus.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-dbus` differs
              - /nix/store/2n7cz6im81lj05jpz81qj0zyrglwdjsx-X-Restart-Triggers-dbus.drv:{out}
              + /nix/store/95ak62inpa7ia7vp10ya6nc81wmdvn04-X-Restart-Triggers-dbus.drv:{out}
              • The input derivation named `dbus-1` differs
                • These two derivations have already been compared
              • Skipping environment comparison
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `user-units` differs
          - /nix/store/kfydm1blgdd5s00kl7vq52ldswfs5bz4-user-units.drv:{out}
          + /nix/store/pzdw01dyyvysjj7v8vlcnxdnpg7hwaz1-user-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            - /nix/store/a2vnlbfm3kildiwmv7d9ci9fz707s8sp-unit-dbus.service.drv:{out}
            + /nix/store/85j533vialsiccc9yfr4yp0n86afnamp-unit-dbus.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-dbus` differs
              • These two derivations have already been compared
            • Skipping environment comparison
          • Skipping environment comparison
        • Skipping environment comparison
      • The input derivation named `system-path` differs
        • These two derivations have already been compared
      • Skipping environment comparison
    • Skipping environment comparison
  • The input derivation named `nixos-24.11pre-git` differs
    • These two derivations have already been compared
  • The input derivation named `nixos-system-nixos-24.11pre-git` differs
    • These two derivations have already been compared
  • Skipping environment comparison
• The input derivation named `nixos-24.11pre-git-x86_64-linux.iso` differs
  - /nix/store/z8a2v0yaq564wvh40wci6ab5pmhd98ym-nixos-24.11pre-git-x86_64-linux.iso.drv:{out}
  + /nix/store/mgbjafk2wpj3ipr5mq3ckzzlqlx76pl9-nixos-24.11pre-git-x86_64-linux.iso.drv:{out}
  • The input derivation named `closure-info` differs
    - /nix/store/mjvvmk177rcjbmqqqaqacs0adqdsj3ld-closure-info.drv:{out}
    + /nix/store/lfwhc4a42nqi7ynxx51cz2a64xqg9k2d-closure-info.drv:{out}
    • The input derivation named `nixos-system-nixos-24.11pre-git` differs
      - /nix/store/5l48lxyhljlxr81i7f4qyb3lfinb5byn-nixos-system-nixos-24.11pre-git.drv:{out}
      + /nix/store/h6vsrvmhxxrjw9bcgnsaw7vhg51x99jd-nixos-system-nixos-24.11pre-git.drv:{out}
      • The input derivation named `etc` differs
        - /nix/store/b02l79gj00qaw9qkwq69gjizbsdkgzx2-etc.drv:{out}
        + /nix/store/lbvrhc22a3mdzc1gzj50lh2qwamlgbfb-etc.drv:{out}
        • The input derivation named `dbus-1` differs
          - /nix/store/0gll4y5a88w7m4dnmkwn8wwcmd60k0jx-dbus-1.drv:{out}
          + /nix/store/b7d5nwz1mq4732bn3zqhcpl7zkh1cbpa-dbus-1.drv:{out}
          • The input derivation named `system-path` differs
            - /nix/store/kr6wnkxk5zk6wv8kzi544axqvx9lvjdl-system-path.drv:{out}
            + /nix/store/6w5jaqszfywq3iq2di3sx34n3r0rywq4-system-path.drv:{out}
            • The input derivation named `nixos-version` differs
              • These two derivations have already been compared
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `etc-nix-registry.json` differs
          - /nix/store/j1ysnc2mwd471l7j2bzl0w5mnv8097xm-etc-nix-registry.json.drv:{out}
          + /nix/store/l0yi99dh2gwi53a9lfslmih3z5dmbxi3-etc-nix-registry.json.drv:{out}
          • The input derivation named `nixos-24.11pre-git` differs
            - /nix/store/a060wfvmm95dj3f27j8rd4wzna0bqnl4-nixos-24.11pre-git.drv:{out}
            + /nix/store/hf66al0p2wy7yxhqvagrk75cyn92j8q9-nixos-24.11pre-git.drv:{out}
            • The input source named `source` differs
            • The environments do not match:
                buildCommand=''
                mkdir -p $out
                cp -prd ←/nix/store/ycrlvmvi340bsqh1zhyanxdjzsxpmn1z-source←→/nix/store/khfxcvmrabhbadhsx5qpqwc50xh7q3l1-source→ $out/nixos
                chmod -R u+w $out/nixos
                if [ ! -e $out/nixos/nixpkgs ]; then
                  ln -s . $out/nixos/nixpkgs
                fi
                echo -n ←1d7922b7787dc3f7c0bbcb2ac6968e31985bf4d6←→94d735e0a85dfc8a41fff687c595a244cf6ef9ba→ > $out/nixos/.git-revision
                
                echo -n pre-git > $out/nixos/.version-suffix
                echo pre-git | sed -e s/pre// > $out/nixos/svn-revision
            ''
          • Skipping environment comparison
        • The input derivation named `system-path` differs
          • These two derivations have already been compared
        • The input derivation named `system-units` differs
          - /nix/store/7m6f8pbc0il3r54vc3liks2qgx0jlqh1-system-units.drv:{out}
          + /nix/store/h5vvfqa7n69pzbyq89a1kn8fraqbxma6-system-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            - /nix/store/8cm3yh5wlgygdkyva3g3bga35sm9jjlh-unit-dbus.service.drv:{out}
            + /nix/store/blm6ryzrdhjkri8qgvyx3wjjbqzyv17f-unit-dbus.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-dbus` differs
              - /nix/store/56xlljn0l9bk21jbskv8hn4d31n1h607-X-Restart-Triggers-dbus.drv:{out}
              + /nix/store/zmyn4l2j7kn2vg62ymfv307xpn61hg82-X-Restart-Triggers-dbus.drv:{out}
              • The input derivation named `dbus-1` differs
                • These two derivations have already been compared
              • Skipping environment comparison
            • Skipping environment comparison
          • The input derivation named `unit-polkit.service` differs
            - /nix/store/x4wpkgf7mjx16q694vlyrxpm7jy6p4nz-unit-polkit.service.drv:{out}
            + /nix/store/rxm7hjnlx5yp6ailfc8vajk90533vpjp-unit-polkit.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-polkit` differs
              - /nix/store/j0s6cvw6vkj82qi39aw0ggbqxn75bzwb-X-Restart-Triggers-polkit.drv:{out}
              + /nix/store/w1hwga1nyvig94wv40jnl1nsi36cx770-X-Restart-Triggers-polkit.drv:{out}
              • The input derivation named `system-path` differs
                • These two derivations have already been compared
              • Skipping environment comparison
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `user-units` differs
          - /nix/store/1k2hjwg1sq7xmg8sijhm7xd018l8qpay-user-units.drv:{out}
          + /nix/store/lxq0237bs2z6pma5yidwaiaravv0n8k3-user-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            - /nix/store/5p9z8xv0wh5r8bzzjb6xszybv77k7xnl-unit-dbus.service.drv:{out}
            + /nix/store/jhxz2fl394qs32vhbcr6gj1bfazgyr4p-unit-dbus.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-dbus` differs
              • These two derivations have already been compared
            • Skipping environment comparison
          • Skipping environment comparison
        • Skipping environment comparison
      • The input derivation named `stage-2-init.sh` differs
        - /nix/store/c7np3vmhvxgrqlhwijx4b67c26h25bad-stage-2-init.sh.drv:{out}
        + /nix/store/9c11slhvsphqqpv2vp5lfwc31vcy067b-stage-2-init.sh.drv:{out}
        • The input derivation named `local-cmds` differs
          - /nix/store/8rviryqg5mhdv7bp8rdg4nkfk8xdl5mz-local-cmds.drv:{out}
          + /nix/store/x1sia1hi6ipc5q8s5qchxgj1l75yy20q-local-cmds.drv:{out}
          • The input derivation named `nixos-24.11pre-git` differs
            • These two derivations have already been compared
          • Skipping environment comparison
        • Skipping environment comparison
      • The input derivation named `system-path` differs
        • These two derivations have already been compared
      • Skipping environment comparison
    • Skipping environment comparison
  • The input derivation named `efi-directory` differs
    - /nix/store/zvvdl8rz3annqvyy9haaqlqwcljp0fph-efi-directory.drv:{out}
    + /nix/store/7n1f505nq8446n1sw1v144c8118671ji-efi-directory.drv:{out}
    • The input derivation named `nixos-system-nixos-24.11pre-git` differs
      • These two derivations have already been compared
    • Skipping environment comparison
  • The input derivation named `efi-image_eltorito` differs
    - /nix/store/yba5d4bny5fc734ivchisgv34n6rpyfi-efi-image_eltorito.drv:{out}
    + /nix/store/c8asg4gq1r84b3ai2mgrsrn3lnykb2rr-efi-image_eltorito.drv:{out}
    • The input derivation named `efi-directory` differs
      • These two derivations have already been compared
    • Skipping environment comparison
  • The input derivation named `isolinux.cfg` differs
    - /nix/store/jbjyykqgacp40v8g96mx9f5kkmy6sl7p-isolinux.cfg.drv:{out}
    + /nix/store/fhjyhd59cbhh0gxgxmxqm5k6v3xkg5l3-isolinux.cfg.drv:{out}
    • The input derivation named `isolinux.cfg-in` differs
      - /nix/store/kgq0mmq638147n2pfxs1vg068g8ap55f-isolinux.cfg-in.drv:{out}
      + /nix/store/lz10v10m8cvrbnqkpsy5p5dgzwgr7vl7-isolinux.cfg-in.drv:{out}
      • The input derivation named `nixos-system-nixos-24.11pre-git` differs
        • These two derivations have already been compared
      • Skipping environment comparison
    • Skipping environment comparison
  • Skipping environment comparison
• The input derivation named `nixos-amazon-image-24.11pre-git-x86_64-linux` differs
  - /nix/store/l21n08f6i8y531r8b7n140sj17lvzjw8-nixos-amazon-image-24.11pre-git-x86_64-linux.drv:{out}
  + /nix/store/0rpzfhwpwr971ab8hlsjhsbk49rh7kwf-nixos-amazon-image-24.11pre-git-x86_64-linux.drv:{out}
  • The input derivation named `closure-info` differs
    - /nix/store/2y10pjjqkhs4w12fa9zm5y3abpz19pc0-closure-info.drv:{out}
    + /nix/store/wswp57yx2xgb7rsh8xq4wv39q110pl1a-closure-info.drv:{out}
    • The input derivation named `nixos-24.11pre-git` differs
      • These two derivations have already been compared
    • The input derivation named `nixos-system-unnamed-24.11pre-git` differs
      - /nix/store/a30krm4qj8iagqjrp6asqnva2xcbzns6-nixos-system-unnamed-24.11pre-git.drv:{out}
      + /nix/store/wv9g44ihfgrglqs36h28cwys9zaqr35v-nixos-system-unnamed-24.11pre-git.drv:{out}
      • The input derivation named `etc` differs
        - /nix/store/8djf82q7fsyd5gb1dckdcds6jw71m4f9-etc.drv:{out}
        + /nix/store/jhmh4jga99n32vk5fgydg5simhrca4ky-etc.drv:{out}
        • The input derivation named `dbus-1` differs
          - /nix/store/hlknr8sk12bk5g66pc57jr0i1gx6qzai-dbus-1.drv:{out}
          + /nix/store/knhapjrbznwzgixg3cagydq6cfwxl3w2-dbus-1.drv:{out}
          • The input derivation named `system-path` differs
            - /nix/store/bssl9zw16k62w3yjj5scm5c2ry5xz916-system-path.drv:{out}
            + /nix/store/nj2fca6zfvdf97k96jwpjwsl71kiwgiw-system-path.drv:{out}
            • The input derivation named `nixos-version` differs
              • These two derivations have already been compared
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `system-path` differs
          • These two derivations have already been compared
        • The input derivation named `system-units` differs
          - /nix/store/w5f27jfkz2g6bl2nwb27x7bjl421rbcg-system-units.drv:{out}
          + /nix/store/fhwapnhmk9bz29ihxs8k1p3qybzh4c0h-system-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            - /nix/store/7kly9d56ab7974g4cjg5dlkg32yxy3pz-unit-dbus.service.drv:{out}
            + /nix/store/mc58v8mlvr8h2c22yd7na68wdz8zz6is-unit-dbus.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-dbus` differs
              - /nix/store/bybpxnma1gd0fhdpa18g0v470dyxynl9-X-Restart-Triggers-dbus.drv:{out}
              + /nix/store/xcld2nkqp2w1ksf6axawyl4wr85k0122-X-Restart-Triggers-dbus.drv:{out}
              • The input derivation named `dbus-1` differs
                • These two derivations have already been compared
              • Skipping environment comparison
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `user-units` differs
          - /nix/store/j7gf817wv9dpb3s137ss1pnmxh2ihs5k-user-units.drv:{out}
          + /nix/store/z2rbji4fyj35dilv6ra1hydm3lrlfq79-user-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            - /nix/store/p8p3mgjhc97rzs9cz2zh1bdnh8p83fxm-unit-dbus.service.drv:{out}
            + /nix/store/ag9hph1f4vrmn6a1gkljb0v794n1hdww-unit-dbus.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-dbus` differs
              • These two derivations have already been compared
            • Skipping environment comparison
          • Skipping environment comparison
        • Skipping environment comparison
      • The input derivation named `system-path` differs
        • These two derivations have already been compared
      • Skipping environment comparison
    • Skipping environment comparison
  • The input derivation named `nixos-24.11pre-git` differs
    • These two derivations have already been compared
  • The input derivation named `nixos-system-unnamed-24.11pre-git` differs
    • These two derivations have already been compared
  • Skipping environment comparison
• The input derivation named `nixos-disk-image` differs
  - /nix/store/0fli8lp3havjmqn990drbbsqxrbyyiam-nixos-disk-image.drv:{out}
  + /nix/store/s3hixr9qhkb48h096gplxzd6drf4splw-nixos-disk-image.drv:{out}
  • The input derivation named `closure-info` differs
    - /nix/store/xnrp0gsrsshvvyabd7aqr7cmsj97pfil-closure-info.drv:{out}
    + /nix/store/ih6q2z3a2d5hj4zysds8y6mb6nqf7959-closure-info.drv:{out}
    • The input derivation named `nixos-24.11pre-git` differs
      • These two derivations have already been compared
    • The input derivation named `nixos-system-nixos-24.11pre-git` differs
      - /nix/store/5n0c409d7fyd5jw2l6dx37cjbbl9d5j3-nixos-system-nixos-24.11pre-git.drv:{out}
      + /nix/store/byhfzvryjvgbx9qscd8kv2cr589bh4jp-nixos-system-nixos-24.11pre-git.drv:{out}
      • The input derivation named `etc` differs
        - /nix/store/5pgrnwl6dvfynckjy9r1nq7mr7z2jx0m-etc.drv:{out}
        + /nix/store/qy5m3wn284hh0lf5ab996pamsglwb0wf-etc.drv:{out}
        • The input derivation named `dbus-1` differs
          • These two derivations have already been compared
        • The input derivation named `system-path` differs
          • These two derivations have already been compared
        • The input derivation named `system-units` differs
          - /nix/store/0fnafxm2lja62j2qmadlcbnbyxp3zkgm-system-units.drv:{out}
          + /nix/store/7qfjk4028h90k4kk646inc421ja7yjyx-system-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            • These two derivations have already been compared
          • Skipping environment comparison
        • The input derivation named `user-units` differs
          - /nix/store/hpxsf139gdcarcdlgy53309an4f30nih-user-units.drv:{out}
          + /nix/store/km6m6rxildgi0i71ksza1k8nbf20jd0g-user-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            • These two derivations have already been compared
          • Skipping environment comparison
        • Skipping environment comparison
      • The input derivation named `system-path` differs
        • These two derivations have already been compared
      • Skipping environment comparison
    • Skipping environment comparison
  • The input derivation named `nixos-24.11pre-git` differs
    • These two derivations have already been compared
  • The input derivation named `nixos-system-nixos-24.11pre-git` differs
    • These two derivations have already been compared
  • Skipping environment comparison
• The input derivation named `nixos-hyperv-24.11pre-git-x86_64-linux` differs
  - /nix/store/c17iri2fx1d1fl679sfr9c3jiidfqp00-nixos-hyperv-24.11pre-git-x86_64-linux.drv:{out}
  + /nix/store/i0hx5nnpiqvs1mbzn0i06kbhs0jwfw58-nixos-hyperv-24.11pre-git-x86_64-linux.drv:{out}
  • The input derivation named `closure-info` differs
    - /nix/store/kvznx3xhah8xnfjal36aynfaadn73jqy-closure-info.drv:{out}
    + /nix/store/wdppanjwmv2nzfyp8k5igqxwna2d5r1j-closure-info.drv:{out}
    • The input derivation named `nixos-24.11pre-git` differs
      • These two derivations have already been compared
    • The input derivation named `nixos-system-nixos-24.11pre-git` differs
      - /nix/store/c8w61y9gv4j743yc6a2l90gz0xh87bgh-nixos-system-nixos-24.11pre-git.drv:{out}
      + /nix/store/vkk8hwvy7ynkw0cd78g81vxlalj944xk-nixos-system-nixos-24.11pre-git.drv:{out}
      • The input derivation named `etc` differs
        - /nix/store/qd4vg4cjv6zm864fr62zjzpfx03rq4fg-etc.drv:{out}
        + /nix/store/k8lfqx79zkw97ag7yl17g6p8f5wa14ak-etc.drv:{out}
        • The input derivation named `dbus-1` differs
          - /nix/store/bc31979gw823vdgf6l9yb7xgycxgakm2-dbus-1.drv:{out}
          + /nix/store/33n7b8fqfipkqx9n0924y43h00gygifl-dbus-1.drv:{out}
          • The input derivation named `system-path` differs
            - /nix/store/ngz9h3a5qj43v6m94k6arihd6y0y3gg2-system-path.drv:{out}
            + /nix/store/z45f33djkxir82cwp3bni98zdq29cb8j-system-path.drv:{out}
            • The input derivation named `nixos-version` differs
              • These two derivations have already been compared
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `system-path` differs
          • These two derivations have already been compared
        • The input derivation named `system-units` differs
          - /nix/store/y9jx2419vz1b4rzl273ilbnnqsy0njrr-system-units.drv:{out}
          + /nix/store/cbjf3bpib0xb4azhm5w0di7i5qyfcbss-system-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            - /nix/store/f04q5z148jpkb0pmcbny9xi3qwizg8bf-unit-dbus.service.drv:{out}
            + /nix/store/jw3swba8wv3drmlpkfa6h1yz8l0vzyjk-unit-dbus.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-dbus` differs
              - /nix/store/5pqbr3zn9jr493wvdjvwya2ab2s6sqf1-X-Restart-Triggers-dbus.drv:{out}
              + /nix/store/jjmazh0yyb44fkbm3igpi1x3l5x40i5m-X-Restart-Triggers-dbus.drv:{out}
              • The input derivation named `dbus-1` differs
                • These two derivations have already been compared
              • Skipping environment comparison
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `user-units` differs
          - /nix/store/bgd3s8gibclnwvg07q9dnpmpjcdv6924-user-units.drv:{out}
          + /nix/store/hqwprhq98w2nifsrqcpww2by02axasky-user-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            - /nix/store/7wyid94fzmci1a1b3rn2al1hnibw0370-unit-dbus.service.drv:{out}
            + /nix/store/8cj66hk0qcdzwvz0xwry1pw3blafi9if-unit-dbus.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-dbus` differs
              • These two derivations have already been compared
            • Skipping environment comparison
          • Skipping environment comparison
        • Skipping environment comparison
      • The input derivation named `system-path` differs
        • These two derivations have already been compared
      • Skipping environment comparison
    • Skipping environment comparison
  • The input derivation named `nixos-24.11pre-git` differs
    • These two derivations have already been compared
  • The input derivation named `nixos-system-nixos-24.11pre-git` differs
    • These two derivations have already been compared
  • Skipping environment comparison
• The input derivation named `nixos-openstack-image-24.11pre-git-x86_64-linux` differs
  - /nix/store/90s5dii5zbxz4ris9z8xkzmnb8mbkc1c-nixos-openstack-image-24.11pre-git-x86_64-linux.drv:{out}
  + /nix/store/k43l458jmb3n8wi42w2rhq84v93ya1rs-nixos-openstack-image-24.11pre-git-x86_64-linux.drv:{out}
  • The input derivation named `closure-info` differs
    - /nix/store/w7niwq1xd26f6wfkbi3a7zz4gfpygklk-closure-info.drv:{out}
    + /nix/store/fs33xbha34siq9gxh1p5zwpzn1wisbkg-closure-info.drv:{out}
    • The input derivation named `nixos-24.11pre-git` differs
      • These two derivations have already been compared
    • The input derivation named `nixos-system-unnamed-24.11pre-git` differs
      - /nix/store/6wwdc56m55b8j54xdh6ccbackfpa5yr3-nixos-system-unnamed-24.11pre-git.drv:{out}
      + /nix/store/qkx37cwdlc2qclygbd5ncqhnl6n2bfkv-nixos-system-unnamed-24.11pre-git.drv:{out}
      • The input derivation named `etc` differs
        - /nix/store/89dmcp738ccgi458qwhac2y6r6lbykm9-etc.drv:{out}
        + /nix/store/1ka5cacm07z22wsvcg4qqih2mmms0s21-etc.drv:{out}
        • The input derivation named `dbus-1` differs
          - /nix/store/qm6rz61xny1hcd8lp6dcbjad90539k5z-dbus-1.drv:{out}
          + /nix/store/4g2liyrxzlhsaygawmgl0visamb9wa8a-dbus-1.drv:{out}
          • The input derivation named `system-path` differs
            - /nix/store/vk6si33jd86whp5z93zar4k460c5slr3-system-path.drv:{out}
            + /nix/store/whr0hn6cwm93jddw446k9qsas4szskrs-system-path.drv:{out}
            • The input derivation named `nixos-version` differs
              • These two derivations have already been compared
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `etc-nix-registry.json` differs
          • These two derivations have already been compared
        • The input derivation named `system-path` differs
          • These two derivations have already been compared
        • The input derivation named `system-units` differs
          - /nix/store/k7b3wxmzwxgi7axqvggjn1hmnw827a9b-system-units.drv:{out}
          + /nix/store/f5fj6iq0f17is7z1vxg02q9l3dk8idp0-system-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            - /nix/store/ri2gg45x1qv4g02vps8pziphvs9bq53a-unit-dbus.service.drv:{out}
            + /nix/store/gjxps0qr1csrldkgcznivriwfg9y1z53-unit-dbus.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-dbus` differs
              - /nix/store/ccj2cxvjd719w7p3hk5bz0fsrjvm8dis-X-Restart-Triggers-dbus.drv:{out}
              + /nix/store/nd0102nqdyvahc3vlmawk9hs6xmaq51r-X-Restart-Triggers-dbus.drv:{out}
              • The input derivation named `dbus-1` differs
                • These two derivations have already been compared
              • Skipping environment comparison
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `user-units` differs
          - /nix/store/n2gyvkrqasb7wv3xlc8lgn1jrwqf469f-user-units.drv:{out}
          + /nix/store/0c5rigwzv2vzy04k0qlgjpwp55lhm5j3-user-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            - /nix/store/ca1k0wiixr9fk81p6nqf3ljp1hii476q-unit-dbus.service.drv:{out}
            + /nix/store/h62lkfkm6s10qnpsf53r924akp6rr7ng-unit-dbus.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-dbus` differs
              • These two derivations have already been compared
            • Skipping environment comparison
          • Skipping environment comparison
        • Skipping environment comparison
      • The input derivation named `stage-2-init.sh` differs
        - /nix/store/qqac5ayiiyvksfmnpdadzmcnplkbmiw8-stage-2-init.sh.drv:{out}
        + /nix/store/a8ifwdjs2giw5aj6hpdyckq5kkn8z0n0-stage-2-init.sh.drv:{out}
        • The input derivation named `local-cmds` differs
          - /nix/store/p258m8ybqlp76qrxs44shq5ypwc5mwmc-local-cmds.drv:{out}
          + /nix/store/8gvbwz4py0pd2fdcc9xfgyqmhw2ydr2c-local-cmds.drv:{out}
          • The input derivation named `nixos-24.11pre-git` differs
            • These two derivations have already been compared
          • Skipping environment comparison
        • Skipping environment comparison
      • The input derivation named `system-path` differs
        • These two derivations have already been compared
      • Skipping environment comparison
    • Skipping environment comparison
  • The input derivation named `nixos-24.11pre-git` differs
    • These two derivations have already been compared
  • The input derivation named `nixos-system-unnamed-24.11pre-git` differs
    • These two derivations have already been compared
  • Skipping environment comparison
• The input derivation named `nixos-ova-24.11pre-git-x86_64-linux` differs
  - /nix/store/phgxnmgcqmdrb5c6k1dcnfkbrmac7w4y-nixos-ova-24.11pre-git-x86_64-linux.drv:{out}
  + /nix/store/nkzy2zlnaallnl7f9rfba9k29as6rha3-nixos-ova-24.11pre-git-x86_64-linux.drv:{out}
  • The input derivation named `closure-info` differs
    - /nix/store/f74zwm1xw2zri1ljcsnwamkm8pv631gy-closure-info.drv:{out}
    + /nix/store/alkpl2i96yc8zavrwrwwqfhr7p6gx8ps-closure-info.drv:{out}
    • The input derivation named `nixos-24.11pre-git` differs
      • These two derivations have already been compared
    • The input derivation named `nixos-system-nixos-24.11pre-git` differs
      - /nix/store/g2dc9s6xihmf39fn5rwshzq48z1a64nb-nixos-system-nixos-24.11pre-git.drv:{out}
      + /nix/store/5nqlkwpblx70m40raddblf5cq1926ypa-nixos-system-nixos-24.11pre-git.drv:{out}
      • The input derivation named `etc` differs
        - /nix/store/lk8azssg708bpjywwl0pv8b93y9wn4zl-etc.drv:{out}
        + /nix/store/4jvbpqfjmxgqv560c2336dlqvcb8kczn-etc.drv:{out}
        • The input derivation named `dbus-1` differs
          - /nix/store/51ifkqdrbpxiv1cr9ip9g753wps6r3zy-dbus-1.drv:{out}
          + /nix/store/zqscygarpvaak4mdw6dfqy6vhwza4if9-dbus-1.drv:{out}
          • The input derivation named `system-path` differs
            - /nix/store/jf4n7l8mignxn26i3kgwx3alq47gh29k-system-path.drv:{out}
            + /nix/store/5vklvxddl4jdk8j7n89h938caanaifv4-system-path.drv:{out}
            • The input derivation named `nixos-version` differs
              • These two derivations have already been compared
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `system-path` differs
          • These two derivations have already been compared
        • The input derivation named `system-units` differs
          - /nix/store/74q7hbha6k04d18akwz0nryn6bilfssn-system-units.drv:{out}
          + /nix/store/1h4q3cpis0gc57d6cvxxk3gdrif57vyk-system-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            - /nix/store/imfyry0cmizwy5l4wqssrfsj5j4aw3va-unit-dbus.service.drv:{out}
            + /nix/store/dk0v3i5bn7lwlbw9gr1dajb8y31x5q9q-unit-dbus.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-dbus` differs
              - /nix/store/lyb9sv041w09daj0y0pi0v7ijgizwyp5-X-Restart-Triggers-dbus.drv:{out}
              + /nix/store/c2yhh3h0kc0l2f0nx8apca2rm36f4hzj-X-Restart-Triggers-dbus.drv:{out}
              • The input derivation named `dbus-1` differs
                • These two derivations have already been compared
              • Skipping environment comparison
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `user-units` differs
          - /nix/store/37lfmaz4vfshyf7vm9sfxz8wnjcv4wnv-user-units.drv:{out}
          + /nix/store/v3bhvbjy9jni76y5vz8pwjxd7pca9kl0-user-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            - /nix/store/kkgf2hsw1h0y0737ni69idyzg4djjg6p-unit-dbus.service.drv:{out}
            + /nix/store/9md8lk5zjjywk49688ivnaqzashpg6qb-unit-dbus.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-dbus` differs
              • These two derivations have already been compared
            • Skipping environment comparison
          • Skipping environment comparison
        • Skipping environment comparison
      • The input derivation named `system-path` differs
        • These two derivations have already been compared
      • Skipping environment comparison
    • Skipping environment comparison
  • The input derivation named `nixos-24.11pre-git` differs
    • These two derivations have already been compared
  • The input derivation named `nixos-system-nixos-24.11pre-git` differs
    • These two derivations have already been compared
  • Skipping environment comparison
• The input derivation named `nixos-sd-image-24.11pre-git-x86_64-linux.img` differs
  - /nix/store/m0j58bhcyynjrdbrx1lx9if2r11i31c2-nixos-sd-image-24.11pre-git-x86_64-linux.img.drv:{out}
  + /nix/store/rwa8mg0w6l5ybvnzvj05zfdgnixps0jk-nixos-sd-image-24.11pre-git-x86_64-linux.img.drv:{out}
  • The input derivation named `ext4-fs.img.zst` differs
    - /nix/store/a8380sng2vl3vsbpvis6y5akj9ndsmqv-ext4-fs.img.zst.drv:{out}
    + /nix/store/kn13mclqkfb0ni5l2zii7qkwpmsdvjpa-ext4-fs.img.zst.drv:{out}
    • The input derivation named `closure-info` differs
      - /nix/store/yjcz061piyjnw678zfz0iihf24a22r1w-closure-info.drv:{out}
      + /nix/store/gnqaxbk2qwiflzj2ca75wrckg8xlgn1p-closure-info.drv:{out}
      • The input derivation named `nixos-system-nixos-24.11pre-git` differs
        - /nix/store/b97qsixx106qhp4nhvfm31razdvpk5nn-nixos-system-nixos-24.11pre-git.drv:{out}
        + /nix/store/lnrdy4596p856w4lp4a8niwndphk4znz-nixos-system-nixos-24.11pre-git.drv:{out}
        • The input derivation named `etc` differs
          - /nix/store/qmxi529hsnv9k0g5bvmdp0k43qvllygc-etc.drv:{out}
          + /nix/store/0z64lcb5ll4884d0g540rj84yjl9y7mc-etc.drv:{out}
          • The input derivation named `dbus-1` differs
            - /nix/store/p9cz1mdws4c0mdnvicp3yypj2xq8is9s-dbus-1.drv:{out}
            + /nix/store/y5qkd1fq4x3i15c9b33fadhhz1k2cx2c-dbus-1.drv:{out}
            • The input derivation named `system-path` differs
              - /nix/store/ss89r0617y23rg8rdw53c4hyaa2ksqlw-system-path.drv:{out}
              + /nix/store/0lzxsw1c6lwd7n3xhvvpi0zdf30xg4c5-system-path.drv:{out}
              • The input derivation named `nixos-version` differs
                • These two derivations have already been compared
              • Skipping environment comparison
            • Skipping environment comparison
          • The input derivation named `system-path` differs
            • These two derivations have already been compared
          • The input derivation named `system-units` differs
            - /nix/store/c8hm53bcii4kw1dyz3m1ak50slksmhyx-system-units.drv:{out}
            + /nix/store/cmm8zhhkanb7fwi7x49k75fdqxvpq899-system-units.drv:{out}
            • The input derivation named `unit-dbus.service` differs
              - /nix/store/yw0csb5p1zrcy3vwa06n4f61ksi6daxb-unit-dbus.service.drv:{out}
              + /nix/store/qrlicnzh6f444zwr4fk2x7k1siayf9fl-unit-dbus.service.drv:{out}
              • The input derivation named `X-Restart-Triggers-dbus` differs
                - /nix/store/yj7kn2kiwj8mcy7y853q48fybd5239vh-X-Restart-Triggers-dbus.drv:{out}
                + /nix/store/bwrbx61hv86ha5b1dqh64fqhshhgm2sz-X-Restart-Triggers-dbus.drv:{out}
                • The input derivation named `dbus-1` differs
                  • These two derivations have already been compared
                • Skipping environment comparison
              • Skipping environment comparison
            • Skipping environment comparison
          • The input derivation named `user-units` differs
            - /nix/store/3h841cc8a212m18pr9mgnll3k5f14yl9-user-units.drv:{out}
            + /nix/store/1m0g4paqkcnxff1032d6sbnlhcisdfa7-user-units.drv:{out}
            • The input derivation named `unit-dbus.service` differs
              - /nix/store/wjr9rnp9ldnnhzam1gzm7wf9fja1cijv-unit-dbus.service.drv:{out}
              + /nix/store/i6a2asfrpa79wjnqqid4p149jpd6vibn-unit-dbus.service.drv:{out}
              • The input derivation named `X-Restart-Triggers-dbus` differs
                • These two derivations have already been compared
              • Skipping environment comparison
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `system-path` differs
          • These two derivations have already been compared
        • Skipping environment comparison
      • Skipping environment comparison
    • The input derivation named `nixos-system-nixos-24.11pre-git` differs
      • These two derivations have already been compared
    • Skipping environment comparison
  • Skipping environment comparison
• The input derivation named `nixos-vmware-24.11pre-git-x86_64-linux` differs
  - /nix/store/s68c1b7ippldmlk9dv8sif0yha33013c-nixos-vmware-24.11pre-git-x86_64-linux.drv:{out}
  + /nix/store/0m8w1dcx0sq1m4q73cirjfavn1rsaddd-nixos-vmware-24.11pre-git-x86_64-linux.drv:{out}
  • The input derivation named `closure-info` differs
    - /nix/store/1w53iddfiw0fwhyzb3yla636630dfibj-closure-info.drv:{out}
    + /nix/store/s72m4w0km2v4cm7rn4aj4f0jkf5gfwa8-closure-info.drv:{out}
    • The input derivation named `nixos-24.11pre-git` differs
      • These two derivations have already been compared
    • The input derivation named `nixos-system-nixos-24.11pre-git` differs
      - /nix/store/6jyg0h129zlzl7iwkn2cv3qij4mi9fhz-nixos-system-nixos-24.11pre-git.drv:{out}
      + /nix/store/pmkq38sipdcz1nr81pc5f6klgjya62yd-nixos-system-nixos-24.11pre-git.drv:{out}
      • The input derivation named `etc` differs
        - /nix/store/k1gkaxpgjf3rcbw5p64rdclhb38lf585-etc.drv:{out}
        + /nix/store/gjpbf3yqzxlc30srfylcwspqp5j7cg2a-etc.drv:{out}
        • The input derivation named `dbus-1` differs
          - /nix/store/qr2dgm31z039k9jfginnj9fnjfmgijiq-dbus-1.drv:{out}
          + /nix/store/58mm33xhk87bc7gil673r6n72qwgxf9q-dbus-1.drv:{out}
          • The input derivation named `system-path` differs
            - /nix/store/9y66107mnjjsb2lqi0ydfaxdjn7q1xcw-system-path.drv:{out}
            + /nix/store/rswpwc5n8l4b84nq5wp7c89ipj9pa158-system-path.drv:{out}
            • The input derivation named `nixos-version` differs
              • These two derivations have already been compared
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `system-path` differs
          • These two derivations have already been compared
        • The input derivation named `system-units` differs
          - /nix/store/vmzzadww4pgj6r7rjq8s147gsdxslkfw-system-units.drv:{out}
          + /nix/store/vj22zdn7f2hcg8f1pxm63r2nqj1w5pkw-system-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            - /nix/store/8ksfx2k30cxrswm5i0x9w5w31y4mfwqn-unit-dbus.service.drv:{out}
            + /nix/store/3kwcii0sgpzg2g1fl9sd3lkf31mkaz2w-unit-dbus.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-dbus` differs
              - /nix/store/q9wv9zwjn38ps7qjdwpzqyzdqhlf7k2i-X-Restart-Triggers-dbus.drv:{out}
              + /nix/store/rqm88gsl3qi9qckyk3r3zw7qnagnlrz0-X-Restart-Triggers-dbus.drv:{out}
              • The input derivation named `dbus-1` differs
                • These two derivations have already been compared
              • Skipping environment comparison
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `user-units` differs
          - /nix/store/16zn6cfasn4h9gn9648gxxniqjppny7n-user-units.drv:{out}
          + /nix/store/j0r37r6s0xqwk91arzvjx8si6azfl0xr-user-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            - /nix/store/2hxgq25x3dny49yv3q1h3mqh5hkk2v08-unit-dbus.service.drv:{out}
            + /nix/store/h1gmw7p70qrxflqbw03dlgh1diqyz48i-unit-dbus.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-dbus` differs
              • These two derivations have already been compared
            • Skipping environment comparison
          • Skipping environment comparison
        • Skipping environment comparison
      • The input derivation named `system-path` differs
        • These two derivations have already been compared
      • Skipping environment comparison
    • Skipping environment comparison
  • The input derivation named `nixos-24.11pre-git` differs
    • These two derivations have already been compared
  • The input derivation named `nixos-system-nixos-24.11pre-git` differs
    • These two derivations have already been compared
  • Skipping environment comparison
• The input derivation named `nixos.iso` differs
  - /nix/store/xqvc4mzn1nwg7zq7v8wiqd76zs5h7qj4-nixos.iso.drv:{out}
  + /nix/store/dpn4havdi137gbc9xlq1ks64fihjyc91-nixos.iso.drv:{out}
  • The input derivation named `closure-info` differs
    - /nix/store/kalv41sm8qjf803x02963rvxydi9ry26-closure-info.drv:{out}
    + /nix/store/dsdidzbnrxgbka26qzjq3aij7hz1rdac-closure-info.drv:{out}
    • The input derivation named `nixos-system-nixos-24.11pre-git` differs
      - /nix/store/n1sz6yf355s5bralzgxiqmhdmi2bbaxk-nixos-system-nixos-24.11pre-git.drv:{out}
      + /nix/store/fm5zc4dklc48p87vng86la0viza39jj1-nixos-system-nixos-24.11pre-git.drv:{out}
      • The input derivation named `etc` differs
        - /nix/store/32rkxjzcgachrp8j2yx6pihrw7sazpnl-etc.drv:{out}
        + /nix/store/m3sm7w0cg97ygs6962brj5jfjr5wc0y3-etc.drv:{out}
        • The input derivation named `dbus-1` differs
          - /nix/store/ndc4c01zbhdhz737xdh7vljpa6v4njqa-dbus-1.drv:{out}
          + /nix/store/fa7svhm1gmdd688swzirjvk67vivm8pi-dbus-1.drv:{out}
          • The input derivation named `system-path` differs
            - /nix/store/nyfn4qn6zsmv19375l433cf0hbh0p1jm-system-path.drv:{out}
            + /nix/store/whazzmgcqz9l6biymjngnax7cpp6azw1-system-path.drv:{out}
            • The input derivation named `nixos-version` differs
              • These two derivations have already been compared
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `system-path` differs
          • These two derivations have already been compared
        • The input derivation named `system-units` differs
          - /nix/store/r8if2pcfj5wvhanlhk3134k6lvrsskrg-system-units.drv:{out}
          + /nix/store/pgjplzzxr0i87kb3vmdkm4aymhs86wpy-system-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            - /nix/store/5bc6n6gmbq9kxsnq6iq06gdws7rhpmip-unit-dbus.service.drv:{out}
            + /nix/store/3nidqink6m770v9zdayfb8f4j5fg4c07-unit-dbus.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-dbus` differs
              - /nix/store/9fh3dp33k2i0i4paqk8xp5p735lw5pbm-X-Restart-Triggers-dbus.drv:{out}
              + /nix/store/bdfwz0kf7vfm5bl2xaa7xmcqcacm6xvp-X-Restart-Triggers-dbus.drv:{out}
              • The input derivation named `dbus-1` differs
                • These two derivations have already been compared
              • Skipping environment comparison
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `user-units` differs
          - /nix/store/jsdig1y3b9p4gmw2dis1zdxgyyh4l5wq-user-units.drv:{out}
          + /nix/store/3377j21clgwk8h1wy2r4ii0i50axx6fy-user-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            - /nix/store/3jjd5hgwr6mw8srsn5fd130awgh1w4xx-unit-dbus.service.drv:{out}
            + /nix/store/6gy4n9ims6mmnvvxkgqak9mw173j8dsj-unit-dbus.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-dbus` differs
              • These two derivations have already been compared
            • Skipping environment comparison
          • Skipping environment comparison
        • Skipping environment comparison
      • The input derivation named `system-path` differs
        • These two derivations have already been compared
      • Skipping environment comparison
    • Skipping environment comparison
  • The input derivation named `isolinux.cfg` differs
    - /nix/store/2y9ffz82a8cnmsabdhawpfp1xhdv9wjg-isolinux.cfg.drv:{out}
    + /nix/store/769gingzmh61vvkdl1zvsff1rdlhfn7q-isolinux.cfg.drv:{out}
    • The input derivation named `isolinux.cfg-in` differs
      - /nix/store/v1d6bc4pxcf3jlspsgg5apyli16rklfn-isolinux.cfg-in.drv:{out}
      + /nix/store/71bcwq9b0405cvdni0clq8n2a5g46h1k-isolinux.cfg-in.drv:{out}
      • The input derivation named `nixos-system-nixos-24.11pre-git` differs
        • These two derivations have already been compared
      • Skipping environment comparison
    • Skipping environment comparison
  • Skipping environment comparison
• The input derivation named `oci-image` differs
  - /nix/store/yblhpkwv9sa9bmqd64kh6rmam3pbi1k1-oci-image.drv:{out}
  + /nix/store/msc2pfysfsga8q22ijaz0rkbr9c90mjb-oci-image.drv:{out}
  • The input derivation named `closure-info` differs
    - /nix/store/2zal6vg02hp76q0pji268gl8bx2f4vlq-closure-info.drv:{out}
    + /nix/store/5qgginsppqp6514077ryzmqr69q17zhi-closure-info.drv:{out}
    • The input derivation named `nixos-24.11pre-git` differs
      • These two derivations have already been compared
    • The input derivation named `nixos-system-nixos-24.11pre-git` differs
      - /nix/store/x4bj166dndi3nafcy139ajk3rhgndqyw-nixos-system-nixos-24.11pre-git.drv:{out}
      + /nix/store/m7qz5s3bgypxf6gfx4hh40m4ljrw6qin-nixos-system-nixos-24.11pre-git.drv:{out}
      • The input derivation named `etc` differs
        - /nix/store/0mwvps7h4hwiim2dk373as9f8g4kq3ni-etc.drv:{out}
        + /nix/store/n4rgyvw8i8c2gqsx1hy0fkhqhbyz68j5-etc.drv:{out}
        • The input derivation named `dbus-1` differs
          - /nix/store/3xrq55fpdq1qwih4zc86y24kbr002ky2-dbus-1.drv:{out}
          + /nix/store/qbd52l024zvxlkjkgwgl32nrzyrrb0am-dbus-1.drv:{out}
          • The input derivation named `system-path` differs
            - /nix/store/34f2fzjza1dr002wm4bgwfx7a1yja99p-system-path.drv:{out}
            + /nix/store/9mg73ixy6xyqs2kvxn37navi2k2km07c-system-path.drv:{out}
            • The input derivation named `nixos-version` differs
              • These two derivations have already been compared
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `system-path` differs
          • These two derivations have already been compared
        • The input derivation named `system-units` differs
          - /nix/store/7n9ggg2yfk7fp0rwl8hd5waq9s4mhshb-system-units.drv:{out}
          + /nix/store/9z02kxdy6dw6l3kldv5xf464vc9nmq6j-system-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            - /nix/store/y78mz5lkw3c8j65k82nywyaqbnygdnrk-unit-dbus.service.drv:{out}
            + /nix/store/642pih76khi73mark7fg1yllcd1nlivx-unit-dbus.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-dbus` differs
              - /nix/store/205pwh81dq1bf972bfq3bkf198xzh4h1-X-Restart-Triggers-dbus.drv:{out}
              + /nix/store/sli8ck99dj3sq8m5v2vgm8bk0lx14k06-X-Restart-Triggers-dbus.drv:{out}
              • The input derivation named `dbus-1` differs
                • These two derivations have already been compared
              • Skipping environment comparison
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `user-units` differs
          - /nix/store/8mkwnkn6mrn163biirypxdhzj09lfxlz-user-units.drv:{out}
          + /nix/store/kq4rffzmkwknzqcrpwjn7wx9hcj63v44-user-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            - /nix/store/352aq8j5svmrz6kkach6ah81x3b2sabn-unit-dbus.service.drv:{out}
            + /nix/store/01ddjrlchi2c9jgwcvmxylrbxkv4ljnh-unit-dbus.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-dbus` differs
              • These two derivations have already been compared
            • Skipping environment comparison
          • Skipping environment comparison
        • Skipping environment comparison
      • The input derivation named `system-path` differs
        • These two derivations have already been compared
      • Skipping environment comparison
    • Skipping environment comparison
  • The input derivation named `nixos-24.11pre-git` differs
    • These two derivations have already been compared
  • The input derivation named `nixos-system-nixos-24.11pre-git` differs
    • These two derivations have already been compared
  • Skipping environment comparison
• The input derivation named `proxmox-nixos-24.11pre-git` differs
  - /nix/store/c1b3l4jnrp75r544q0347ag7jlfhymqj-proxmox-nixos-24.11pre-git.drv:{out}
  + /nix/store/665lk7pkr4b71phl0iji4f6m5ray6c4d-proxmox-nixos-24.11pre-git.drv:{out}
  • The input derivation named `closure-info` differs
    - /nix/store/7xqy7y9fwasvwjcwj5zml1sjp0plpchr-closure-info.drv:{out}
    + /nix/store/m7ipn0nbg1lijn4qy138si65xfi66di2-closure-info.drv:{out}
    • The input derivation named `nixos-24.11pre-git` differs
      • These two derivations have already been compared
    • The input derivation named `nixos-system-unnamed-24.11pre-git` differs
      - /nix/store/k1n0zsj3mi77j9mnnslklgcm3w3h2zjx-nixos-system-unnamed-24.11pre-git.drv:{out}
      + /nix/store/ymji9k3lrwljhb0c0yj128fc9lv38cqg-nixos-system-unnamed-24.11pre-git.drv:{out}
      • The input derivation named `etc` differs
        - /nix/store/swswi9i0fglig3rggdalc7zlwk1bjpl0-etc.drv:{out}
        + /nix/store/g5sx6mc02fzm8rpn3cc9sy6xmqb69wf1-etc.drv:{out}
        • The input derivation named `dbus-1` differs
          - /nix/store/jmq97q6nxl94ws2iz3iyq0cm5nbkji6i-dbus-1.drv:{out}
          + /nix/store/c3g12ppnynn4cqd9sa6f86mfmnvwmknv-dbus-1.drv:{out}
          • The input derivation named `system-path` differs
            - /nix/store/r2bw3hzcp8arys1i6llm0lpdhrlc99r6-system-path.drv:{out}
            + /nix/store/6r6waz9fjkczwj8n0wj7d7cpyr3j62ic-system-path.drv:{out}
            • The input derivation named `nixos-version` differs
              • These two derivations have already been compared
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `system-path` differs
          • These two derivations have already been compared
        • The input derivation named `system-units` differs
          - /nix/store/y78yj6z958mvnyf1qx3hyb1wgn901dqz-system-units.drv:{out}
          + /nix/store/2i46ixakf2xvjajw9718v99dc6r8cacg-system-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            - /nix/store/q1zrf381kqsbx65diiff66x36hqvbfas-unit-dbus.service.drv:{out}
            + /nix/store/d8ywlk9dlg9spw56in34in70bg2zk8nc-unit-dbus.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-dbus` differs
              - /nix/store/c1cjlz5mljwfxkk8mhbdfghj4b01qlmr-X-Restart-Triggers-dbus.drv:{out}
              + /nix/store/5k4a34646hwwpihk37hgfdrkc5syawq8-X-Restart-Triggers-dbus.drv:{out}
              • The input derivation named `dbus-1` differs
                • These two derivations have already been compared
              • Skipping environment comparison
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `user-units` differs
          - /nix/store/360w72l9bvkp6xnzpawgf8gi29ayr476-user-units.drv:{out}
          + /nix/store/384xgdf3fjfxr6canfn089aw26zwfdjb-user-units.drv:{out}
          • The input derivation named `unit-dbus.service` differs
            - /nix/store/scl4inanp5408xvk22w10p1y2zcd1vq1-unit-dbus.service.drv:{out}
            + /nix/store/c2840rl1af21v9x1k9b12pynzhl6ajr4-unit-dbus.service.drv:{out}
            • The input derivation named `X-Restart-Triggers-dbus` differs
              • These two derivations have already been compared
            • Skipping environment comparison
          • Skipping environment comparison
        • Skipping environment comparison
      • The input derivation named `system-path` differs
        • These two derivations have already been compared
      • Skipping environment comparison
    • Skipping environment comparison
  • The input derivation named `nixos-24.11pre-git` differs
    • These two derivations have already been compared
  • The input derivation named `nixos-system-unnamed-24.11pre-git` differs
    • These two derivations have already been compared
  • Skipping environment comparison
• The input derivation named `virtualbox-vagrant.box` differs
  - /nix/store/jj2yalrbacmxhr3mjcfvawk4hwi6pdx1-virtualbox-vagrant.box.drv:{out}
  + /nix/store/ks9fq7my80dzm7smfpnq31l1gr40krfp-virtualbox-vagrant.box.drv:{out}
  • The input derivation named `nixos-ova-24.11pre-git-x86_64-linux` differs
    - /nix/store/p2bl50kpwdgbbjwm2ryqx7ixfndafl2w-nixos-ova-24.11pre-git-x86_64-linux.drv:{out}
    + /nix/store/kfbh2vx6w8z74wp08mrfaf0yj2qaf3fr-nixos-ova-24.11pre-git-x86_64-linux.drv:{out}
    • The input derivation named `closure-info` differs
      - /nix/store/q8f5d0vn7p13klwaqzps914dj10fra9s-closure-info.drv:{out}
      + /nix/store/wds5brq419j2z9kawmaiyysvwdgzcnlm-closure-info.drv:{out}
      • The input derivation named `nixos-24.11pre-git` differs
        • These two derivations have already been compared
      • The input derivation named `nixos-system-nixos-24.11pre-git` differs
        - /nix/store/wg2l9grqpk03nsxhzck3n1b76hnr6j56-nixos-system-nixos-24.11pre-git.drv:{out}
        + /nix/store/vzjqm1gqblnydxxibjrk354h49n4acs2-nixos-system-nixos-24.11pre-git.drv:{out}
        • The input derivation named `etc` differs
          - /nix/store/i2j06x08mdimc78qnrnv2fjzwnm1pfa6-etc.drv:{out}
          + /nix/store/1d6llb11a6xrr2bv2ynqmfsiy3rbx46s-etc.drv:{out}
          • The input derivation named `dbus-1` differs
            - /nix/store/s2flssh8gl92nkzpy1y8685x2iz8kvhf-dbus-1.drv:{out}
            + /nix/store/cchvgykicf7brsj2rkb8622409f745rl-dbus-1.drv:{out}
            • The input derivation named `system-path` differs
              - /nix/store/bz6vxpr65k857i4sqzdpb9482j59vbqj-system-path.drv:{out}
              + /nix/store/gxbxbn6666ia0cyb3sdvzgmrysd1817f-system-path.drv:{out}
              • The input derivation named `nixos-version` differs
                • These two derivations have already been compared
              • Skipping environment comparison
            • Skipping environment comparison
          • The input derivation named `system-path` differs
            • These two derivations have already been compared
          • The input derivation named `system-units` differs
            - /nix/store/kjsml9fk5rp84h3dnfri7g5sibc9fdja-system-units.drv:{out}
            + /nix/store/s3prdjcf9c3sjk1f1mqnn2qszddy06y5-system-units.drv:{out}
            • The input derivation named `unit-dbus.service` differs
              - /nix/store/9dcqybn37q5p6rvix8nyrxsrfvvkish7-unit-dbus.service.drv:{out}
              + /nix/store/4flamwp2yp9sml6plrimy3im4861gd8q-unit-dbus.service.drv:{out}
              • The input derivation named `X-Restart-Triggers-dbus` differs
                - /nix/store/7b96gxnnh4z4ngxml7nknqp42g1pbljx-X-Restart-Triggers-dbus.drv:{out}
                + /nix/store/dll9mzdfgdsc3sl192c17w01xjpflf8n-X-Restart-Triggers-dbus.drv:{out}
                • The input derivation named `dbus-1` differs
                  • These two derivations have already been compared
                • Skipping environment comparison
              • Skipping environment comparison
            • Skipping environment comparison
          • The input derivation named `user-units` differs
            - /nix/store/fv10lprdyvfmp3rj5z2yj6h3951bvj4l-user-units.drv:{out}
            + /nix/store/vfx9f7q1jq8nqjy7f8msn9rcqkxbv4wk-user-units.drv:{out}
            • The input derivation named `unit-dbus.service` differs
              - /nix/store/m38vizyzjx25k6hkkx1a6ns2cl4kvymy-unit-dbus.service.drv:{out}
              + /nix/store/6v8vggzwfj62rrar865bkr4vm65r9qy7-unit-dbus.service.drv:{out}
              • The input derivation named `X-Restart-Triggers-dbus` differs
                • These two derivations have already been compared
              • Skipping environment comparison
            • Skipping environment comparison
          • Skipping environment comparison
        • The input derivation named `system-path` differs
          • These two derivations have already been compared
        • Skipping environment comparison
      • Skipping environment comparison
    • The input derivation named `nixos-24.11pre-git` differs
      • These two derivations have already been compared
    • The input derivation named `nixos-system-nixos-24.11pre-git` differs
      • These two derivations have already been compared
    • Skipping environment comparison
  • Skipping environment comparison
• Skipping environment comparison
```

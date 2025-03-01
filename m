From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DVC: No module named 'google.auth'
Date: Sat, 01 Mar 2025 17:08:30 +0000
Message-ID: <338146.c2692322299@nixpkgs.nixlore.dev>
In-Reply-To: <338146@nixpkgs.nixlore.dev>
References: <338146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338146#issuecomment-2692322299
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The resulting

propagated build inputs from devshell-installed dvc with `enableGoogle = true`
```sh
❯ which dvc
/nix/store/h4hb3pdl007hbwsg0n9ci5qnjx128qra-python3.12-dvc-3.59.1/bin/dvc

❯ readlink -f /nix/store/h4hb3pdl007hbwsg0n9ci5qnjx128qra-python3.12-dvc-3.59.1/bin/dvc                                    
/nix/store/h4hb3pdl007hbwsg0n9ci5qnjx128qra-python3.12-dvc-3.59.1/bin/dvc

❯ cat /nix/store/h4hb3pdl007hbwsg0n9ci5qnjx128qra-python3.12-dvc-3.59.1/nix-support/propagated-build-inputs | 
  tr ' ' '\n' |
  bat
───────┬───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
       │ STDIN
───────┼───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
   1   │ /nix/store/83wbzf7nma45dlvai2rhj0942y6w5hq1-python3.12-appdirs-1.4.4
   2   │ /nix/store/bn2gr8j5x14fabs1ryfq3skl4lx5rg7m-python3.12-colorama-0.4.6
   3   │ /nix/store/2vc2l8mi18gwidnhgdii8jjwa858rwh7-python3.12-configobj-5.0.9
   4   │ /nix/store/gqfs276aq8r9558l16jyndlpakcldrl7-python3.12-distro-1.9.0
   5   │ /nix/store/8hn4d7h3hwqqh4qgkh902mbhyn1hgdlg-python3.12-dpath-2.2.0
   6   │ /nix/store/fkpiymjjnhg41y9qspf9vkf7vzmvbbqc-python3.12-dvc-data-3.16.9
   7   │ /nix/store/ncl0p3220gi1s071q0yijap8ckxipka1-python3.12-dvc-http-2.32.0
   8   │ /nix/store/nsjyqn2b2ngcqvcrj6s1g5rhfwp4ijhp-python3.12-dvc-render-1.0.2
   9   │ /nix/store/g7szjcylxy4rxa26fj52a5a5jrh9p0z7-python3.12-dvc-studio-client-0.21.0
  10   │ /nix/store/1a03l3phciaqjyxqjfahgfz3snz0yim4-python3.12-dvc-task-0.40.2
  11   │ /nix/store/kz5j6zbqhgsxilxa7ah58jjiqcggh242-python3.12-flatten-dict-0.4.2
  12   │ /nix/store/a8w30zcxzhdn1nf1ip8kwyswgl17845h-python3.12-flufl-lock-8.1.0
  13   │ /nix/store/mbb6y291s4fklpc7qiqxs87pgg9632hm-python3.12-funcy-2.0
  14   │ /nix/store/gc0arrd2dbi3zip0pjcj37dqgp7zmdcg-python3.12-grandalf-0.7
  15   │ /nix/store/dspib7fv4wql2yr2k5skhlr42mhx7g64-python3.12-gto-1.7.2
  16   │ /nix/store/s29mz8y6l1i8jk0b1gcy09pypsclzvbf-python3.12-hydra-core-1.3.2
  17   │ /nix/store/fk36aw4339p1v1gmqh0b49ffdncsl76m-python3.12-iterative-telemtry-0.0.10
  18   │ /nix/store/15xb808wj0fcb7m55kzqc8jafyg6c90q-python3.12-networkx-3.4.2
  19   │ /nix/store/m91wfh65qw1675pwxbrqmlaz03qxqzhc-python3.12-packaging-24.2
  20   │ /nix/store/41j9vn7vd94nvs2lrapagxww4p56wyvg-python3.12-pathspec-0.12.1
  21   │ /nix/store/pmp8nahy0i342akqm5slffkrv99ajlv4-python3.12-platformdirs-4.3.6
  22   │ /nix/store/w510y8mmq32y9lxvrzmw7pmyd3navyyz-python3.12-psutil-6.1.1
  23   │ /nix/store/7hp0ngvnhwknkp1fwkah21xr76fjxp5c-python3.12-pydot-3.0.4
  24   │ /nix/store/b11cacgfqivnkj5lpa6hjb00aazp0b0m-python3.12-pygtrie-2.5.0
  25   │ /nix/store/2ja4x3bnf7mb11by1ks9khazqyy8gkf6-python3.12-pyparsing-3.2.1
  26   │ /nix/store/jlg6w336v198mj252p29qfikiby71pbm-python3.12-requests-2.32.3
  27   │ /nix/store/abm4pvc09npi4cilw1748mrfcb7cih4v-python3.12-rich-13.9.4
  28   │ /nix/store/sg6dl02a0fs2q4wyd1blgqds8rr8wzc8-python3.12-ruamel-yaml-0.18.10
  29   │ /nix/store/xlcxx6pxkpzqhc4pjhwshl1wls5lj8gd-python3.12-scmrepo-3.3.10
  30   │ /nix/store/qdaj8r8ild2n3byfpqky1ziy23x6437l-python3.12-shortuuid-1.0.13
  31   │ /nix/store/70gz4p3ll6hl6bzzcdcpr60bzdfr3681-python3.12-shtab-1.7.1
  32   │ /nix/store/inl71gg2r96w0q84gzkx56j6qdhh26d0-python3.12-tabulate-0.9.0
  33   │ /nix/store/hzjawvjm97fxk6y0x3mar2w8f37gv1m7-python3.12-tomlkit-0.13.2
  34   │ /nix/store/axcqfwiz46wgqwiym61sip7ci8c2d9nx-python3.12-tqdm-4.67.1
  35   │ /nix/store/wc32q4p3qqiq9fh1q6rs32zznadnja67-python3.12-typing-extensions-4.12.2
  36   │ /nix/store/sdaaa6v4v9bxsjrhm4f7vk34hw4gkvi0-python3.12-voluptuous-0.15.2
  37   │ /nix/store/d7b8qng4ckn874akagabb9asybdxyjp5-python3.12-zc-lockfile-3.0.post1
  38   │ /nix/store/160y1psk4b6m4s17yvkgagawgb399azy-python3.12-dvc-gs-3.0.1
  39   │ /nix/store/ps62pllxa4g0l48miwkcwdxmpjqcxfdz-python3.12-dvc-s3-3.2.0
  40   │ /nix/store/j9fqllydmrjv0rl3cb7h2hgm81l4ilcs-python3.12-dvc-azure-3.1.0
  41   │ /nix/store/n7v1fz2lw8rmc5rv0frl78ya78az706x-python3.12-dvc-ssh-4.1.1
  42   │ /nix/store/wwqdmdr2f5wrjnsjs64bny8df471rh9b-python3-3.12.9
───────┴───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────

❮ cat /nix/store/160y1psk4b6m4s17yvkgagawgb399azy-python3.12-dvc-gs-3.0.1/nix-support/propagated-build-inputs |
  tr ' ' '\n' |
  bat
───────┬───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
       │ STDIN
───────┼───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
   1   │ /nix/store/ra5c38yc5ibw7b5m7vhais5kzmp5xr5m-python3.12-gcsfs-2024.2.0
   2   │ /nix/store/n2ydzfaizwchpsx6i00y4q1a2l3b3m62-python3.12-dvc-objects-5.1.0
   3   │ /nix/store/wwqdmdr2f5wrjnsjs64bny8df471rh9b-python3-3.12.9
───────┴───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────

❮ cat /nix/store/ra5c38yc5ibw7b5m7vhais5kzmp5xr5m-python3.12-gcsfs-2024.2.0/nix-support/propagated-build-inputs |
  tr ' ' '\n' |
  bat
───────┬───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
       │ STDIN
───────┼───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
   1   │ /nix/store/n8pf0ffsnnxm3janwy5r8qc88zzic0an-python3.12-aiohttp-3.11.12
   2   │ /nix/store/pr8lhvc06jmprakbmk5sdh8bp20hfd1y-python3.12-crcmod-1.7
   3   │ /nix/store/wsv2wcs5pkq5b0984wh3fvg0wwgbfwj1-python3.12-decorator-5.1.1
   4   │ /nix/store/xypj5nzr10p6163s7fmqyzijvdfx8ya2-python3.12-fsspec-2024.12.0
   5   │ /nix/store/6mi8qzcprhcf2yhn8rm18bz6f1krarxw-python3.12-google-auth-2.37.0
   6   │ /nix/store/szrp0w85wgs0syhwf3lqsq266xky9ymg-python3.12-google-auth-oauthlib-1.2.1
   7   │ /nix/store/89v9zrb0cbsjy427mhln7l5kkdr2qlni-python3.12-google-cloud-storage-2.19.0
   8   │ /nix/store/jlg6w336v198mj252p29qfikiby71pbm-python3.12-requests-2.32.3
   9   │ /nix/store/kk932j6bvpzfbacyd3vkj5swfk0bqk8l-python3.12-ujson-5.10.0
  10   │ /nix/store/wwqdmdr2f5wrjnsjs64bny8df471rh9b-python3-3.12.9
───────┴───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
```
seem to be correct.

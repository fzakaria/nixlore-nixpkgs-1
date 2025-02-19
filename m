From: "qnm" <qnm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dbt-snowflake: dbt snowflake adapter fails to build on aarch64 (linux,darwin)
Date: Wed, 19 Feb 2025 00:10:23 +0000
Message-ID: <383206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383206
X-GitHub-Login: qnm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I am trying to build a system with dbt installed with the dbt-snowflake adapter.

When I run the following

`nix-shell -p 'dbt.withAdapters (adapters: [adapters.dbt-snowflake])'`

I get an error
```
Check whether the following modules can be imported: dbt.adapters.snowflake
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/rfm2viz8cpyahnmraaayhmki7v9767gg-python3-3.12.8/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/62qhyknm853blw45jfzkkpksjjrxh1p2-python3.12-dbt-snowflake-1.9.0/lib/python3.12/site-packages/dbt/adapters/snowflake/__init__.py", line 5, in <module>
    from dbt.adapters.snowflake.impl import SnowflakeAdapter
  File "/nix/store/62qhyknm853blw45jfzkkpksjjrxh1p2-python3.12-dbt-snowflake-1.9.0/lib/python3.12/site-packages/dbt/adapters/snowflake/impl.py", line 59, in <module>
    class SnowflakeAdapter(SQLAdapter):
  File "/nix/store/62qhyknm853blw45jfzkkpksjjrxh1p2-python3.12-dbt-snowflake-1.9.0/lib/python3.12/site-packages/dbt/adapters/snowflake/impl.py", line 80, in SnowflakeAdapter
    Capability.MicrobatchConcurrency: CapabilitySupport(support=Support.Full),
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: type object 'Capability' has no attribute 'MicrobatchConcurrency'
error: builder for '/nix/store/iylcvrcrmx6msqsvf4q5bcrpchr8v36k-python3.12-dbt-snowflake-1.9.0.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/zklml4g7c37s0np5khm3ljy6pwizv3wk-python3-3.12.8-env.drv' failed to build
```
dbt can be installed without the adapter.

### Steps to reproduce

I am using Docker to reproduce:

Dockerfile
```
❯ cat Dockerfile
FROM nixos/nix
RUN nix-channel --update
RUN nix-build -A hello '<nixpkgs>'
```
Then running the following to get a shell on the image:

`docker build -t testnix -f ./Dockerfile . && docker run -it testnix`

Finally, I run the nix-shell command to get me a shell with dbt with snowflake

`nix-shell -p 'dbt.withAdapters (adapters: [adapters.dbt-snowflake])'`

### Expected behaviour

I expect the package to install

### Screenshots

_No response_

### Relevant log output
```console
bash-5.2# nix-shell -p 'dbt.withAdapters (adapters: [adapters.dbt-snowflake])'
these 3 derivations will be built:
  /nix/store/iylcvrcrmx6msqsvf4q5bcrpchr8v36k-python3.12-dbt-snowflake-1.9.0.drv
  /nix/store/qjqvh9fxcf9aw69ll0lz0yvph7mhnazg-builder.pl.drv
  /nix/store/zklml4g7c37s0np5khm3ljy6pwizv3wk-python3-3.12.8-env.drv
these 161 paths will be fetched (146.62 MiB download, 697.48 MiB unpacked):
  /nix/store/026cffnsjbcd4digfmwsd71q05bjmr1w-abseil-cpp-20240722.1
  /nix/store/43h080jby1pgp4z6zbkb7wd9s4555s8p-acl-2.3.2
  /nix/store/av97gd7hdqca6xasaj1s8qs27jggyyhr-attr-2.5.2
  /nix/store/ck4s3x3jvml21zpny04xg7fbi8qpxjax-bash-5.2p37
  /nix/store/vvqi8n8awklfv97y6k4jxsg0w8h1970v-bash-interactive-5.2p37
  /nix/store/sqqa2hz569dcdv34y2c96gxzldpalp5q-binutils-2.43.1
  /nix/store/vmg3gmwi1c1q6c447n38jdl9xq9vq9kv-binutils-2.43.1-lib
  /nix/store/nfpnf2pkrm0c1ys2kbv8l2wa1ira7f94-binutils-wrapper-2.43.1
  /nix/store/lsxaf1jpfdpwgnblmijfwadfqv66f18z-brotli-1.1.0-lib
  /nix/store/wbb8bzb7gv2lr8x0lhiffbgda4ad7ann-bzip2-1.0.8
  /nix/store/jlv5xb2w1bhfwynr8r4pbbrpj7w3vdzn-bzip2-1.0.8-bin
  /nix/store/262cihc8b77953r05p353h9xd7axjrbz-coreutils-9.5
  /nix/store/m8a34kmn6wjb0gpyhln35rl4gfps06ay-die-hook
  /nix/store/xga9d3fliljwqfa32w1hw3m3nzwvyjbf-diffutils-3.10
  /nix/store/1n03hh2zi7g30ggzx2mpapa43f53qny5-ed-1.21
  /nix/store/i651xnmxk0bnknr30gg8cxcl4iyadbdl-ensure-newer-sources-hook
  /nix/store/0dmxxcss9a9w190264vqb3bxxlmm5wjy-expand-response-params
  /nix/store/nqngrsw757cd9865n7if6p6k9ysgf6h1-expat-2.6.4
  /nix/store/cvf1g69j0qwql7hdak4yzpz14dv7n7w3-file-5.46
  /nix/store/6jrakv7db5kri4dr1mk3ahc193d572si-findutils-4.10.0
  /nix/store/g0qq1c38ykvyjd989xksc7hmm3r92wm9-gawk-5.3.1
  /nix/store/x5k7anh2zz9vbdicl0mbxyjd1kw4a8j4-gcc-14-20241116
  /nix/store/i60rx2hwqsn3fm64cblfjq36rzk4l18r-gcc-14-20241116-lib
  /nix/store/pb8dsn8wh65ialxqian32i3ps3jkd87b-gcc-14-20241116-libgcc
  /nix/store/pavcqvq7ycdbpal1mfjsscvgngzsg9sp-gcc-wrapper-14-20241116
  /nix/store/alqlzrbapbj12qnfzl7jj6qwbcjx5xpd-gdbm-1.24-lib
  /nix/store/hpfy3n69wpzh1bzdb49y9rpjmf7m6sgy-glibc-2.40-66-bin
  /nix/store/dxi5fb30gkg2jdiabykbxl4bb95x6c13-glibc-2.40-66-dev
  /nix/store/r336qf2p5sx8fyvjaa3g9l8grz7wgx98-gmp-6.3.0
  /nix/store/8yqphclclc2ml6hfa26h4r43ckiyajcn-gmp-with-cxx-6.3.0
  /nix/store/b3msbbx3ycmvgjf3dxk62m0k0dpfhaqb-gnu-config-2024-01-01
  /nix/store/r2amjzc6ca4n7aq66s1izg8rrlaxfjja-gnugrep-3.11
  /nix/store/kas0z36vr2nhcmc6f4b6b0k5r3lwb144-gnumake-4.4.1
  /nix/store/hm7nmb2wrvj1s6kc70hj9nxmcy8ln3s7-gnused-4.9
  /nix/store/5aslpf9kzqa4fza3b6144w4qvd8dmnz7-gnutar-1.35
  /nix/store/zyawkrx4w63i5hcmqls6601aci5np183-gtest-1.15.2
  /nix/store/8hg72scngdqb85pgadsxhzg70j003d96-gzip-1.13
  /nix/store/bi3z2x6bvrhkj904gn14f2fx5payfwrz-isl-0.20
  /nix/store/m4wywa4lk9dn9yncr9grxfpxgvhqpq34-libffi-3.4.6
  /nix/store/b4f28k5x7karkw1ykjkpk1vd67ld0dn2-libmpc-1.3.1
  /nix/store/2xsdqaz9fshafbg4iw010rlda1ix8ib7-libxcrypt-4.4.38
  /nix/store/9wm5cg3yzhkfpfpyjn4sz0g3fhzw6nl5-libyaml-0.2.5
  /nix/store/8h14k9a03zby7jykb2zd5gv4dp6bh4i4-linux-headers-6.12.7
  /nix/store/cn6z3kdc2bgq20ysph5sccgwvq831664-mailcap-2.1.54
  /nix/store/jm5z9kppwmxnv8y47cw00i9skz0nqhjw-make-binary-wrapper-hook
  /nix/store/gkgakm9fk2hzfadbii80r6l3qral583h-make-shell-wrapper-hook
  /nix/store/lygy8rq51sw1fkib8qd1yg21gl3j2981-mpdecimal-4.0.0
  /nix/store/8rqvr0llvdwdxyfmn1fx36xkyxmy84qr-mpfr-4.2.1
  /nix/store/ziqy2ybllhwplvjm25qxjhs5h6f7khc3-ncurses-6.4.20221231
  /nix/store/mfahrc4ib2bd6zm27z106qkvidj59dj0-nss-cacert-3.107
  /nix/store/v4yfbfcnvh6hm0zcpjkqlpray04qpq6x-openssl-3.3.2
  /nix/store/fri0brqgc80hiqy2dhrpmc6jpxxxjs8w-patch-2.7.6
  /nix/store/r5scnaz9ss51zha8imnm745xgfzq46mv-patchelf-0.15.0
  /nix/store/vaqs9xsx7d5kqh6yay014ls7yxc3y4k6-pcre2-10.44
  /nix/store/5pr2vhcwh7yil2rgnbp02mvnlrhi3g80-perl-5.40.0
  /nix/store/mfzhbwmg14g4acrzmp9r34jcp3amahhd-protobuf-29.3
  /nix/store/yzl9gax02lh7mgls3l2x1k42b8z0m0ly-pypa-build-hook.sh
  /nix/store/9crmj5bz7ibla5p3npkz7mxyfb8n5h10-pypa-install-hook
  /nix/store/ggh2ppkk6xw0q1p9x5d64yf4f11zn149-pytest-check-hook
  /nix/store/84385pb94fsjqblbj31902b8q8rl8nac-python-catch-conflicts-hook
  /nix/store/ypmz9xx06zqz9169fs9gsy0lrbnq6jzj-python-imports-check-hook.sh
  /nix/store/sijhqjxazvakjz7riifb37mvd7znk1kb-python-namespaces-hook.sh
  /nix/store/32hqvqh1zvwnyrrd2r6ayg194rl27i36-python-output-dist-hook
  /nix/store/36nb80zlwddwygn1ci19hdn9rcvpin1v-python-remove-bin-bytecode-hook
  /nix/store/hjrfdgfkdxjgnmwdxn2zz7r4d6ccgabh-python-remove-tests-dir-hook
  /nix/store/rldzyap5ksb5x0v3gddm5pzvv730scmf-python-runtime-deps-check-hook.sh
  /nix/store/rfm2viz8cpyahnmraaayhmki7v9767gg-python3-3.12.8
  /nix/store/ljf8gzh2bn5pw07csscl3qi2jixzjgmc-python3.12-agate-1.11.0
  /nix/store/ym1zkaqvp55jhm9g7zl70f2cz0693z0w-python3.12-annotated-types-0.7.0
  /nix/store/ga4ys810rdjq3p1szrrvx1hc07lc342n-python3.12-asn1crypto-1.5.1-unstable-2023-11-03
  /nix/store/jd9imzdw90zi1336qih77hndsk53614c-python3.12-attrs-24.3.0
  /nix/store/ql3y13ag65qg0ay0iv12rnjf4yiyc7w3-python3.12-babel-2.16.0
  /nix/store/dwc7hm7lm0xcfk4fjdjzm44nn7qqqf6l-python3.12-brotlicffi-1.1.0.0
  /nix/store/3l7295yh5jky1c9scxma8wjp7gccnsqb-python3.12-build-1.2.2.post1
  /nix/store/y3c90fqgny4qg42h8q09xljilyj6jclj-python3.12-certifi-2024.12.14
  /nix/store/wg6c5n7hrq3vf32f52a5wfhhk6gfkmva-python3.12-cffi-1.17.1
  /nix/store/dam3pzap58ia8i2wyvh3dbjs8f82cva8-python3.12-charset-normalizer-3.4.1
  /nix/store/mldr370q7vjjy6h2a02n5z4prdghm9kf-python3.12-click-8.1.7
  /nix/store/lcp1frxix0wl50fhj5c6a1b7vwc2zwad-python3.12-colorama-0.4.6
  /nix/store/v4f0sla9xwgh94jclfrfib17z4ap2ip3-python3.12-cryptography-44.0.0
  /nix/store/1sr0vsfgq2m5qw24chv65kbk9vql3gs9-python3.12-daff-1.3.46
  /nix/store/xqfyf5hkkqv54y9m0z95sqdy1g0p62f3-python3.12-dateutils-0.6.12
  /nix/store/kgcvhq71yxwb55zipwa9kfm7nsnkn7w5-python3.12-dbt-adapters-1.11.0
  /nix/store/iq8lhvb235rzy4q2clhn819p7kxrm22c-python3.12-dbt-common-1.14.0
  /nix/store/4ahqsgckqjllysckvfzkjbrin84pax1s-python3.12-dbt-core-1.9.1
  /nix/store/csrf2kzg2rr5vrabwk9dxgilv66ip415-python3.12-dbt-extractor-0.5.1
  /nix/store/za57xzndp8hr9cb5riby926rhqsmdycj-python3.12-dbt-semantic-interfaces-0.8.1
  /nix/store/838xm404h9nn65k573zrxbqn31qg1676-python3.12-deepdiff-8.1.1
  /nix/store/pvwq152a7m0yjsd0kys3w6g2jxrc58ld-python3.12-filelock-3.16.1
  /nix/store/jvvlxabc3dkf9ji4bvh6z73c75ysshpj-python3.12-future-1.0.0
  /nix/store/9r0rh63q930h2dwsniygjx7xd630jjz1-python3.12-idna-3.10
  /nix/store/nm4yk7ya0wi6ajbk3xivz1n7brhbs7qf-python3.12-importlib-metadata-8.5.0
  /nix/store/lbf6kl3c8316vmxjrxa6xxf84w9x51g8-python3.12-iniconfig-2.0.0
  /nix/store/4qkdk4m3icakv97a9r7wk0yg8cpv8h0q-python3.12-installer-0.7.0
  /nix/store/7hrvch7p8ab20hlr40w4z86m4fy4xx4w-python3.12-isodate-0.7.2
  /nix/store/qa2k7accx4yd8770qr6qzfbxsq0f3k8d-python3.12-jaraco-classes-3.4.0
  /nix/store/1div7xpbnlqaxmpbmml6c8v17mramhh7-python3.12-jaraco-context-6.0.1
  /nix/store/mb72qw4hqcp5lx0gnxbidzjj7aabpz40-python3.12-jaraco-functools-4.1.0
  /nix/store/sfc9lg3r5n0k1m17asgs29cfj1i1yd1h-python3.12-jeepney-0.8.0
  /nix/store/icqfqn6cd7bp8w9fb23xdd45jfgva4kg-python3.12-jinja2-3.1.5
  /nix/store/g60y9c6swzclhyvw00w98a0x14qz5453-python3.12-jsonschema-4.23.0
  /nix/store/wc4zyzymhh6kkc07dkl2rvcjqj09i6zn-python3.12-jsonschema-specifications-2024.10.1
  /nix/store/g1xn4z844gy43pmj71p8l0ld2z69l9cf-python3.12-keyring-25.6.0
  /nix/store/4qvi732y1jlg29wwg1vsvgk21qndr8iq-python3.12-leather-0.4.0
  /nix/store/03xfk6c5g5kw1pw2zljfbrzkqyi4bv03-python3.12-logbook-1.8.0
  /nix/store/jhvcihvayd6kd4qknfs4261229w9d7kz-python3.12-markupsafe-3.0.2
  /nix/store/sp71knplz8gxgygbzxsmjrly2qkqnksq-python3.12-mashumaro-3.15
  /nix/store/vz3jz8hssjv4cbizdx003d4550f7jwqj-python3.12-more-itertools-10.6.0
  /nix/store/8kz5bs53wwy6c8kwzbycl4xf7dsy58gn-python3.12-msgpack-1.1.0
  /nix/store/dkk1ya7p0mnri8wfcsw3rn3l106bsb8g-python3.12-networkx-3.4.2
  /nix/store/85il3b96z1kwjzwmawgw8k22hxrs6866-python3.12-orderly-set-5.2.2
  /nix/store/jhrwm6z4ia9fvj2sq56xkg78nxhznnif-python3.12-orjson-3.10.15
  /nix/store/a6gjq7qlwmyp3crvxay443r321wvvwms-python3.12-packaging-24.2
  /nix/store/fy09zp8phvcf4b5dwl8kvl5vfib67fpk-python3.12-parsedatetime-2.6
  /nix/store/9ww5qhxqvjamr8a0wry3plnw7ghx344c-python3.12-pathspec-0.12.1
  /nix/store/3cp38raq2rxn8w9s2mfh2h2p6zr6bzrl-python3.12-platformdirs-4.3.6
  /nix/store/dwqhxa2fc9mjb4h0743hd2iw0f5l74n2-python3.12-pluggy-1.5.0
  /nix/store/d2dav11c36x63q4h9piglq73nmn4jnff-python3.12-protobuf-5.29.3
  /nix/store/78rjq9sp1g5r77ka5154vvy4yiaah12j-python3.12-pycparser-2.22
  /nix/store/ikspqjq6waq3y7klvl6gwvbjjpjdqhs7-python3.12-pydantic-2.10.5
  /nix/store/r2b4pz2yzr5xxcbw5jr82ih6pcagwfnf-python3.12-pydantic-core-2.27.2
  /nix/store/i0xgxz2w5ikbmbp4hd614s9gnw8yp2yh-python3.12-pyjwt-2.10.1
  /nix/store/v7vr1ahpmapcjwbm6cf27y98ngh79n8m-python3.12-pyopenssl-24.3.0
  /nix/store/b6lnmnnvhnc6qrdwcr63igg9xnw4bc87-python3.12-pyopenssl-24.3.0-dev
  /nix/store/5in0vgqnn8w1yyf2m6vgdvl6x5aglbzv-python3.12-pyproject-hooks-1.2.0
  /nix/store/6apj7rdwlb83b1mm2fq0qsgq4hkcxarx-python3.12-pytest-8.3.4
  /nix/store/n3c9gkvqbfsh6bwwcdy58yjfkcicd4pv-python3.12-python-dateutil-2.9.0.post0
  /nix/store/rhzf79xx7qa7wj71ciyrw86s7vkfh60q-python3.12-python-slugify-8.0.4
  /nix/store/yg4g47n58ig6qr7m6ggsf8nn8jyp21wn-python3.12-pytimeparse-1.1.8
  /nix/store/9f43dwwzz180g8cz029kb7zsx508x2xf-python3.12-pytz-2024.2
  /nix/store/daqca5aqp9cg1pdb551lyancrkxi78zx-python3.12-pyyaml-6.0.2
  /nix/store/hrfldkdkhlpzaaf2w8adzhlhssnrp63i-python3.12-referencing-0.36.1
  /nix/store/d3641jbp1hhi8nwc7cbv3baibfl8hh8b-python3.12-requests-2.32.3
  /nix/store/v9sxscramnhaa8y5racii689gczpa1b6-python3.12-rpds-py-0.22.3
  /nix/store/3mglcln1lj7bz13yhkpwpcdpdrmkrwi4-python3.12-secretstorage-3.3.3
  /nix/store/whsp3a0iimj8czmrdkz68qhc818ww3l9-python3.12-setuptools-75.8.0
  /nix/store/v0jy196x7mmalg7i4ww2yks01vqsvwvb-python3.12-six-1.17.0
  /nix/store/basym2rmn2yms2w504icmx0cvv32jn5g-python3.12-snowflake-connector-python-3.13.2
  /nix/store/yaxzjy1c896z88a23njgzs12ars4zmg7-python3.12-snowplow-tracker-1.0.4
  /nix/store/xxgljkgbj67irzfq3iydab7591a72l60-python3.12-sortedcontainers-2.4.0
  /nix/store/lmvwgkj18xbyx5pj9nsycj31kmjkna57-python3.12-sqlparse-0.5.3
  /nix/store/kwljj6hgfzy1yhhwqngyz5dhjrd8y04j-python3.12-text-unidecode-1.3
  /nix/store/2jivkchkx22gjqwgcmj3kcq7xsfx2wir-python3.12-toml-0.10.2
  /nix/store/p0mcs90dcy6wx3ba7dym625195cv9d7z-python3.12-tomlkit-0.13.2
  /nix/store/6xhfvivdhwik0h9jdgxd0wjdbq5vl542-python3.12-types-requests-2.32.0.20241016
  /nix/store/ll37ciymr9r8gxl0ans73s2nic59ys44-python3.12-types-urllib3-1.26.25.14
  /nix/store/0byg9lwf3gw2gb7fs7pj7hx0hxh1cgmi-python3.12-typing-extensions-4.12.2
  /nix/store/wvx5kdi0vpy01pyhv7jjc18hvvx7g40l-python3.12-urllib3-2.3.0
  /nix/store/rm7c34wyswxcg0dzl4fdn9p08l7hxbp3-python3.12-wheel-0.45.1
  /nix/store/9xbr2b6z5jym7wzm52kn6h2zkwl0fkfk-python3.12-zipp-3.21.0
  /nix/store/3r4d772wy73iwv0zljm5c6695n03lb4n-readline-8.2p13
  /nix/store/9dq3926pjqfvi1w9s4ysbxxvh2f3anq5-source
  /nix/store/lzf8avabz4vbmxw2afwvw8mlmg9c0wq1-sqlite-3.47.2
  /nix/store/apz6fmxvk7h8fd5qm4nlnf5xjd19n0zg-stdenv-linux
  /nix/store/xsysfxv30rdcv9mk2p66prcycjwqaznm-stdenv-linux
  /nix/store/ppqvbcbqccwgj2d8kb6ff1nhzmsd8ggy-tzdata-2025a
  /nix/store/acja4yzw90jrw011sx37q6285dhdg9kc-update-autotools-gnu-config-scripts-hook
  /nix/store/hviqvy43jp0ldcqa8by1cd5wycw9s0g5-wrap-python-hook
  /nix/store/xgfm9k9k96azhl2ksmvg70j3cgcm7sza-xz-5.6.3
  /nix/store/jrm5bgxc4w96d43mqag72p2pr5nc8h3j-xz-5.6.3-bin
  /nix/store/y6vlbaplzsx9m95zn0h071afi8i5gw58-zlib-1.3.1
copying path '/nix/store/v7vr1ahpmapcjwbm6cf27y98ngh79n8m-python3.12-pyopenssl-24.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ck4s3x3jvml21zpny04xg7fbi8qpxjax-bash-5.2p37' from 'https://cache.nixos.org'...
copying path '/nix/store/m8a34kmn6wjb0gpyhln35rl4gfps06ay-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/g0qq1c38ykvyjd989xksc7hmm3r92wm9-gawk-5.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/b3msbbx3ycmvgjf3dxk62m0k0dpfhaqb-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/cn6z3kdc2bgq20ysph5sccgwvq831664-mailcap-2.1.54' from 'https://cache.nixos.org'...
copying path '/nix/store/ppqvbcbqccwgj2d8kb6ff1nhzmsd8ggy-tzdata-2025a' from 'https://cache.nixos.org'...
copying path '/nix/store/mfahrc4ib2bd6zm27z106qkvidj59dj0-nss-cacert-3.107' from 'https://cache.nixos.org'...
copying path '/nix/store/av97gd7hdqca6xasaj1s8qs27jggyyhr-attr-2.5.2' from 'https://cache.nixos.org'...
copying path '/nix/store/lsxaf1jpfdpwgnblmijfwadfqv66f18z-brotli-1.1.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/wbb8bzb7gv2lr8x0lhiffbgda4ad7ann-bzip2-1.0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/1n03hh2zi7g30ggzx2mpapa43f53qny5-ed-1.21' from 'https://cache.nixos.org'...
copying path '/nix/store/0dmxxcss9a9w190264vqb3bxxlmm5wjy-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/pb8dsn8wh65ialxqian32i3ps3jkd87b-gcc-14-20241116-libgcc' from 'https://cache.nixos.org'...
copying path '/nix/store/nqngrsw757cd9865n7if6p6k9ysgf6h1-expat-2.6.4' from 'https://cache.nixos.org'...
copying path '/nix/store/alqlzrbapbj12qnfzl7jj6qwbcjx5xpd-gdbm-1.24-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/hpfy3n69wpzh1bzdb49y9rpjmf7m6sgy-glibc-2.40-66-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/r336qf2p5sx8fyvjaa3g9l8grz7wgx98-gmp-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/kas0z36vr2nhcmc6f4b6b0k5r3lwb144-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/i60rx2hwqsn3fm64cblfjq36rzk4l18r-gcc-14-20241116-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/jlv5xb2w1bhfwynr8r4pbbrpj7w3vdzn-bzip2-1.0.8-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/hm7nmb2wrvj1s6kc70hj9nxmcy8ln3s7-gnused-4.9' from 'https://cache.nixos.org'...
copying path '/nix/store/m4wywa4lk9dn9yncr9grxfpxgvhqpq34-libffi-3.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/2xsdqaz9fshafbg4iw010rlda1ix8ib7-libxcrypt-4.4.38' from 'https://cache.nixos.org'...
copying path '/nix/store/9wm5cg3yzhkfpfpyjn4sz0g3fhzw6nl5-libyaml-0.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/43h080jby1pgp4z6zbkb7wd9s4555s8p-acl-2.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/8h14k9a03zby7jykb2zd5gv4dp6bh4i4-linux-headers-6.12.7' from 'https://cache.nixos.org'...
copying path '/nix/store/lygy8rq51sw1fkib8qd1yg21gl3j2981-mpdecimal-4.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ziqy2ybllhwplvjm25qxjhs5h6f7khc3-ncurses-6.4.20221231' from 'https://cache.nixos.org'...
copying path '/nix/store/v4yfbfcnvh6hm0zcpjkqlpray04qpq6x-openssl-3.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/fri0brqgc80hiqy2dhrpmc6jpxxxjs8w-patch-2.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/vaqs9xsx7d5kqh6yay014ls7yxc3y4k6-pcre2-10.44' from 'https://cache.nixos.org'...
copying path '/nix/store/32hqvqh1zvwnyrrd2r6ayg194rl27i36-python-output-dist-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/bi3z2x6bvrhkj904gn14f2fx5payfwrz-isl-0.20' from 'https://cache.nixos.org'...
copying path '/nix/store/8rqvr0llvdwdxyfmn1fx36xkyxmy84qr-mpfr-4.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/36nb80zlwddwygn1ci19hdn9rcvpin1v-python-remove-bin-bytecode-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/hjrfdgfkdxjgnmwdxn2zz7r4d6ccgabh-python-remove-tests-dir-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/5aslpf9kzqa4fza3b6144w4qvd8dmnz7-gnutar-1.35' from 'https://cache.nixos.org'...
copying path '/nix/store/8hg72scngdqb85pgadsxhzg70j003d96-gzip-1.13' from 'https://cache.nixos.org'...
copying path '/nix/store/gkgakm9fk2hzfadbii80r6l3qral583h-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/9dq3926pjqfvi1w9s4ysbxxvh2f3anq5-source' from 'https://cache.nixos.org'...
copying path '/nix/store/acja4yzw90jrw011sx37q6285dhdg9kc-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/xgfm9k9k96azhl2ksmvg70j3cgcm7sza-xz-5.6.3' from 'https://cache.nixos.org'...
copying path '/nix/store/y6vlbaplzsx9m95zn0h071afi8i5gw58-zlib-1.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/8yqphclclc2ml6hfa26h4r43ckiyajcn-gmp-with-cxx-6.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/zyawkrx4w63i5hcmqls6601aci5np183-gtest-1.15.2' from 'https://cache.nixos.org'...
copying path '/nix/store/r5scnaz9ss51zha8imnm745xgfzq46mv-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/3r4d772wy73iwv0zljm5c6695n03lb4n-readline-8.2p13' from 'https://cache.nixos.org'...
copying path '/nix/store/r2amjzc6ca4n7aq66s1izg8rrlaxfjja-gnugrep-3.11' from 'https://cache.nixos.org'...
copying path '/nix/store/dxi5fb30gkg2jdiabykbxl4bb95x6c13-glibc-2.40-66-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/b4f28k5x7karkw1ykjkpk1vd67ld0dn2-libmpc-1.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/vmg3gmwi1c1q6c447n38jdl9xq9vq9kv-binutils-2.43.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/lzf8avabz4vbmxw2afwvw8mlmg9c0wq1-sqlite-3.47.2' from 'https://cache.nixos.org'...
copying path '/nix/store/cvf1g69j0qwql7hdak4yzpz14dv7n7w3-file-5.46' from 'https://cache.nixos.org'...
copying path '/nix/store/jrm5bgxc4w96d43mqag72p2pr5nc8h3j-xz-5.6.3-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/vvqi8n8awklfv97y6k4jxsg0w8h1970v-bash-interactive-5.2p37' from 'https://cache.nixos.org'...
copying path '/nix/store/026cffnsjbcd4digfmwsd71q05bjmr1w-abseil-cpp-20240722.1' from 'https://cache.nixos.org'...
copying path '/nix/store/262cihc8b77953r05p353h9xd7axjrbz-coreutils-9.5' from 'https://cache.nixos.org'...
copying path '/nix/store/x5k7anh2zz9vbdicl0mbxyjd1kw4a8j4-gcc-14-20241116' from 'https://cache.nixos.org'...
copying path '/nix/store/rfm2viz8cpyahnmraaayhmki7v9767gg-python3-3.12.8' from 'https://cache.nixos.org'...
copying path '/nix/store/sqqa2hz569dcdv34y2c96gxzldpalp5q-binutils-2.43.1' from 'https://cache.nixos.org'...
copying path '/nix/store/xga9d3fliljwqfa32w1hw3m3nzwvyjbf-diffutils-3.10' from 'https://cache.nixos.org'...
copying path '/nix/store/6jrakv7db5kri4dr1mk3ahc193d572si-findutils-4.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5pr2vhcwh7yil2rgnbp02mvnlrhi3g80-perl-5.40.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mfzhbwmg14g4acrzmp9r34jcp3amahhd-protobuf-29.3' from 'https://cache.nixos.org'...
copying path '/nix/store/i651xnmxk0bnknr30gg8cxcl4iyadbdl-ensure-newer-sources-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/sijhqjxazvakjz7riifb37mvd7znk1kb-python-namespaces-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/xsysfxv30rdcv9mk2p66prcycjwqaznm-stdenv-linux' from 'https://cache.nixos.org'...
building '/nix/store/qjqvh9fxcf9aw69ll0lz0yvph7mhnazg-builder.pl.drv'...
copying path '/nix/store/nfpnf2pkrm0c1ys2kbv8l2wa1ira7f94-binutils-wrapper-2.43.1' from 'https://cache.nixos.org'...
copying path '/nix/store/84385pb94fsjqblbj31902b8q8rl8nac-python-catch-conflicts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/ypmz9xx06zqz9169fs9gsy0lrbnq6jzj-python-imports-check-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/ym1zkaqvp55jhm9g7zl70f2cz0693z0w-python3.12-annotated-types-0.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ga4ys810rdjq3p1szrrvx1hc07lc342n-python3.12-asn1crypto-1.5.1-unstable-2023-11-03' from 'https://cache.nixos.org'...
copying path '/nix/store/jd9imzdw90zi1336qih77hndsk53614c-python3.12-attrs-24.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ql3y13ag65qg0ay0iv12rnjf4yiyc7w3-python3.12-babel-2.16.0' from 'https://cache.nixos.org'...
copying path '/nix/store/dam3pzap58ia8i2wyvh3dbjs8f82cva8-python3.12-charset-normalizer-3.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/y3c90fqgny4qg42h8q09xljilyj6jclj-python3.12-certifi-2024.12.14' from 'https://cache.nixos.org'...
copying path '/nix/store/1sr0vsfgq2m5qw24chv65kbk9vql3gs9-python3.12-daff-1.3.46' from 'https://cache.nixos.org'...
copying path '/nix/store/csrf2kzg2rr5vrabwk9dxgilv66ip415-python3.12-dbt-extractor-0.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/jvvlxabc3dkf9ji4bvh6z73c75ysshpj-python3.12-future-1.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/lcp1frxix0wl50fhj5c6a1b7vwc2zwad-python3.12-colorama-0.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/mldr370q7vjjy6h2a02n5z4prdghm9kf-python3.12-click-8.1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/pvwq152a7m0yjsd0kys3w6g2jxrc58ld-python3.12-filelock-3.16.1' from 'https://cache.nixos.org'...
copying path '/nix/store/9r0rh63q930h2dwsniygjx7xd630jjz1-python3.12-idna-3.10' from 'https://cache.nixos.org'...
copying path '/nix/store/lbf6kl3c8316vmxjrxa6xxf84w9x51g8-python3.12-iniconfig-2.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4qkdk4m3icakv97a9r7wk0yg8cpv8h0q-python3.12-installer-0.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/7hrvch7p8ab20hlr40w4z86m4fy4xx4w-python3.12-isodate-0.7.2' from 'https://cache.nixos.org'...
copying path '/nix/store/1div7xpbnlqaxmpbmml6c8v17mramhh7-python3.12-jaraco-context-6.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/sfc9lg3r5n0k1m17asgs29cfj1i1yd1h-python3.12-jeepney-0.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/03xfk6c5g5kw1pw2zljfbrzkqyi4bv03-python3.12-logbook-1.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/jhvcihvayd6kd4qknfs4261229w9d7kz-python3.12-markupsafe-3.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/8kz5bs53wwy6c8kwzbycl4xf7dsy58gn-python3.12-msgpack-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/dkk1ya7p0mnri8wfcsw3rn3l106bsb8g-python3.12-networkx-3.4.2' from 'https://cache.nixos.org'...
copying path '/nix/store/85il3b96z1kwjzwmawgw8k22hxrs6866-python3.12-orderly-set-5.2.2' from 'https://cache.nixos.org'...
copying path '/nix/store/jhrwm6z4ia9fvj2sq56xkg78nxhznnif-python3.12-orjson-3.10.15' from 'https://cache.nixos.org'...
copying path '/nix/store/a6gjq7qlwmyp3crvxay443r321wvvwms-python3.12-packaging-24.2' from 'https://cache.nixos.org'...
copying path '/nix/store/9ww5qhxqvjamr8a0wry3plnw7ghx344c-python3.12-pathspec-0.12.1' from 'https://cache.nixos.org'...
copying path '/nix/store/3cp38raq2rxn8w9s2mfh2h2p6zr6bzrl-python3.12-platformdirs-4.3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/dwqhxa2fc9mjb4h0743hd2iw0f5l74n2-python3.12-pluggy-1.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/d2dav11c36x63q4h9piglq73nmn4jnff-python3.12-protobuf-5.29.3' from 'https://cache.nixos.org'...
copying path '/nix/store/78rjq9sp1g5r77ka5154vvy4yiaah12j-python3.12-pycparser-2.22' from 'https://cache.nixos.org'...
copying path '/nix/store/fy09zp8phvcf4b5dwl8kvl5vfib67fpk-python3.12-parsedatetime-2.6' from 'https://cache.nixos.org'...
copying path '/nix/store/9crmj5bz7ibla5p3npkz7mxyfb8n5h10-pypa-install-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/icqfqn6cd7bp8w9fb23xdd45jfgva4kg-python3.12-jinja2-3.1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/i0xgxz2w5ikbmbp4hd614s9gnw8yp2yh-python3.12-pyjwt-2.10.1' from 'https://cache.nixos.org'...
copying path '/nix/store/5in0vgqnn8w1yyf2m6vgdvl6x5aglbzv-python3.12-pyproject-hooks-1.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/yg4g47n58ig6qr7m6ggsf8nn8jyp21wn-python3.12-pytimeparse-1.1.8' from 'https://cache.nixos.org'...
copying path '/nix/store/9f43dwwzz180g8cz029kb7zsx508x2xf-python3.12-pytz-2024.2' from 'https://cache.nixos.org'...
copying path '/nix/store/daqca5aqp9cg1pdb551lyancrkxi78zx-python3.12-pyyaml-6.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/v9sxscramnhaa8y5racii689gczpa1b6-python3.12-rpds-py-0.22.3' from 'https://cache.nixos.org'...
copying path '/nix/store/whsp3a0iimj8czmrdkz68qhc818ww3l9-python3.12-setuptools-75.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/v0jy196x7mmalg7i4ww2yks01vqsvwvb-python3.12-six-1.17.0' from 'https://cache.nixos.org'...
copying path '/nix/store/rldzyap5ksb5x0v3gddm5pzvv730scmf-python-runtime-deps-check-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/838xm404h9nn65k573zrxbqn31qg1676-python3.12-deepdiff-8.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/3l7295yh5jky1c9scxma8wjp7gccnsqb-python3.12-build-1.2.2.post1' from 'https://cache.nixos.org'...
copying path '/nix/store/6apj7rdwlb83b1mm2fq0qsgq4hkcxarx-python3.12-pytest-8.3.4' from 'https://cache.nixos.org'...
copying path '/nix/store/xxgljkgbj67irzfq3iydab7591a72l60-python3.12-sortedcontainers-2.4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/lmvwgkj18xbyx5pj9nsycj31kmjkna57-python3.12-sqlparse-0.5.3' from 'https://cache.nixos.org'...
copying path '/nix/store/wg6c5n7hrq3vf32f52a5wfhhk6gfkmva-python3.12-cffi-1.17.1' from 'https://cache.nixos.org'...
copying path '/nix/store/kwljj6hgfzy1yhhwqngyz5dhjrd8y04j-python3.12-text-unidecode-1.3' from 'https://cache.nixos.org'...
copying path '/nix/store/4qvi732y1jlg29wwg1vsvgk21qndr8iq-python3.12-leather-0.4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vz3jz8hssjv4cbizdx003d4550f7jwqj-python3.12-more-itertools-10.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/n3c9gkvqbfsh6bwwcdy58yjfkcicd4pv-python3.12-python-dateutil-2.9.0.post0' from 'https://cache.nixos.org'...
copying path '/nix/store/2jivkchkx22gjqwgcmj3kcq7xsfx2wir-python3.12-toml-0.10.2' from 'https://cache.nixos.org'...
copying path '/nix/store/p0mcs90dcy6wx3ba7dym625195cv9d7z-python3.12-tomlkit-0.13.2' from 'https://cache.nixos.org'...
copying path '/nix/store/ll37ciymr9r8gxl0ans73s2nic59ys44-python3.12-types-urllib3-1.26.25.14' from 'https://cache.nixos.org'...
copying path '/nix/store/0byg9lwf3gw2gb7fs7pj7hx0hxh1cgmi-python3.12-typing-extensions-4.12.2' from 'https://cache.nixos.org'...
copying path '/nix/store/wvx5kdi0vpy01pyhv7jjc18hvvx7g40l-python3.12-urllib3-2.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/rm7c34wyswxcg0dzl4fdn9p08l7hxbp3-python3.12-wheel-0.45.1' from 'https://cache.nixos.org'...
copying path '/nix/store/rhzf79xx7qa7wj71ciyrw86s7vkfh60q-python3.12-python-slugify-8.0.4' from 'https://cache.nixos.org'...
copying path '/nix/store/9xbr2b6z5jym7wzm52kn6h2zkwl0fkfk-python3.12-zipp-3.21.0' from 'https://cache.nixos.org'...
copying path '/nix/store/hviqvy43jp0ldcqa8by1cd5wycw9s0g5-wrap-python-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/qa2k7accx4yd8770qr6qzfbxsq0f3k8d-python3.12-jaraco-classes-3.4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mb72qw4hqcp5lx0gnxbidzjj7aabpz40-python3.12-jaraco-functools-4.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/dwc7hm7lm0xcfk4fjdjzm44nn7qqqf6l-python3.12-brotlicffi-1.1.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/v4f0sla9xwgh94jclfrfib17z4ap2ip3-python3.12-cryptography-44.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/r2b4pz2yzr5xxcbw5jr82ih6pcagwfnf-python3.12-pydantic-core-2.27.2' from 'https://cache.nixos.org'...
copying path '/nix/store/nm4yk7ya0wi6ajbk3xivz1n7brhbs7qf-python3.12-importlib-metadata-8.5.0' from 'https://cache.nixos.org'...
copying path '/nix/store/sp71knplz8gxgygbzxsmjrly2qkqnksq-python3.12-mashumaro-3.15' from 'https://cache.nixos.org'...
copying path '/nix/store/hrfldkdkhlpzaaf2w8adzhlhssnrp63i-python3.12-referencing-0.36.1' from 'https://cache.nixos.org'...
copying path '/nix/store/yzl9gax02lh7mgls3l2x1k42b8z0m0ly-pypa-build-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/xqfyf5hkkqv54y9m0z95sqdy1g0p62f3-python3.12-dateutils-0.6.12' from 'https://cache.nixos.org'...
copying path '/nix/store/d3641jbp1hhi8nwc7cbv3baibfl8hh8b-python3.12-requests-2.32.3' from 'https://cache.nixos.org'...
copying path '/nix/store/6xhfvivdhwik0h9jdgxd0wjdbq5vl542-python3.12-types-requests-2.32.0.20241016' from 'https://cache.nixos.org'...
copying path '/nix/store/ggh2ppkk6xw0q1p9x5d64yf4f11zn149-pytest-check-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/wc4zyzymhh6kkc07dkl2rvcjqj09i6zn-python3.12-jsonschema-specifications-2024.10.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ljf8gzh2bn5pw07csscl3qi2jixzjgmc-python3.12-agate-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/g60y9c6swzclhyvw00w98a0x14qz5453-python3.12-jsonschema-4.23.0' from 'https://cache.nixos.org'...
copying path '/nix/store/yaxzjy1c896z88a23njgzs12ars4zmg7-python3.12-snowplow-tracker-1.0.4' from 'https://cache.nixos.org'...
copying path '/nix/store/ikspqjq6waq3y7klvl6gwvbjjpjdqhs7-python3.12-pydantic-2.10.5' from 'https://cache.nixos.org'...
copying path '/nix/store/b6lnmnnvhnc6qrdwcr63igg9xnw4bc87-python3.12-pyopenssl-24.3.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3mglcln1lj7bz13yhkpwpcdpdrmkrwi4-python3.12-secretstorage-3.3.3' from 'https://cache.nixos.org'...
copying path '/nix/store/iq8lhvb235rzy4q2clhn819p7kxrm22c-python3.12-dbt-common-1.14.0' from 'https://cache.nixos.org'...
copying path '/nix/store/basym2rmn2yms2w504icmx0cvv32jn5g-python3.12-snowflake-connector-python-3.13.2' from 'https://cache.nixos.org'...
copying path '/nix/store/g1xn4z844gy43pmj71p8l0ld2z69l9cf-python3.12-keyring-25.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/za57xzndp8hr9cb5riby926rhqsmdycj-python3.12-dbt-semantic-interfaces-0.8.1' from 'https://cache.nixos.org'...
copying path '/nix/store/kgcvhq71yxwb55zipwa9kfm7nsnkn7w5-python3.12-dbt-adapters-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4ahqsgckqjllysckvfzkjbrin84pax1s-python3.12-dbt-core-1.9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/pavcqvq7ycdbpal1mfjsscvgngzsg9sp-gcc-wrapper-14-20241116' from 'https://cache.nixos.org'...
copying path '/nix/store/jm5z9kppwmxnv8y47cw00i9skz0nqhjw-make-binary-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/apz6fmxvk7h8fd5qm4nlnf5xjd19n0zg-stdenv-linux' from 'https://cache.nixos.org'...
building '/nix/store/iylcvrcrmx6msqsvf4q5bcrpchr8v36k-python3.12-dbt-snowflake-1.9.0.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/9dq3926pjqfvi1w9s4ysbxxvh2f3anq5-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tox.ini"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
running egg_info
creating dbt_snowflake.egg-info
writing dbt_snowflake.egg-info/PKG-INFO
writing dependency_links to dbt_snowflake.egg-info/dependency_links.txt
writing requirements to dbt_snowflake.egg-info/requires.txt
writing top-level names to dbt_snowflake.egg-info/top_level.txt
writing manifest file 'dbt_snowflake.egg-info/SOURCES.txt'
reading manifest file 'dbt_snowflake.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching '*.md' under directory 'dbt/include'
adding license file 'LICENSE.md'
writing manifest file 'dbt_snowflake.egg-info/SOURCES.txt'
* Building wheel...
running bdist_wheel
running build
running build_py
creating build/lib/dbt
copying dbt/__init__.py -> build/lib/dbt
creating build/lib/dbt/adapters/snowflake
copying dbt/adapters/snowflake/__init__.py -> build/lib/dbt/adapters/snowflake
copying dbt/adapters/snowflake/__version__.py -> build/lib/dbt/adapters/snowflake
copying dbt/adapters/snowflake/auth.py -> build/lib/dbt/adapters/snowflake
copying dbt/adapters/snowflake/column.py -> build/lib/dbt/adapters/snowflake
copying dbt/adapters/snowflake/connections.py -> build/lib/dbt/adapters/snowflake
copying dbt/adapters/snowflake/impl.py -> build/lib/dbt/adapters/snowflake
copying dbt/adapters/snowflake/relation.py -> build/lib/dbt/adapters/snowflake
creating build/lib/dbt/adapters/snowflake/record
copying dbt/adapters/snowflake/record/__init__.py -> build/lib/dbt/adapters/snowflake/record
copying dbt/adapters/snowflake/record/handle.py -> build/lib/dbt/adapters/snowflake/record
creating build/lib/dbt/adapters/snowflake/relation_configs
copying dbt/adapters/snowflake/relation_configs/__init__.py -> build/lib/dbt/adapters/snowflake/relation_configs
copying dbt/adapters/snowflake/relation_configs/base.py -> build/lib/dbt/adapters/snowflake/relation_configs
copying dbt/adapters/snowflake/relation_configs/catalog.py -> build/lib/dbt/adapters/snowflake/relation_configs
copying dbt/adapters/snowflake/relation_configs/dynamic_table.py -> build/lib/dbt/adapters/snowflake/relation_configs
copying dbt/adapters/snowflake/relation_configs/formats.py -> build/lib/dbt/adapters/snowflake/relation_configs
copying dbt/adapters/snowflake/relation_configs/policies.py -> build/lib/dbt/adapters/snowflake/relation_configs
creating build/lib/dbt/adapters/snowflake/record/cursor
copying dbt/adapters/snowflake/record/cursor/cursor.py -> build/lib/dbt/adapters/snowflake/record/cursor
copying dbt/adapters/snowflake/record/cursor/sfqid.py -> build/lib/dbt/adapters/snowflake/record/cursor
copying dbt/adapters/snowflake/record/cursor/sqlstate.py -> build/lib/dbt/adapters/snowflake/record/cursor
creating build/lib/dbt/include/snowflake
copying dbt/include/snowflake/__init__.py -> build/lib/dbt/include/snowflake
running egg_info
writing dbt_snowflake.egg-info/PKG-INFO
writing dependency_links to dbt_snowflake.egg-info/dependency_links.txt
writing requirements to dbt_snowflake.egg-info/requires.txt
writing top-level names to dbt_snowflake.egg-info/top_level.txt
reading manifest file 'dbt_snowflake.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching '*.md' under directory 'dbt/include'
adding license file 'LICENSE.md'
writing manifest file 'dbt_snowflake.egg-info/SOURCES.txt'
copying dbt/include/snowflake/dbt_project.yml -> build/lib/dbt/include/snowflake
copying dbt/include/snowflake/profile_template.yml -> build/lib/dbt/include/snowflake
creating build/lib/dbt/include/snowflake/macros
copying dbt/include/snowflake/macros/adapters.sql -> build/lib/dbt/include/snowflake/macros
copying dbt/include/snowflake/macros/apply_grants.sql -> build/lib/dbt/include/snowflake/macros
copying dbt/include/snowflake/macros/catalog.sql -> build/lib/dbt/include/snowflake/macros
copying dbt/include/snowflake/macros/metadata.sql -> build/lib/dbt/include/snowflake/macros
creating build/lib/dbt/include/snowflake/macros/materializations
copying dbt/include/snowflake/macros/materializations/clone.sql -> build/lib/dbt/include/snowflake/macros/materializations
copying dbt/include/snowflake/macros/materializations/dynamic_table.sql -> build/lib/dbt/include/snowflake/macros/materializations
copying dbt/include/snowflake/macros/materializations/incremental.sql -> build/lib/dbt/include/snowflake/macros/materializations
copying dbt/include/snowflake/macros/materializations/merge.sql -> build/lib/dbt/include/snowflake/macros/materializations
copying dbt/include/snowflake/macros/materializations/seed.sql -> build/lib/dbt/include/snowflake/macros/materializations
copying dbt/include/snowflake/macros/materializations/snapshot.sql -> build/lib/dbt/include/snowflake/macros/materializations
copying dbt/include/snowflake/macros/materializations/table.sql -> build/lib/dbt/include/snowflake/macros/materializations
copying dbt/include/snowflake/macros/materializations/test.sql -> build/lib/dbt/include/snowflake/macros/materializations
copying dbt/include/snowflake/macros/materializations/view.sql -> build/lib/dbt/include/snowflake/macros/materializations
creating build/lib/dbt/include/snowflake/macros/relations
copying dbt/include/snowflake/macros/relations/create.sql -> build/lib/dbt/include/snowflake/macros/relations
copying dbt/include/snowflake/macros/relations/create_backup.sql -> build/lib/dbt/include/snowflake/macros/relations
copying dbt/include/snowflake/macros/relations/drop.sql -> build/lib/dbt/include/snowflake/macros/relations
copying dbt/include/snowflake/macros/relations/rename.sql -> build/lib/dbt/include/snowflake/macros/relations
copying dbt/include/snowflake/macros/relations/rename_intermediate.sql -> build/lib/dbt/include/snowflake/macros/relations
copying dbt/include/snowflake/macros/relations/replace.sql -> build/lib/dbt/include/snowflake/macros/relations
creating build/lib/dbt/include/snowflake/macros/utils
copying dbt/include/snowflake/macros/utils/array_construct.sql -> build/lib/dbt/include/snowflake/macros/utils
copying dbt/include/snowflake/macros/utils/bool_or.sql -> build/lib/dbt/include/snowflake/macros/utils
copying dbt/include/snowflake/macros/utils/cast.sql -> build/lib/dbt/include/snowflake/macros/utils
copying dbt/include/snowflake/macros/utils/escape_single_quotes.sql -> build/lib/dbt/include/snowflake/macros/utils
copying dbt/include/snowflake/macros/utils/optional.sql -> build/lib/dbt/include/snowflake/macros/utils
copying dbt/include/snowflake/macros/utils/right.sql -> build/lib/dbt/include/snowflake/macros/utils
copying dbt/include/snowflake/macros/utils/safe_cast.sql -> build/lib/dbt/include/snowflake/macros/utils
copying dbt/include/snowflake/macros/utils/timestamps.sql -> build/lib/dbt/include/snowflake/macros/utils
creating build/lib/dbt/include/snowflake/macros/relations/dynamic_table
copying dbt/include/snowflake/macros/relations/dynamic_table/alter.sql -> build/lib/dbt/include/snowflake/macros/relations/dynamic_table
copying dbt/include/snowflake/macros/relations/dynamic_table/create.sql -> build/lib/dbt/include/snowflake/macros/relations/dynamic_table
copying dbt/include/snowflake/macros/relations/dynamic_table/describe.sql -> build/lib/dbt/include/snowflake/macros/relations/dynamic_table
copying dbt/include/snowflake/macros/relations/dynamic_table/drop.sql -> build/lib/dbt/include/snowflake/macros/relations/dynamic_table
copying dbt/include/snowflake/macros/relations/dynamic_table/refresh.sql -> build/lib/dbt/include/snowflake/macros/relations/dynamic_table
copying dbt/include/snowflake/macros/relations/dynamic_table/replace.sql -> build/lib/dbt/include/snowflake/macros/relations/dynamic_table
creating build/lib/dbt/include/snowflake/macros/relations/table
copying dbt/include/snowflake/macros/relations/table/create.sql -> build/lib/dbt/include/snowflake/macros/relations/table
copying dbt/include/snowflake/macros/relations/table/drop.sql -> build/lib/dbt/include/snowflake/macros/relations/table
copying dbt/include/snowflake/macros/relations/table/rename.sql -> build/lib/dbt/include/snowflake/macros/relations/table
copying dbt/include/snowflake/macros/relations/table/replace.sql -> build/lib/dbt/include/snowflake/macros/relations/table
creating build/lib/dbt/include/snowflake/macros/relations/view
copying dbt/include/snowflake/macros/relations/view/create.sql -> build/lib/dbt/include/snowflake/macros/relations/view
copying dbt/include/snowflake/macros/relations/view/drop.sql -> build/lib/dbt/include/snowflake/macros/relations/view
copying dbt/include/snowflake/macros/relations/view/rename.sql -> build/lib/dbt/include/snowflake/macros/relations/view
copying dbt/include/snowflake/macros/relations/view/replace.sql -> build/lib/dbt/include/snowflake/macros/relations/view
installing to build/bdist.linux-aarch64/wheel
running install
running install_lib
creating build/bdist.linux-aarch64/wheel
creating build/bdist.linux-aarch64/wheel/dbt
copying build/lib/dbt/__init__.py -> build/bdist.linux-aarch64/wheel/./dbt
creating build/bdist.linux-aarch64/wheel/dbt/adapters
creating build/bdist.linux-aarch64/wheel/dbt/adapters/snowflake
copying build/lib/dbt/adapters/snowflake/__init__.py -> build/bdist.linux-aarch64/wheel/./dbt/adapters/snowflake
copying build/lib/dbt/adapters/snowflake/__version__.py -> build/bdist.linux-aarch64/wheel/./dbt/adapters/snowflake
copying build/lib/dbt/adapters/snowflake/auth.py -> build/bdist.linux-aarch64/wheel/./dbt/adapters/snowflake
copying build/lib/dbt/adapters/snowflake/column.py -> build/bdist.linux-aarch64/wheel/./dbt/adapters/snowflake
copying build/lib/dbt/adapters/snowflake/connections.py -> build/bdist.linux-aarch64/wheel/./dbt/adapters/snowflake
copying build/lib/dbt/adapters/snowflake/impl.py -> build/bdist.linux-aarch64/wheel/./dbt/adapters/snowflake
copying build/lib/dbt/adapters/snowflake/relation.py -> build/bdist.linux-aarch64/wheel/./dbt/adapters/snowflake
creating build/bdist.linux-aarch64/wheel/dbt/adapters/snowflake/record
copying build/lib/dbt/adapters/snowflake/record/__init__.py -> build/bdist.linux-aarch64/wheel/./dbt/adapters/snowflake/record
copying build/lib/dbt/adapters/snowflake/record/handle.py -> build/bdist.linux-aarch64/wheel/./dbt/adapters/snowflake/record
creating build/bdist.linux-aarch64/wheel/dbt/adapters/snowflake/record/cursor
copying build/lib/dbt/adapters/snowflake/record/cursor/cursor.py -> build/bdist.linux-aarch64/wheel/./dbt/adapters/snowflake/record/cursor
copying build/lib/dbt/adapters/snowflake/record/cursor/sfqid.py -> build/bdist.linux-aarch64/wheel/./dbt/adapters/snowflake/record/cursor
copying build/lib/dbt/adapters/snowflake/record/cursor/sqlstate.py -> build/bdist.linux-aarch64/wheel/./dbt/adapters/snowflake/record/cursor
creating build/bdist.linux-aarch64/wheel/dbt/adapters/snowflake/relation_configs
copying build/lib/dbt/adapters/snowflake/relation_configs/__init__.py -> build/bdist.linux-aarch64/wheel/./dbt/adapters/snowflake/relation_configs
copying build/lib/dbt/adapters/snowflake/relation_configs/base.py -> build/bdist.linux-aarch64/wheel/./dbt/adapters/snowflake/relation_configs
copying build/lib/dbt/adapters/snowflake/relation_configs/catalog.py -> build/bdist.linux-aarch64/wheel/./dbt/adapters/snowflake/relation_configs
copying build/lib/dbt/adapters/snowflake/relation_configs/dynamic_table.py -> build/bdist.linux-aarch64/wheel/./dbt/adapters/snowflake/relation_configs
copying build/lib/dbt/adapters/snowflake/relation_configs/formats.py -> build/bdist.linux-aarch64/wheel/./dbt/adapters/snowflake/relation_configs
copying build/lib/dbt/adapters/snowflake/relation_configs/policies.py -> build/bdist.linux-aarch64/wheel/./dbt/adapters/snowflake/relation_configs
creating build/bdist.linux-aarch64/wheel/dbt/include
creating build/bdist.linux-aarch64/wheel/dbt/include/snowflake
copying build/lib/dbt/include/snowflake/__init__.py -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake
copying build/lib/dbt/include/snowflake/dbt_project.yml -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake
copying build/lib/dbt/include/snowflake/profile_template.yml -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake
creating build/bdist.linux-aarch64/wheel/dbt/include/snowflake/macros
copying build/lib/dbt/include/snowflake/macros/adapters.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros
copying build/lib/dbt/include/snowflake/macros/apply_grants.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros
copying build/lib/dbt/include/snowflake/macros/catalog.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros
copying build/lib/dbt/include/snowflake/macros/metadata.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros
creating build/bdist.linux-aarch64/wheel/dbt/include/snowflake/macros/materializations
copying build/lib/dbt/include/snowflake/macros/materializations/clone.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/materializations
copying build/lib/dbt/include/snowflake/macros/materializations/dynamic_table.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/materializations
copying build/lib/dbt/include/snowflake/macros/materializations/incremental.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/materializations
copying build/lib/dbt/include/snowflake/macros/materializations/merge.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/materializations
copying build/lib/dbt/include/snowflake/macros/materializations/seed.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/materializations
copying build/lib/dbt/include/snowflake/macros/materializations/snapshot.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/materializations
copying build/lib/dbt/include/snowflake/macros/materializations/table.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/materializations
copying build/lib/dbt/include/snowflake/macros/materializations/test.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/materializations
copying build/lib/dbt/include/snowflake/macros/materializations/view.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/materializations
creating build/bdist.linux-aarch64/wheel/dbt/include/snowflake/macros/relations
copying build/lib/dbt/include/snowflake/macros/relations/create.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/relations
copying build/lib/dbt/include/snowflake/macros/relations/create_backup.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/relations
copying build/lib/dbt/include/snowflake/macros/relations/drop.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/relations
copying build/lib/dbt/include/snowflake/macros/relations/rename.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/relations
copying build/lib/dbt/include/snowflake/macros/relations/rename_intermediate.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/relations
copying build/lib/dbt/include/snowflake/macros/relations/replace.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/relations
creating build/bdist.linux-aarch64/wheel/dbt/include/snowflake/macros/relations/dynamic_table
copying build/lib/dbt/include/snowflake/macros/relations/dynamic_table/alter.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/relations/dynamic_table
copying build/lib/dbt/include/snowflake/macros/relations/dynamic_table/create.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/relations/dynamic_table
copying build/lib/dbt/include/snowflake/macros/relations/dynamic_table/describe.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/relations/dynamic_table
copying build/lib/dbt/include/snowflake/macros/relations/dynamic_table/drop.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/relations/dynamic_table
copying build/lib/dbt/include/snowflake/macros/relations/dynamic_table/refresh.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/relations/dynamic_table
copying build/lib/dbt/include/snowflake/macros/relations/dynamic_table/replace.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/relations/dynamic_table
creating build/bdist.linux-aarch64/wheel/dbt/include/snowflake/macros/relations/table
copying build/lib/dbt/include/snowflake/macros/relations/table/create.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/relations/table
copying build/lib/dbt/include/snowflake/macros/relations/table/drop.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/relations/table
copying build/lib/dbt/include/snowflake/macros/relations/table/rename.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/relations/table
copying build/lib/dbt/include/snowflake/macros/relations/table/replace.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/relations/table
creating build/bdist.linux-aarch64/wheel/dbt/include/snowflake/macros/relations/view
copying build/lib/dbt/include/snowflake/macros/relations/view/create.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/relations/view
copying build/lib/dbt/include/snowflake/macros/relations/view/drop.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/relations/view
copying build/lib/dbt/include/snowflake/macros/relations/view/rename.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/relations/view
copying build/lib/dbt/include/snowflake/macros/relations/view/replace.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/relations/view
creating build/bdist.linux-aarch64/wheel/dbt/include/snowflake/macros/utils
copying build/lib/dbt/include/snowflake/macros/utils/array_construct.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/utils
copying build/lib/dbt/include/snowflake/macros/utils/bool_or.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/utils
copying build/lib/dbt/include/snowflake/macros/utils/cast.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/utils
copying build/lib/dbt/include/snowflake/macros/utils/escape_single_quotes.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/utils
copying build/lib/dbt/include/snowflake/macros/utils/optional.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/utils
copying build/lib/dbt/include/snowflake/macros/utils/right.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/utils
copying build/lib/dbt/include/snowflake/macros/utils/safe_cast.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/utils
copying build/lib/dbt/include/snowflake/macros/utils/timestamps.sql -> build/bdist.linux-aarch64/wheel/./dbt/include/snowflake/macros/utils
running install_egg_info
Copying dbt_snowflake.egg-info to build/bdist.linux-aarch64/wheel/./dbt_snowflake-1.9.0-py3.12.egg-info
running install_scripts
creating build/bdist.linux-aarch64/wheel/dbt_snowflake-1.9.0.dist-info/WHEEL
creating '/tmp/nix-build-python3.12-dbt-snowflake-1.9.0.drv-0/source/dist/.tmp-tx2ypa1e/dbt_snowflake-1.9.0-py3-none-any.whl' and adding 'build/bdist.linux-aarch64/wheel' to it
adding 'dbt/__init__.py'
adding 'dbt/adapters/snowflake/__init__.py'
adding 'dbt/adapters/snowflake/__version__.py'
adding 'dbt/adapters/snowflake/auth.py'
adding 'dbt/adapters/snowflake/column.py'
adding 'dbt/adapters/snowflake/connections.py'
adding 'dbt/adapters/snowflake/impl.py'
adding 'dbt/adapters/snowflake/relation.py'
adding 'dbt/adapters/snowflake/record/__init__.py'
adding 'dbt/adapters/snowflake/record/handle.py'
adding 'dbt/adapters/snowflake/record/cursor/cursor.py'
adding 'dbt/adapters/snowflake/record/cursor/sfqid.py'
adding 'dbt/adapters/snowflake/record/cursor/sqlstate.py'
adding 'dbt/adapters/snowflake/relation_configs/__init__.py'
adding 'dbt/adapters/snowflake/relation_configs/base.py'
adding 'dbt/adapters/snowflake/relation_configs/catalog.py'
adding 'dbt/adapters/snowflake/relation_configs/dynamic_table.py'
adding 'dbt/adapters/snowflake/relation_configs/formats.py'
adding 'dbt/adapters/snowflake/relation_configs/policies.py'
adding 'dbt/include/snowflake/__init__.py'
adding 'dbt/include/snowflake/dbt_project.yml'
adding 'dbt/include/snowflake/profile_template.yml'
adding 'dbt/include/snowflake/macros/adapters.sql'
adding 'dbt/include/snowflake/macros/apply_grants.sql'
adding 'dbt/include/snowflake/macros/catalog.sql'
adding 'dbt/include/snowflake/macros/metadata.sql'
adding 'dbt/include/snowflake/macros/materializations/clone.sql'
adding 'dbt/include/snowflake/macros/materializations/dynamic_table.sql'
adding 'dbt/include/snowflake/macros/materializations/incremental.sql'
adding 'dbt/include/snowflake/macros/materializations/merge.sql'
adding 'dbt/include/snowflake/macros/materializations/seed.sql'
adding 'dbt/include/snowflake/macros/materializations/snapshot.sql'
adding 'dbt/include/snowflake/macros/materializations/table.sql'
adding 'dbt/include/snowflake/macros/materializations/test.sql'
adding 'dbt/include/snowflake/macros/materializations/view.sql'
adding 'dbt/include/snowflake/macros/relations/create.sql'
adding 'dbt/include/snowflake/macros/relations/create_backup.sql'
adding 'dbt/include/snowflake/macros/relations/drop.sql'
adding 'dbt/include/snowflake/macros/relations/rename.sql'
adding 'dbt/include/snowflake/macros/relations/rename_intermediate.sql'
adding 'dbt/include/snowflake/macros/relations/replace.sql'
adding 'dbt/include/snowflake/macros/relations/dynamic_table/alter.sql'
adding 'dbt/include/snowflake/macros/relations/dynamic_table/create.sql'
adding 'dbt/include/snowflake/macros/relations/dynamic_table/describe.sql'
adding 'dbt/include/snowflake/macros/relations/dynamic_table/drop.sql'
adding 'dbt/include/snowflake/macros/relations/dynamic_table/refresh.sql'
adding 'dbt/include/snowflake/macros/relations/dynamic_table/replace.sql'
adding 'dbt/include/snowflake/macros/relations/table/create.sql'
adding 'dbt/include/snowflake/macros/relations/table/drop.sql'
adding 'dbt/include/snowflake/macros/relations/table/rename.sql'
adding 'dbt/include/snowflake/macros/relations/table/replace.sql'
adding 'dbt/include/snowflake/macros/relations/view/create.sql'
adding 'dbt/include/snowflake/macros/relations/view/drop.sql'
adding 'dbt/include/snowflake/macros/relations/view/rename.sql'
adding 'dbt/include/snowflake/macros/relations/view/replace.sql'
adding 'dbt/include/snowflake/macros/utils/array_construct.sql'
adding 'dbt/include/snowflake/macros/utils/bool_or.sql'
adding 'dbt/include/snowflake/macros/utils/cast.sql'
adding 'dbt/include/snowflake/macros/utils/escape_single_quotes.sql'
adding 'dbt/include/snowflake/macros/utils/optional.sql'
adding 'dbt/include/snowflake/macros/utils/right.sql'
adding 'dbt/include/snowflake/macros/utils/safe_cast.sql'
adding 'dbt/include/snowflake/macros/utils/timestamps.sql'
adding 'dbt_snowflake-1.9.0.dist-info/LICENSE.md'
adding 'dbt_snowflake-1.9.0.dist-info/METADATA'
adding 'dbt_snowflake-1.9.0.dist-info/WHEEL'
adding 'dbt_snowflake-1.9.0.dist-info/top_level.txt'
adding 'dbt_snowflake-1.9.0.dist-info/RECORD'
removing build/bdist.linux-aarch64/wheel
Successfully built dbt_snowflake-1.9.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for dbt_snowflake-1.9.0-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed dbt_snowflake-1.9.0-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/62qhyknm853blw45jfzkkpksjjrxh1p2-python3.12-dbt-snowflake-1.9.0
checking for references to /tmp/nix-build-python3.12-dbt-snowflake-1.9.0.drv-0/ in /nix/store/62qhyknm853blw45jfzkkpksjjrxh1p2-python3.12-dbt-snowflake-1.9.0...
patching script interpreter paths in /nix/store/62qhyknm853blw45jfzkkpksjjrxh1p2-python3.12-dbt-snowflake-1.9.0
stripping (with command strip and flags -S -p) in  /nix/store/62qhyknm853blw45jfzkkpksjjrxh1p2-python3.12-dbt-snowflake-1.9.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/kgajgd6h5fk1z0rjzglqv96w3rgg8hls-python3.12-dbt-snowflake-1.9.0-dist
checking for references to /tmp/nix-build-python3.12-dbt-snowflake-1.9.0.drv-0/ in /nix/store/kgajgd6h5fk1z0rjzglqv96w3rgg8hls-python3.12-dbt-snowflake-1.9.0-dist...
patching script interpreter paths in /nix/store/kgajgd6h5fk1z0rjzglqv96w3rgg8hls-python3.12-dbt-snowflake-1.9.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: dbt.adapters.snowflake
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/rfm2viz8cpyahnmraaayhmki7v9767gg-python3-3.12.8/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/62qhyknm853blw45jfzkkpksjjrxh1p2-python3.12-dbt-snowflake-1.9.0/lib/python3.12/site-packages/dbt/adapters/snowflake/__init__.py", line 5, in <module>
    from dbt.adapters.snowflake.impl import SnowflakeAdapter
  File "/nix/store/62qhyknm853blw45jfzkkpksjjrxh1p2-python3.12-dbt-snowflake-1.9.0/lib/python3.12/site-packages/dbt/adapters/snowflake/impl.py", line 59, in <module>
    class SnowflakeAdapter(SQLAdapter):
  File "/nix/store/62qhyknm853blw45jfzkkpksjjrxh1p2-python3.12-dbt-snowflake-1.9.0/lib/python3.12/site-packages/dbt/adapters/snowflake/impl.py", line 80, in SnowflakeAdapter
    Capability.MicrobatchConcurrency: CapabilitySupport(support=Support.Full),
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: type object 'Capability' has no attribute 'MicrobatchConcurrency'
error: builder for '/nix/store/iylcvrcrmx6msqsvf4q5bcrpchr8v36k-python3.12-dbt-snowflake-1.9.0.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/zklml4g7c37s0np5khm3ljy6pwizv3wk-python3-3.12.8-env.drv' failed to build
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.5-orbstack-00287-gf8da5d508983`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.26.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/xa7nnc0lnsiy0izfjw17kmldhvxdsyah-nixpkgs/nixpkgs`

### Notify maintainers

@tjni
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383206

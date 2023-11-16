From: "roelvogel" <roelvogel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Docker image scanning issue on Mac OS
Date: Thu, 16 Nov 2023 13:11:32 +0000
Message-ID: <267888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267888
X-GitHub-Login: roelvogel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm running into an error when trying to run a CASA scan using docker. I'm running it on an M1 mac with macOS Sanoma 14.1.1.

### Steps To Reproduce
II run the following command to scan my Android app:
```console
docker run ghcr.io/fluidattacks/makes/arm64 m gitlab:fluidattacks/universe@trunk /skims scan ./fluid-config.yaml
```

This is the output I get:

```console
                                    🦄 Makes                                    
                                  v23.07-linux                                  

───────────────── Fetching gitlab:fluidattacks/universe@trunk ──────────────────

Initialized empty Git repository in /tmp/makes-4habojs3/.git/
From gitlab:fluidattacks/universe@trunk
From https://gitlab.com/fluidattacks/universe
 * [new branch]        trunk      -> trunk
Switched to branch 'trunk'

──────────────────────── Building project configuration ────────────────────────

copying path '/nix/store/c643sha3d4s7lz1m9la7p8ir2js1k846-glibc-locales-2.37-8' from 'https://cache.nixos.org'...
copying path '/nix/store/a53zs80y05bxg89m04i0vhp0ql6pgcyb-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/440qzgd3798c0hji75j7c05x2a6ibidz-curl-8.0.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/a6i0pb9z5008drpp3w2fhjhkac9bfr29-gnu-config-2021-01-25' from 'https://cache.nixos.org'...
copying path '/nix/store/8zf0sw44zcz7w8il2gff96ivkr9akq34-nghttp2-1.51.0' from 'https://cache.nixos.org'...
copying path '/nix/store/zkkp18f7h9ybd9ys7d5m19y72v24xqjw-nghttp2-1.51.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/qv951z365dxmw08v138xlgmwasdpl38v-gcc-12.2.0-libgcc' from 'https://cache.nixos.org'...
copying path '/nix/store/r56j16qb7zc7wvk8a1rbbhrpxjywwphx-xgcc-12.2.0-libgcc' from 'https://cache.nixos.org'...
copying path '/nix/store/iny8xbaqayc2vj1pngi0hd294zj26mpg-libunistring-1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/lykbrlaw2i404wyl77z9zry5yl50k2wv-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/78f7glgdh8hxj9fbbard5y7p8w81byrz-libidn2-2.3.4' from 'https://cache.nixos.org'...
copying path '/nix/store/jxjy8r4k8pf7v0hasi37qgva9va81kj2-glibc-2.37-8' from 'https://cache.nixos.org'...
copying path '/nix/store/fy1vp1jq9cq4zra3fah7ffgrxky40iix-attr-2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/nhygyryv8cdfg0khv7bs0xl5zixpbg4j-bash-5.2-p15' from 'https://cache.nixos.org'...
copying path '/nix/store/d3k1ms1i20ixjlzi6m4vfhnnglp7g6w0-ed-1.19' from 'https://cache.nixos.org'...
copying path '/nix/store/07li281axjp0h747aiiwlgkr8cymf0al-bzip2-1.0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/j00y4h97bd0c65j80x630vxiryfyrdss-gawk-5.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/9n5mwqyk91x52rrb4klhjdzakd8h0dvy-gcc-12.2.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/4ik1fkzgivhgdh5l5gf8lr3f6jslj1xh-keyutils-1.6.3-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/brx4kmndj1mc3ymcfhfpk4rwm4dxjj2z-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/w757fqfma43sn9is26x1qb6v1q7wqbiz-nghttp2-1.51.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/r283qzqhcllp0m998bpw41lmxgyvvnwz-libxcrypt-4.4.33' from 'https://cache.nixos.org'...
copying path '/nix/store/79ry35qabzjj9qzk723mcmrwiybs1rwn-gnused-4.9' from 'https://cache.nixos.org'...
copying path '/nix/store/0zld3p1cb2p0xvaxn1nnims32dz4xnpk-openssl-3.0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/r3jaw3w74v6sq4sp847wy34qqr8ajmcv-patch-2.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/nkw4jyql685xn3flczrjmm68cy3g038d-nghttp2-1.51.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/78ca9av5nscnvq8hwn3birhsi6a4n6wg-bzip2-1.0.8-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/kkniyy2naj3dk86jhvi460p1118mw1is-pcre-8.45' from 'https://cache.nixos.org'...
copying path '/nix/store/d0yi74caj4bkhx5h137qinz0v8v13s1p-xz-5.4.2' from 'https://cache.nixos.org'...
copying path '/nix/store/d0wlrsbjr0d9vwq3i0c09lryzimp368l-acl-2.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/pxvnjikmsxb2z22v6dvdxnh95f1vi2mh-zlib-1.2.13' from 'https://cache.nixos.org'...
copying path '/nix/store/31bv4yvjd1jydz8h1dz8clm18mqlx4b9-gzip-1.12' from 'https://cache.nixos.org'...
copying path '/nix/store/yaywhy37wsw2mapinm3m9zw6h8a9f165-libkrb5-1.20.1' from 'https://cache.nixos.org'...
copying path '/nix/store/lsj24xc7ab5nc52crirs9xg4g66gmpnf-unzip-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/a3rl4qzz6b3s3h76n45y3qs1ccfn8nc2-gmp-with-cxx-6.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/g8bi6w291ddsxjrwda5l6x16m4026jqy-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9hji4xqd9ybgn1y7chcgpy6lbpyfcg7p-gnugrep-3.7' from 'https://cache.nixos.org'...
copying path '/nix/store/nzixjw8g328nj9hfi3aib0ip47y1hzd4-gnutar-1.34' from 'https://cache.nixos.org'...
copying path '/nix/store/n6nax49wp20hlc6skffgh9ivsiv0d3fk-xz-5.4.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/jicyws10hdb2vq8dk0wj0rla1asnfnbs-file-5.44' from 'https://cache.nixos.org'...
copying path '/nix/store/qgs996jk9zl9bzrlgx22a5pw569iivld-zlib-1.2.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gza2rkd7wd708nzc4kzln43caaqwalb3-libssh2-1.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/kasx6lq2ql09p4lylh79l7g2zbnimall-libkrb5-1.20.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/79rlggsm7h3b506cdb4803zxk5nm74pm-coreutils-9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/2lyjzjcwy1c0z3krc39n3n7qj7msz1ga-curl-8.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/l66s4ypi1qk87mhfhc71m7hniw4pqrda-libssh2-1.10.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/sai66yfr7wzdjmh4b171pk9jirnslsqa-diffutils-3.9' from 'https://cache.nixos.org'...
copying path '/nix/store/r95cz2g8bcmk9zdrdpibr13bkivqivh4-findutils-4.9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/dx5n9qn8qqqkxb1sa9gm3v9njdshn299-perl-5.36.0' from 'https://cache.nixos.org'...
copying path '/nix/store/593zhdhk7g76jqlc1ij7yn3p7kg8gfaf-curl-8.0.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/injvzax66qpzwc6samdkwwn04ga4miyl-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/71cr8c7smyiy8bcpla99hz8i2ppkm9wi-openssl-3.0.8-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/l0c2vsqjsj8nnaqfmpg5qx1hz4cynvab-openssl-3.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/kzm46zzk5di1phng5dpp2vlcp1hf2nl9-curl-8.0.1-dev' from 'https://cache.nixos.org'...
error:
       … while evaluating the attribute 'envAll' of the derivation 'config.json'

       at /nix/store/12k7q5jvavr6gcabx2dlnfaksvvjqrpy-source/src/args/make-derivation/default.nix:92:7:

           91|       builder = "${__nixpkgs__.bash}/bin/bash";
           92|       name = toDerivationName name;
             |       ^
           93|       outputs = ["out"];

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling anonymous lambda

       at /nix/store/12k7q5jvavr6gcabx2dlnfaksvvjqrpy-source/src/args/make-derivation/default.nix:27:9:

           26|     builtins.mapAttrs
           27|     (k: v: (
             |         ^
           28|       if (hasPrefix "__" k) || (hasPrefix "env" k)

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling 'g'

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/attrsets.nix:595:19:

          594|           g =
          595|             name: value:
             |                   ^
          596|             if isAttrs value && cond value

       … while evaluating call site

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/attrsets.nix:598:20:

          597|               then recurse (path ++ [name]) value
          598|               else f (path ++ [name]) value;
             |                    ^
          599|         in mapAttrs g;

       … while calling anonymous lambda

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:274:72:

          273|           # For definitions that have an associated option
          274|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          275|

       … while evaluating the attribute 'value'

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:756:9:

          755|     in warnDeprecation opt //
          756|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          757|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `config':

       … while evaluating the attribute 'mergedValue'

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:791:5:

          790|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          791|     mergedValue =
             |     ^
          792|       if isDefined then

       … while evaluating call site

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:793:59:

          792|       if isDefined then
          793|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |                                                           ^
          794|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … while calling 'merge'

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/types.nix:521:20:

          520|       check = isAttrs;
          521|       merge = loc: defs:
             |                    ^
          522|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:

       … while evaluating call site

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/types.nix:522:35:

          521|       merge = loc: defs:
          522|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                   ^
          523|             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue

       … while calling 'filterAttrs'

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/attrsets.nix:305:5:

          304|     # The attribute set to filter
          305|     set:
             |     ^
          306|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));

       … while evaluating call site

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/attrsets.nix:306:18:

          305|     set:
          306|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));
             |                  ^
          307|

       … while calling anonymous lambda

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/attrsets.nix:306:29:

          305|     set:
          306|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));
             |                             ^
          307|

       … while evaluating call site

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/attrsets.nix:306:62:

          305|     set:
          306|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));
             |                                                              ^
          307|

       … while calling anonymous lambda

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/types.nix:522:51:

          521|       merge = loc: defs:
          522|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                                   ^
          523|             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling anonymous lambda

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/types.nix:522:86:

          521|       merge = loc: defs:
          522|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                                                                      ^
          523|             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue

       … while evaluating the attribute 'optionalValue'

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:803:5:

          802|
          803|     optionalValue =
             |     ^
          804|       if isDefined then { value = mergedValue; }

       … while evaluating the attribute 'values'

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:785:9:

          784|       in {
          785|         values = defs''';
             |         ^
          786|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:884:7:

          883|     in {
          884|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          885|       inherit highestPrio;

       … while evaluating call site

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:771:17:

          770|         # Process mkMerge and mkIf properties.
          771|         defs' = concatMap (m:
             |                 ^
          772|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling anonymous lambda

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:771:28:

          770|         # Process mkMerge and mkIf properties.
          771|         defs' = concatMap (m:
             |                            ^
          772|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/12k7q5jvavr6gcabx2dlnfaksvvjqrpy-source/src/evaluator/modules/default.nix':

       … while evaluating call site

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:772:137:

          771|         defs' = concatMap (m:
          772|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          773|         ) defs;

       … while calling 'dischargeProperties'

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:843:25:

          842|   */
          843|   dischargeProperties = def:
             |                         ^
          844|     if def._type or "" == "merge" then

       … while evaluating the attribute 'value'

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/types.nix:526:60:

          525|           # Push down position info.
          526|           (map (def: mapAttrs (n: v: { inherit (def) file; value = v; }) def.value) defs)));
             |                                                            ^
          527|       emptyValue = { value = {}; };

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling 'g'

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/attrsets.nix:595:19:

          594|           g =
          595|             name: value:
             |                   ^
          596|             if isAttrs value && cond value

       … while evaluating call site

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/attrsets.nix:598:20:

          597|               then recurse (path ++ [name]) value
          598|               else f (path ++ [name]) value;
             |                    ^
          599|         in mapAttrs g;

       … while calling anonymous lambda

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:274:72:

          273|           # For definitions that have an associated option
          274|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          275|

       … while evaluating the attribute 'value'

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:756:9:

          755|     in warnDeprecation opt //
          756|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          757|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `outputs':

       … while evaluating the attribute 'mergedValue'

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:791:5:

          790|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          791|     mergedValue =
             |     ^
          792|       if isDefined then

       … while evaluating the attribute 'values'

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:785:9:

          784|       in {
          785|         values = defs''';
             |         ^
          786|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:884:7:

          883|     in {
          884|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          885|       inherit highestPrio;

       … while evaluating call site

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:771:17:

          770|         # Process mkMerge and mkIf properties.
          771|         defs' = concatMap (m:
             |                 ^
          772|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling anonymous lambda

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:771:28:

          770|         # Process mkMerge and mkIf properties.
          771|         defs' = concatMap (m:
             |                            ^
          772|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/12k7q5jvavr6gcabx2dlnfaksvvjqrpy-source/src/evaluator/modules/default.nix':

       … while evaluating call site

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:772:137:

          771|         defs' = concatMap (m:
          772|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          773|         ) defs;

       … while calling 'dischargeProperties'

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:843:25:

          842|   */
          843|   dischargeProperties = def:
             |                         ^
          844|     if def._type or "" == "merge" then

       … while evaluating the attribute 'value'

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:596:44:

          595|       defnsByName' = byName "config" (module: value:
          596|           [{ inherit (module) file; inherit value; }]
             |                                            ^
          597|         ) configs;

       … while evaluating call site

       at /nix/store/12k7q5jvavr6gcabx2dlnfaksvvjqrpy-source/src/evaluator/modules/compute-on-aws-batch/default.nix:96:15:

           95|   config = {
           96|     outputs = __toModuleOutputs__ makeOutput config.computeOnAwsBatch;
             |               ^
           97|   };

       … while calling anonymous lambda

       at /nix/store/12k7q5jvavr6gcabx2dlnfaksvvjqrpy-source/src/args/to-module-outputs/default.nix:6:16:

            5|   ...
            6| }: makeOutput: set: (builtins.foldl'
             |                ^
            7|   (all: one:

       … while evaluating call site

       at /nix/store/12k7q5jvavr6gcabx2dlnfaksvvjqrpy-source/src/args/to-module-outputs/default.nix:15:4:

           14|   {}
           15|   (flatten (attrsMapToList makeOutput set)))
             |    ^
           16|

       … while calling 'flatten'

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/lists.nix:138:13:

          137|   */
          138|   flatten = x:
             |             ^
          139|     if isList x

       … while evaluating call site

       at /nix/store/12k7q5jvavr6gcabx2dlnfaksvvjqrpy-source/src/args/to-module-outputs/default.nix:15:13:

           14|   {}
           15|   (flatten (attrsMapToList makeOutput set)))
             |             ^
           16|

       … while calling 'mapAttrsToList'

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/attrsets.nix:538:5:

          537|     # Attribute set to map over.
          538|     attrs:
             |     ^
          539|     map (name: f name attrs.${name}) (attrNames attrs);

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling 'g'

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/attrsets.nix:595:19:

          594|           g =
          595|             name: value:
             |                   ^
          596|             if isAttrs value && cond value

       … while evaluating call site

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/attrsets.nix:598:20:

          597|               then recurse (path ++ [name]) value
          598|               else f (path ++ [name]) value;
             |                    ^
          599|         in mapAttrs g;

       … while calling anonymous lambda

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:274:72:

          273|           # For definitions that have an associated option
          274|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          275|

       … while evaluating the attribute 'value'

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:756:9:

          755|     in warnDeprecation opt //
          756|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          757|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `computeOnAwsBatch':

       … while evaluating the attribute 'mergedValue'

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:791:5:

          790|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          791|     mergedValue =
             |     ^
          792|       if isDefined then

       … while evaluating the attribute 'values'

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:785:9:

          784|       in {
          785|         values = defs''';
             |         ^
          786|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:884:7:

          883|     in {
          884|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          885|       inherit highestPrio;

       … while evaluating call site

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:771:17:

          770|         # Process mkMerge and mkIf properties.
          771|         defs' = concatMap (m:
             |                 ^
          772|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling anonymous lambda

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:771:28:

          770|         # Process mkMerge and mkIf properties.
          771|         defs' = concatMap (m:
             |                            ^
          772|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/tmp/makes-4habojs3/common/compute/schedule/makes.nix':

       … while evaluating call site

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:772:137:

          771|         defs' = concatMap (m:
          772|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          773|         ) defs;

       … while calling 'dischargeProperties'

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:843:25:

          842|   */
          843|   dischargeProperties = def:
             |                         ^
          844|     if def._type or "" == "merge" then

       … while evaluating the attribute 'value'

       at /nix/store/j686cwms907knr9i90x8kq4587zmgmrg-nixpkgs-src/lib/modules.nix:596:44:

          595|       defnsByName' = byName "config" (module: value:
          596|           [{ inherit (module) file; inherit value; }]
             |                                            ^
          597|         ) configs;

       … while evaluating the attribute 'nixpkgs'

       at /tmp/makes-4habojs3/makes.nix:99:12:

           98|   inputs = {
           99|     inherit nixpkgs;
             |            ^
          100|     nix-filter = let

       … while evaluating call site

       at /tmp/makes-4habojs3/makes.nix:4:13:

            3| {fetchNixpkgs, ...}: let
            4|   nixpkgs = fetchNixpkgs {
             |             ^
            5|     rev = "45d19267b1a0af610add25cd087042cc11959653";

       … while calling anonymous lambda

       at /nix/store/12k7q5jvavr6gcabx2dlnfaksvvjqrpy-source/src/args/fetch-nixpkgs/default.nix:5:4:

            4|   ...
            5| }: {
             |    ^
            6|   rev,

       … while realising the context of path '/nix/store/9gi4iwrjzmnljaq0rfq6wvq5xkm3x7ff-source'

       at /nix/store/12k7q5jvavr6gcabx2dlnfaksvvjqrpy-source/src/args/fetch-nixpkgs/default.nix:12:1:

           11| }:
           12| import
             | ^
           13| (fetchGithub {

       … while setting up the build environment

       error: mounting /proc: Operation not permitted

────────────────────────── 🐛 Failed with exit code 1 ──────────────────────────
```

### Additional context
[This issue](https://github.com/NixOS/nixpkgs/issues/240509) is similar, I tried the different options there, but no luck.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267888

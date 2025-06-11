From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-manual-html: `expected a set but found null: null`
Date: Wed, 11 Jun 2025 06:38:25 +0000
Message-ID: <415767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415767
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Build failed with `expected a set but found null: null` in lazy-options.json, which dependency of nixos-manual-html

### Steps to reproduce

- build https://github.com/MisileLab/h3/tree/main/projects/dsb/nix-configs/system

diff: https://github.com/MisileLab/h3/commit/fc076b0b6dfc3a35bc93935a5c62dd3c1f5207c6

### Expected behaviour

build success

### Screenshots

_No response_

### Relevant log output

```console
$ nix log /nix/store/ngzrff68d8p7m396cx13ymlirgcjvfx5-lazy-options.json.drv | ansifilter
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/ngzrff68d8p7m396cx13ymlirgcjvfx5-lazy-options.json.drv^*'
got build log for '/nix/store/ngzrff68d8p7m396cx13ymlirgcjvfx5-lazy-options.json.drv' from 'daemon'
error:
       … from call site
         at /nix/store/ddj8cqfihm12z6nav9rlvrxhs6lswkmb-nixos/lib/eval-cacheable-options.nix:1:1:
            1| {
             | ^
            2|   libPath,

       … while calling anonymous lambda
         at /nix/store/ddj8cqfihm12z6nav9rlvrxhs6lswkmb-nixos/lib/eval-cacheable-options.nix:1:1:
            1| {
             | ^
            2|   libPath,

       … while evaluating the attribute 'optionsNix'
         at /nix/store/ddj8cqfihm12z6nav9rlvrxhs6lswkmb-nixos/doc/manual/default.nix:124:36:
          123| rec {
          124|   inherit (optionsDoc) optionsJSON optionsNix optionsDocBook;
             |                                    ^
          125|

       … while evaluating the attribute 'optionsNix'
         at /nix/store/ddj8cqfihm12z6nav9rlvrxhs6lswkmb-nixos/lib/make-options-doc/default.nix:180:11:
          179| rec {
          180|   inherit optionsNix;
             |           ^
          181|

       … while calling the 'listToAttrs' builtin
         at /nix/store/ddj8cqfihm12z6nav9rlvrxhs6lswkmb-nixos/lib/make-options-doc/default.nix:167:16:
          166|
          167|   optionsNix = builtins.listToAttrs (
             |                ^
          168|     map (o: {

       … while calling the 'map' builtin
         at /nix/store/ddj8cqfihm12z6nav9rlvrxhs6lswkmb-nixos/lib/make-options-doc/default.nix:168:5:
          167|   optionsNix = builtins.listToAttrs (
          168|     map (o: {
             |     ^
          169|       name = o.name;

       … from call site
         at /nix/store/ddj8cqfihm12z6nav9rlvrxhs6lswkmb-nixos/lib/make-options-doc/default.nix:120:17:
          119|   filteredOpts = lib.filter (opt: opt.visible && !opt.internal) transformedOpts;
          120|   optionsList = lib.flip map filteredOpts (
             |                 ^
          121|     opt:

       … while calling 'flip'
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/trivial.nix:306:11:
          305|   flip =
          306|     f: a: b:
             |           ^
          307|     f b a;

       … while calling the 'map' builtin
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/trivial.nix:307:5:
          306|     f: a: b:
          307|     f b a;
             |     ^
          308|

       … while calling the 'filter' builtin
         at /nix/store/ddj8cqfihm12z6nav9rlvrxhs6lswkmb-nixos/lib/make-options-doc/default.nix:119:18:
          118|   transformedOpts = map transformOptions rawOpts;
          119|   filteredOpts = lib.filter (opt: opt.visible && !opt.internal) transformedOpts;
             |                  ^
          120|   optionsList = lib.flip map filteredOpts (

       … while calling the 'map' builtin
         at /nix/store/ddj8cqfihm12z6nav9rlvrxhs6lswkmb-nixos/lib/make-options-doc/default.nix:118:21:
          117|   rawOpts = lib.optionAttrSetToDocList options;
          118|   transformedOpts = map transformOptions rawOpts;
             |                     ^
          119|   filteredOpts = lib.filter (opt: opt.visible && !opt.internal) transformedOpts;

       … from call site
         at /nix/store/ddj8cqfihm12z6nav9rlvrxhs6lswkmb-nixos/lib/make-options-doc/default.nix:117:13:
          116| let
          117|   rawOpts = lib.optionAttrSetToDocList options;
             |             ^
          118|   transformedOpts = map transformOptions rawOpts;

       … while calling 'optionAttrSetToDocList''
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/options.nix:570:8:
          569|   optionAttrSetToDocList' =
          570|     _: options:
             |        ^
          571|     concatMap (

       … while calling the 'concatMap' builtin
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/options.nix:571:5:
          570|     _: options:
          571|     concatMap (
             |     ^
          572|       opt:

       … from call site
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/options.nix:610:8:
          609|       [ docOption ] ++ optionals subOptionsVisible subOptions
          610|     ) (collect isOption options);
             |        ^
          611|

       … while calling 'collect'
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/attrsets.nix:866:11:
          865|   collect =
          866|     pred: attrs:
             |           ^
          867|     if pred attrs then

       … while calling the 'concatMap' builtin
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/attrsets.nix:870:7:
          869|     else if isAttrs attrs then
          870|       concatMap (collect pred) (attrValues attrs)
             |       ^
          871|     else

       … while calling 'collect'
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/attrsets.nix:866:11:
          865|   collect =
          866|     pred: attrs:
             |           ^
          867|     if pred attrs then

       … while calling the 'concatMap' builtin
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/attrsets.nix:870:7:
          869|     else if isAttrs attrs then
          870|       concatMap (collect pred) (attrValues attrs)
             |       ^
          871|     else

       … while calling 'collect'
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/attrsets.nix:866:11:
          865|   collect =
          866|     pred: attrs:
             |           ^
          867|     if pred attrs then

       … while calling the 'concatMap' builtin
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/attrsets.nix:870:7:
          869|     else if isAttrs attrs then
          870|       concatMap (collect pred) (attrValues attrs)
             |       ^
          871|     else

       … while calling 'collect'
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/attrsets.nix:866:11:
          865|   collect =
          866|     pred: attrs:
             |           ^
          867|     if pred attrs then

       … while evaluating a branch condition
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/attrsets.nix:867:5:
          866|     pred: attrs:
          867|     if pred attrs then
             |     ^
          868|       [ attrs ]

       … from call site
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/attrsets.nix:867:8:
          866|     pred: attrs:
          867|     if pred attrs then
             |        ^
          868|       [ attrs ]

       … while calling 'isType'
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/types.nix:103:20:
          102|   outer_types = rec {
          103|     isType = type: x: (x._type or "") == type;
             |                    ^
          104|

       … from call site
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/types.nix:103:24:
          102|   outer_types = rec {
          103|     isType = type: x: (x._type or "") == type;
             |                        ^
          104|

       … while calling anonymous lambda
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/modules.nix:846:37:
          845|
          846|       matchedOptions = mapAttrs (n: v: v.matchedOptions) resultsByName;
             |                                     ^
          847|

       … while evaluating the attribute 'matchedOptions'
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/modules.nix:812:13:
          811|           {
          812|             matchedOptions = evalOptionValue loc opt defns';
             |             ^
          813|             unmatchedDefns = [ ];

       … from call site
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/modules.nix:812:30:
          811|           {
          812|             matchedOptions = evalOptionValue loc opt defns';
             |                              ^
          813|             unmatchedDefns = [ ];

       … while calling 'evalOptionValue'
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/modules.nix:1045:15:
         1044|   evalOptionValue =
         1045|     loc: opt: defs:
             |               ^
         1046|     let

       … in the left operand of the update (//) operator
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/modules.nix:1083:5:
         1082|     warnDeprecation opt
         1083|     // {
             |     ^
         1084|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;

       … from call site
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/modules.nix:1078:9:
         1077|       warnDeprecation =
         1078|         warnIf (opt.type.deprecationMessage != null)
             |         ^
         1079|           "The type `types.${opt.type.name}' of option `${showOption loc}' defined in ${showFiles opt.declarations} is deprecated. ${opt.type.deprecationMessage}";

       … while calling 'warnIf'
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/trivial.nix:825:18:
          824|   */
          825|   warnIf = cond: msg: if cond then warn msg else x: x;
             |                  ^
          826|

       … while evaluating a branch condition
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/trivial.nix:825:23:
          824|   */
          825|   warnIf = cond: msg: if cond then warn msg else x: x;
             |                       ^
          826|

       … from call site
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/modules.nix:809:19:
          808|           let
          809|             opt = fixupOptionType loc (mergeOptionDecls loc decls);
             |                   ^
          810|           in

       … while calling 'fixupOptionType'
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/modules.nix:1289:10:
         1288|   fixupOptionType =
         1289|     loc: opt:
             |          ^
         1290|     if opt.type.getSubModules or null == null then

       … while evaluating a branch condition
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/modules.nix:1290:5:
         1289|     loc: opt:
         1290|     if opt.type.getSubModules or null == null then
             |     ^
         1291|       opt // { type = opt.type or types.unspecified; }

       … from call site
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/modules.nix:809:40:
          808|           let
          809|             opt = fixupOptionType loc (mergeOptionDecls loc decls);
             |                                        ^
          810|           in

       … while calling 'mergeOptionDecls'
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/modules.nix:933:10:
          932|   mergeOptionDecls =
          933|     loc: opts:
             |          ^
          934|     foldl'

       … while calling the 'foldl'' builtin
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/modules.nix:934:5:
          933|     loc: opts:
          934|     foldl'
             |     ^
          935|       (

       … while calling anonymous lambda
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/modules.nix:936:14:
          935|       (
          936|         res: opt:
             |              ^
          937|         let

       … in the right operand of the update (//) operator
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/modules.nix:994:11:
          993|           opt.options
          994|           // res
             |           ^
          995|           // {

       … in the right operand of the update (//) operator
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/modules.nix:995:11:
          994|           // res
          995|           // {
             |           ^
          996|             declarations = res.declarations ++ [ opt._file ];

       … in the right operand of the update (//) operator
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/modules.nix:1016:11:
         1015|           }
         1016|           // typeSet
             |           ^
         1017|       )

       … while evaluating a branch condition
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/modules.nix:971:20:
          970|                     "The option `${showOption loc}' in `${opt._file}' is already declared in ${showFiles res.declarations}."
          971|               else if opt.options.type ? functor.wrappedDeprecationMessage then
             |                    ^
          972|                 { type = addDeprecatedWrapped opt.options.type; }

       … while evaluating the attribute 'options.type'
         at /nix/store/ddj8cqfihm12z6nav9rlvrxhs6lswkmb-nixos/modules/system/boot/uki.nix:48:9:
           47|       settings = lib.mkOption {
           48|         type = format.type;
             |         ^
           49|         description = ''

       … while evaluating the attribute 'formats.ini'
         at /nix/store/qhlzylkdh7a9w3wh3ifmi6gxksndrdfb-pkgs-lib/default.nix:8:3:
            7|   # because they depend on pkgs for rendering some formats
            8|   formats = import ./formats.nix {
             |   ^
            9|     inherit lib pkgs;

       … from call site
         at /nix/store/qhlzylkdh7a9w3wh3ifmi6gxksndrdfb-pkgs-lib/default.nix:8:13:
            7|   # because they depend on pkgs for rendering some formats
            8|   formats = import ./formats.nix {
             |             ^
            9|     inherit lib pkgs;

       … while calling anonymous lambda
         at /nix/store/qhlzylkdh7a9w3wh3ifmi6gxksndrdfb-pkgs-lib/formats.nix:1:1:
            1| { lib, pkgs }:
             | ^
            2| let

       … in the left operand of the update (//) operator
         at /nix/store/qhlzylkdh7a9w3wh3ifmi6gxksndrdfb-pkgs-lib/formats.nix:44:1:
           43| lib.optionalAttrs pkgs.config.allowAliases aliases
           44| // rec {
             | ^
           45|

       … from call site
         at /nix/store/qhlzylkdh7a9w3wh3ifmi6gxksndrdfb-pkgs-lib/formats.nix:43:1:
           42| in
           43| lib.optionalAttrs pkgs.config.allowAliases aliases
             | ^
           44| // rec {

       … while calling 'optionalAttrs'
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/attrsets.nix:1316:25:
         1315|   */
         1316|   optionalAttrs = cond: as: if cond then as else { };
             |                         ^
         1317|

       … while evaluating a branch condition
         at /nix/store/cd9wcbskqm2239ymzsxn52ba7759851k-lib/attrsets.nix:1316:29:
         1315|   */
         1316|   optionalAttrs = cond: as: if cond then as else { };
             |                             ^
         1317|

       … while selecting an attribute
         at /nix/store/qhlzylkdh7a9w3wh3ifmi6gxksndrdfb-pkgs-lib/formats.nix:43:19:
           42| in
           43| lib.optionalAttrs pkgs.config.allowAliases aliases
             |                   ^
           44| // rec {

       error: expected a set but found null: null
Cacheable portion of option doc build failed.
Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.

Rebuild your configuration with `--show-trace` to find the offending location. Remove the references to restricted arguments (eg by escaping their antiquotations or adding a `defaultText`) or disable the sandboxed build for the failing module by setting `meta.buildDocsInSandbox = false`.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.11 (Xantusia), 25.11.20250610.a12f3a9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux                                                                                                                                   Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches                                                                                                                                 System configuration file: /etc/nix/nix.conf
User configuration files: /home/misile/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/misile/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/misile/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/misile/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf                                                                                                     Store directory: /nix/store                                                                                                                                 State directory: /nix/var/nix
Data directory: /nix/store/3bpcfg9842vvcka9g4rb6ab600j0yxmj-lix-2.91.1/share`
- channels(root): `"nixos"`
 - nixpkgs: `/nix/store/h8m56gfzl4qsv5agyq0ldd4imhih3sbp-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/415767

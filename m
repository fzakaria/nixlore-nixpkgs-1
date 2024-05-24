From: "LamprosPitsillos" <LamprosPitsillos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: neovim-unwrapped
Date: Fri, 24 May 2024 14:50:11 +0000
Message-ID: <314302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314302
X-GitHub-Login: LamprosPitsillos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `neovim-unwrapped`

### Build log
```

warning: Git tree '/home/inferno/.nixos-config' is dirty
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'home-manager-generation'
         whose name attribute is located at /nix/store/qzjidyx3fip413vg7by6ibl22lwizc68-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'

         at /nix/store/qzjidyx3fip413vg7by6ibl22lwizc68-source/pkgs/build-support/trivial-builders/default.nix:68:16:

           67|         enableParallelBuilding = true;
           68|         inherit buildCommand name;
             |                ^
           69|         passAsFile = [ "buildCommand" ]

       … while evaluating derivation 'activation-script'
         whose name attribute is located at /nix/store/qzjidyx3fip413vg7by6ibl22lwizc68-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'text' of derivation 'activation-script'

         at /nix/store/qzjidyx3fip413vg7by6ibl22lwizc68-source/pkgs/build-support/trivial-builders/default.nix:103:16:

          102|       ({
          103|         inherit text executable checkPhase allowSubstitutes preferLocalBuild;
             |                ^
          104|         passAsFile = [ "text" ]

       … while calling 'mkCmd'

         at /nix/store/mmr990n8xyrca739nzwr6zq0ncgbg0zx-source/modules/home-environment.nix:666:17:

          665|       let
          666|         mkCmd = res: ''
             |                 ^
          667|             _iNote "Activating %s" "${res.name}"

       … while calling anonymous lambda

         at /nix/store/qzjidyx3fip413vg7by6ibl22lwizc68-source/lib/attrsets.nix:1205:18:

         1204|         mapAttrs
         1205|           (name: value:
             |                  ^
         1206|             if isAttrs value && cond value

       … from call site

         at /nix/store/qzjidyx3fip413vg7by6ibl22lwizc68-source/lib/attrsets.nix:1208:18:

         1207|             then recurse (path ++ [ name ]) value
         1208|             else f (path ++ [ name ]) value);
             |                  ^
         1209|     in

       … while calling anonymous lambda

         at /nix/store/qzjidyx3fip413vg7by6ibl22lwizc68-source/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `home.activation.installPackages.data':

       … while calling anonymous lambda

         at /nix/store/qzjidyx3fip413vg7by6ibl22lwizc68-source/lib/modules.nix:824:28:

          823|         # Process mkMerge and mkIf properties.
          824|         defs' = concatMap (m:
             |                            ^
          825|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/mmr990n8xyrca739nzwr6zq0ncgbg0zx-source/modules/home-environment.nix':

       … from call site

         at /nix/store/qzjidyx3fip413vg7by6ibl22lwizc68-source/lib/modules.nix:825:137:

          824|         defs' = concatMap (m:
          825|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          826|         ) defs;

       … while calling 'dischargeProperties'

         at /nix/store/qzjidyx3fip413vg7by6ibl22lwizc68-source/lib/modules.nix:896:25:

          895|   */
          896|   dischargeProperties = def:
             |                         ^
          897|     if def._type or "" == "merge" then

       … while evaluating derivation 'home-manager-path'
         whose name attribute is located at /nix/store/qzjidyx3fip413vg7by6ibl22lwizc68-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'passAsFile' of derivation 'home-manager-path'

         at /nix/store/qzjidyx3fip413vg7by6ibl22lwizc68-source/pkgs/build-support/trivial-builders/default.nix:69:9:

           68|         inherit buildCommand name;
           69|         passAsFile = [ "buildCommand" ]
             |         ^
           70|           ++ (derivationArgs.passAsFile or [ ]);

       … while evaluating derivation 'neovim-3b29b39'
         whose name attribute is located at /nix/store/qzjidyx3fip413vg7by6ibl22lwizc68-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'buildPhase' of derivation 'neovim-3b29b39'

         at /nix/store/qzjidyx3fip413vg7by6ibl22lwizc68-source/pkgs/applications/editors/neovim/wrapper.nix:166:5:

          165|
          166|     buildPhase = ''
             |     ^
          167|       runHook preBuild

       … while evaluating derivation 'neovim-unwrapped-3b29b39'
         whose name attribute is located at /nix/store/qzjidyx3fip413vg7by6ibl22lwizc68-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'preConfigure' of derivation 'neovim-unwrapped-3b29b39'

         at /nix/store/f8312pz7xyzsrv1aizfhcr6m84wbgl65-source/contrib/flake.nix:62:11:

           61|           src = ../.;
           62|           preConfigure = oa.preConfigure or "" + ''
             |           ^
           63|             sed -i cmake.config/versiondef.h.in -e 's/@NVIM_VERSION_PRERELEASE@/-dev-${version}/'

       … while calling anonymous lambda

         at /nix/store/qzjidyx3fip413vg7by6ibl22lwizc68-source/lib/attrsets.nix:1096:10:

         1095|     attrs:
         1096|     map (name: f name attrs.${name}) (attrNames attrs);
             |          ^
         1097|

       … from call site

         at /nix/store/qzjidyx3fip413vg7by6ibl22lwizc68-source/lib/attrsets.nix:1096:16:

         1095|     attrs:
         1096|     map (name: f name attrs.${name}) (attrNames attrs);
             |                ^
         1097|

       … while calling anonymous lambda

         at /nix/store/qzjidyx3fip413vg7by6ibl22lwizc68-source/pkgs/by-name/ne/neovim-unwrapped/package.nix:176:18:

          175|     '' + lib.concatStrings (lib.mapAttrsToList
          176|       (language: grammar: ''
             |                  ^
          177|         ln -s \

       … while evaluating derivation 'bash-grammar-neovim-3b29b39'
         whose name attribute is located at /nix/store/qzjidyx3fip413vg7by6ibl22lwizc68-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'src' of derivation 'bash-grammar-neovim-3b29b39'

         at /nix/store/qzjidyx3fip413vg7by6ibl22lwizc68-source/pkgs/by-name/ne/neovim-unwrapped/package.nix:179:30:

          178|           ${tree-sitter.buildGrammar {
          179|             inherit (grammar) src;
             |                              ^
          180|             version = "neovim-${finalAttrs.version}";

       error: attribute 'src' missing

       at /nix/store/qzjidyx3fip413vg7by6ibl22lwizc68-source/pkgs/by-name/ne/neovim-unwrapped/package.nix:178:39:

          177|         ln -s \
          178|           ${tree-sitter.buildGrammar {
             |                                       ^
          179|             inherit (grammar) src;
       Did you mean url?

```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.31, NixOS, 24.05 (Uakari), 24.05.20240521.5710852`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `not found`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/314302

From: "SimonBrandner" <SimonBrandner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot upgrade to `23.11`
Date: Sun, 10 Dec 2023 10:15:50 +0000
Message-ID: <273311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273311
X-GitHub-Login: SimonBrandner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce

```console
❯ sudo nix-channel --add https://channels.nixos.org/nixos-23.11 nixos
❯ sudo nix-channel --update nixos
❯ sudo nixos-rebuild switch --upgrade-all --show-trace
unpacking channels...
unpacking channels...
unpacking channels...
building Nix...
building the system configuration...
error:
       … while calling anonymous lambda

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/attrsets.nix:846:24:

          845|     let f = attrPath:
          846|       zipAttrsWith (n: values:
             |                        ^
          847|         let here = attrPath ++ [n]; in

       … while calling 'g'

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/attrsets.nix:629:19:

          628|           g =
          629|             name: value:
             |                   ^
          630|             if isAttrs value && cond value

       … from call site

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/attrsets.nix:632:20:

          631|               then recurse (path ++ [name]) value
          632|               else f (path ++ [name]) value;
             |                    ^
          633|         in mapAttrs g;

       … while calling anonymous lambda

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `system.build.toplevel':

       … while calling anonymous lambda

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/modules.nix:822:28:

          821|         # Process mkMerge and mkIf properties.
          822|         defs' = concatMap (m:
             |                            ^
          823|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/nixos/modules/system/activation/top-level.nix':

       … from call site

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/modules.nix:823:137:

          822|         defs' = concatMap (m:
          823|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          824|         ) defs;

       … while calling 'dischargeProperties'

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/modules.nix:894:25:

          893|   */
          894|   dischargeProperties = def:
             |                         ^
          895|     if def._type or "" == "merge" then

       … from call site

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/nixos/modules/system/activation/top-level.nix:71:12:

           70|   # Replace runtime dependencies
           71|   system = foldr ({ oldDependency, newDependency }: drv:
             |            ^
           72|       pkgs.replaceDependency { inherit oldDependency newDependency drv; }

       … while calling 'foldr'

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/lists.nix:52:20:

           51|   */
           52|   foldr = op: nul: list:
             |                    ^
           53|     let

       … from call site

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/lists.nix:59:8:

           58|         else op (elemAt list n) (fold' (n + 1));
           59|     in fold' 0;
             |        ^
           60|

       … while calling 'fold''

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/lists.nix:55:15:

           54|       len = length list;
           55|       fold' = n:
             |               ^
           56|         if n == len

       … from call site

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/nixos/modules/system/activation/top-level.nix:68:10:

           67|     then throw "\nFailed assertions:\n${concatStringsSep "\n" (map (x: "- ${x}") failedAssertions)}"
           68|     else showWarnings config.warnings baseSystem;
             |          ^
           69|

       … while calling 'showWarnings'

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/trivial.nix:414:28:

          413|
          414|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                            ^
          415|

       … from call site

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/trivial.nix:414:33:

          413|
          414|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                                 ^
          415|

       … while calling 'foldr'

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/lists.nix:52:20:

           51|   */
           52|   foldr = op: nul: list:
             |                    ^
           53|     let

       … from call site

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/lists.nix:59:8:

           58|         else op (elemAt list n) (fold' (n + 1));
           59|     in fold' 0;
             |        ^
           60|

       … while calling 'fold''

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/lists.nix:55:15:

           54|       len = length list;
           55|       fold' = n:
             |               ^
           56|         if n == len

       … while calling 'g'

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/attrsets.nix:629:19:

          628|           g =
          629|             name: value:
             |                   ^
          630|             if isAttrs value && cond value

       … from call site

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/attrsets.nix:632:20:

          631|               then recurse (path ++ [name]) value
          632|               else f (path ++ [name]) value;
             |                    ^
          633|         in mapAttrs g;

       … while calling anonymous lambda

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `warnings':

       … while calling anonymous lambda

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/modules.nix:822:28:

          821|         # Process mkMerge and mkIf properties.
          822|         defs' = concatMap (m:
             |                            ^
          823|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/nixos/modules/system/boot/systemd.nix':

       … from call site

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/modules.nix:823:137:

          822|         defs' = concatMap (m:
          823|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          824|         ) defs;

       … while calling 'dischargeProperties'

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/modules.nix:894:25:

          893|   */
          894|   dischargeProperties = def:
             |                         ^
          895|     if def._type or "" == "merge" then

       … while calling anonymous lambda

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/attrsets.nix:543:10:

          542|     attrs:
          543|     map (name: f name attrs.${name}) (attrNames attrs);
             |          ^
          544|

       … from call site

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/attrsets.nix:543:16:

          542|     attrs:
          543|     map (name: f name attrs.${name}) (attrNames attrs);
             |                ^
          544|

       … while calling anonymous lambda

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/nixos/modules/system/boot/systemd.nix:425:16:

          424|       mapAttrsToList
          425|         (name: service:
             |                ^
          426|           let

       … from call site

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/nixos/modules/system/boot/systemd.nix:432:16:

          431|             concatLists [
          432|               (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
             |                ^
          433|                 "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'"

       … while calling 'optional'

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/lists.nix:358:20:

          357|   */
          358|   optional = cond: elem: if cond then [elem] else [];
             |                    ^
          359|

       … while calling 'g'

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/attrsets.nix:629:19:

          628|           g =
          629|             name: value:
             |                   ^
          630|             if isAttrs value && cond value

       … from call site

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/attrsets.nix:632:20:

          631|               then recurse (path ++ [name]) value
          632|               else f (path ++ [name]) value;
             |                    ^
          633|         in mapAttrs g;

       … while calling anonymous lambda

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `systemd.services.tccd.serviceConfig':

       … from call site

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/modules.nix:844:59:

          843|       if isDefined then
          844|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |                                                           ^
          845|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … while calling 'merge'

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/types.nix:540:20:

          539|       check = isAttrs;
          540|       merge = loc: defs:
             |                    ^
          541|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:

       … from call site

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/types.nix:541:35:

          540|       merge = loc: defs:
          541|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                   ^
          542|             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue

       … while calling 'filterAttrs'

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/attrsets.nix:309:5:

          308|     # The attribute set to filter
          309|     set:
             |     ^
          310|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));

       … while calling anonymous lambda

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/attrsets.nix:310:29:

          309|     set:
          310|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));
             |                             ^
          311|

       … from call site

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/attrsets.nix:310:62:

          309|     set:
          310|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));
             |                                                              ^
          311|

       … while calling anonymous lambda

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/types.nix:541:51:

          540|       merge = loc: defs:
          541|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                                   ^
          542|             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue

       … while calling anonymous lambda

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/types.nix:541:86:

          540|       merge = loc: defs:
          541|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                                                                      ^
          542|             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue

       … while calling anonymous lambda

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/modules.nix:822:28:

          821|         # Process mkMerge and mkIf properties.
          822|         defs' = concatMap (m:
             |                            ^
          823|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/etc/nixos/hardware-configuration.nix':

       … from call site

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/modules.nix:823:137:

          822|         defs' = concatMap (m:
          823|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          824|         ) defs;

       … while calling 'dischargeProperties'

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/modules.nix:894:25:

          893|   */
          894|   dischargeProperties = def:
             |                         ^
          895|     if def._type or "" == "merge" then

       … while evaluating derivation 'tuxedo-control-center-2.0.7'
         whose name attribute is located at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'buildInputs' of derivation 'tuxedo-control-center-2.0.7'

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/pkgs/stdenv/generic/make-derivation.nix:395:7:

          394|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          395|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          396|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       … while calling 'getOutput'

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/attrsets.nix:973:23:

          972|   */
          973|   getOutput = output: pkg:
             |                       ^
          974|     if ! pkg ? outputSpecified || ! pkg.outputSpecified

       … while calling anonymous lambda

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/pkgs/stdenv/generic/make-derivation.nix:294:13:

          293|       (map (drv: drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHost" depsHostHost))
          294|       (map (drv: drv.__spliced.hostTarget or drv) (checkDependencyList "buildInputs" buildInputs'))
             |             ^
          295|     ]

       … while calling anonymous lambda

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/lists.nix:164:29:

          163|   */
          164|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                             ^
          165|

       … from call site

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/lists.nix:164:32:

          163|   */
          164|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                ^
          165|

       … while calling anonymous lambda

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/pkgs/stdenv/generic/make-derivation.nix:261:73:

          260|   checkDependencyList = checkDependencyList' [];
          261|   checkDependencyList' = positions: name: deps: flip imap1 deps (index: dep:
             |                                                                         ^
          262|     if isDerivation dep || dep == null || builtins.isString dep || builtins.isPath dep then dep

       … from call site

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/pkgs/stdenv/generic/make-derivation.nix:262:8:

          261|   checkDependencyList' = positions: name: deps: flip imap1 deps (index: dep:
          262|     if isDerivation dep || dep == null || builtins.isString dep || builtins.isPath dep then dep
             |        ^
          263|     else if isList dep then checkDependencyList' ([index] ++ positions) name dep

       … while calling 'isDerivation'

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/attrsets.nix:670:5:

          669|     # Value to check.
          670|     value: value.type or null == "derivation";
             |     ^
          671|

       … while calling anonymous lambda

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/pkgs/top-level/aliases.nix:44:22:

           43|   mapAliases = aliases:
           44|     lib.mapAttrs (n: alias:
             |                      ^
           45|       removeDistribute

       … from call site

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/pkgs/top-level/aliases.nix:45:7:

           44|     lib.mapAttrs (n: alias:
           45|       removeDistribute
             |       ^
           46|         (removeRecurseForDerivations

       … while calling 'removeDistribute'

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/pkgs/top-level/aliases.nix:32:22:

           31|   # sets from building on Hydra.
           32|   removeDistribute = alias: with lib;
             |                      ^
           33|     if isDerivation alias then

       … from call site

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/pkgs/top-level/aliases.nix:33:8:

           32|   removeDistribute = alias: with lib;
           33|     if isDerivation alias then
             |        ^
           34|       dontDistribute alias

       … while calling 'isDerivation'

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/attrsets.nix:670:5:

          669|     # Value to check.
          670|     value: value.type or null == "derivation";
             |     ^
          671|

       … from call site

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/pkgs/top-level/aliases.nix:46:10:

           45|       removeDistribute
           46|         (removeRecurseForDerivations
             |          ^
           47|           (checkInPkgs n alias)))

       … while calling 'removeRecurseForDerivations'

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/pkgs/top-level/aliases.nix:25:33:

           24|   # to appear while listing all the packages available.
           25|   removeRecurseForDerivations = alias: with lib;
             |                                 ^
           26|     if alias.recurseForDerivations or false

       … from call site

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/pkgs/top-level/aliases.nix:47:12:

           46|         (removeRecurseForDerivations
           47|           (checkInPkgs n alias)))
             |            ^
           48|       aliases;

       … while calling 'checkInPkgs'

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/pkgs/top-level/aliases.nix:38:20:

           37|   # Make sure that we are not shadowing something from all-packages.nix.
           38|   checkInPkgs = n: alias:
             |                    ^
           39|     if builtins.hasAttr n super

       … while calling anonymous lambda

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/pkgs/top-level/aliases.nix:44:22:

           43|   mapAliases = aliases:
           44|     lib.mapAttrs (n: alias:
             |                      ^
           45|       removeDistribute

       … from call site

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/pkgs/top-level/aliases.nix:45:7:

           44|     lib.mapAttrs (n: alias:
           45|       removeDistribute
             |       ^
           46|         (removeRecurseForDerivations

       … while calling 'removeDistribute'

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/pkgs/top-level/aliases.nix:32:22:

           31|   # sets from building on Hydra.
           32|   removeDistribute = alias: with lib;
             |                      ^
           33|     if isDerivation alias then

       … from call site

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/pkgs/top-level/aliases.nix:33:8:

           32|   removeDistribute = alias: with lib;
           33|     if isDerivation alias then
             |        ^
           34|       dontDistribute alias

       … while calling 'isDerivation'

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/lib/attrsets.nix:670:5:

          669|     # Value to check.
          670|     value: value.type or null == "derivation";
             |     ^
          671|

       … from call site

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/pkgs/top-level/aliases.nix:46:10:

           45|       removeDistribute
           46|         (removeRecurseForDerivations
             |          ^
           47|           (checkInPkgs n alias)))

       … while calling 'removeRecurseForDerivations'

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/pkgs/top-level/aliases.nix:25:33:

           24|   # to appear while listing all the packages available.
           25|   removeRecurseForDerivations = alias: with lib;
             |                                 ^
           26|     if alias.recurseForDerivations or false

       … from call site

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/pkgs/top-level/aliases.nix:47:12:

           46|         (removeRecurseForDerivations
           47|           (checkInPkgs n alias)))
             |            ^
           48|       aliases;

       … while calling 'checkInPkgs'

         at /nix/store/8x9nksnrvhn3q3h2189dq89hgb6jxsir-nixos-23.11/nixos/pkgs/top-level/aliases.nix:38:20:

           37|   # Make sure that we are not shadowing something from all-packages.nix.
           38|   checkInPkgs = n: alias:
             |                    ^
           39|     if builtins.hasAttr n super

       error: nodejs_14 has been removed as it is EOL.
```

### Expected behavior

The upgrade to succeed

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/2bk3cqpj26fi3fwgshgg3k0fxwz0h55g-nix-info
copying path '/nix/store/2bk3cqpj26fi3fwgshgg3k0fxwz0h55g-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 23.05 (Stoat), 23.05.5125.0561103cedb1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273311

From: "gautaz" <gautaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tzupdate: The option `systemd.timers.tzupdate.interval' does not exist
Date: Sat, 26 Apr 2025 12:52:58 +0000
Message-ID: <402016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402016
X-GitHub-Login: gautaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Hello, this issue is only applicable to the **master** branch.

@yajo, I had the option for `tzupdate` enabled for some time and since commit https://github.com/NixOS/nixpkgs/commit/a6c31c856b44058079de808793f762aca38dadca last week (related to PR #361373), I am getting the following error:

```nix
error:
       … while calling the 'head' builtin
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while evaluating the attribute 'value'
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:1084:7:
         1083|     // {
         1084|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1085|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/nixos/modules/system/boot/systemd.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `systemd.timers.tzupdate.interval' does not exist. Definition values:
       - In `/nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/nixos/modules/services/misc/tzupdate.nix': "hourly"
```

### Steps to reproduce

Enable `tzupdate` (`services.tzupdate.enable = true;`) on nixpkgs master.

### Expected behaviour

A nix build with `services.tzupdate.enable = true;` should succeed or at least detail the additional requirements if something else is needed.

### Screenshots

N/A

### Relevant log output

```console
error:
       … while calling anonymous lambda
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/attrsets.nix:1529:14:
         1528|         zipAttrsWith (
         1529|           n: values:
             |              ^
         1530|           let

       … while calling the 'head' builtin
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while calling anonymous lambda
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:273:71:
          272|           # For definitions that have an associated option
          273|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          274|

       … while evaluating the attribute 'value'
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:1084:7:
         1083|     // {
         1084|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1085|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:1131:5:
         1130|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1131|     mergedValue =
             |     ^
         1132|       if isDefined then

       … while evaluating a branch condition
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:1132:7:
         1131|     mergedValue =
         1132|       if isDefined then
             |       ^
         1133|         if all (def: type.check def.value) defsFinal then

       … while evaluating the attribute 'values'
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:1125:9:
         1124|       {
         1125|         values = defs''';
             |         ^
         1126|         inherit (defs'') highestPrio;

       … while evaluating a branch condition
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:1119:11:
         1118|           # Avoid sorting if we don't have to.
         1119|           if any (def: def.value._type or "" == "order") defs''.values then
             |           ^
         1120|             sortProperties defs''.values

       … while calling the 'any' builtin
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:1119:14:
         1118|           # Avoid sorting if we don't have to.
         1119|           if any (def: def.value._type or "" == "order") defs''.values then
             |              ^
         1120|             sortProperties defs''.values

       … while evaluating the attribute 'values'
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:1252:7:
         1251|     {
         1252|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |       ^
         1253|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:1252:16:
         1251|     {
         1252|       values = concatMap (def: if getPrio def == highestPrio then [ (strip def) ] else [ ]) defs;
             |                ^                                                                                                                                                                                                                                                                                                                                             14:33:12 [217/9034]
         1253|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:1099:17:
         1098|         # Process mkMerge and mkIf properties.
         1099|         defs' = concatMap (
             |                 ^
         1100|           m:

       … while calling anonymous lambda
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:1100:11:
         1099|         defs' = concatMap (
         1100|           m:
             |           ^
         1101|           map (

       … while calling the 'map' builtin
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:1101:11:
         1100|           m:
         1101|           map (
             |           ^
         1102|             value:

       … while evaluating definitions from `/nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/nixos/modules/system/activation/top-level.nix':

       … from call site
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:1110:80:
         1109|               }
         1110|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1111|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:1203:5:
         1202|   dischargeProperties =
         1203|     def:
             |     ^
         1204|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:1204:5:
         1203|     def:
         1204|     if def._type or "" == "merge" then
             |     ^
         1205|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:770:21:
          769|             inherit (module) file;
          770|             inherit value;
             |                     ^
          771|           }) module.config

       … from call site
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/nixos/modules/system/activation/top-level.nix:87:7:
           86|     else
           87|       showWarnings config.warnings baseSystem;
             |       ^
           88|

       … while calling 'showWarnings'
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/trivial.nix:962:28:
          961|
          962|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                            ^
          963|

       … from call site
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/trivial.nix:962:33:
          961|
          962|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                                 ^
          963|

       … while calling 'foldr'
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/lists.nix:139:14:
          138|   foldr =
          139|     op: nul: list:
             |              ^
          140|     let

       … from call site
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/lists.nix:144:5:
          143|     in
          144|     fold' 0;
             |     ^
          145|

       … while calling 'fold''
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/lists.nix:142:15:
          141|       len = length list;
          142|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));
             |               ^
          143|     in

       … while evaluating a branch condition
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/lists.nix:142:18:
          141|       len = length list;
          142|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));                                                                                                                                                                                                                                                                               14:33:12 [118/9034]
             |                  ^
          143|     in

       … while calling the 'length' builtin
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/lists.nix:141:13:
          140|     let
          141|       len = length list;
             |             ^
          142|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));

       … from call site
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/nixos/modules/system/activation/top-level.nix:87:20:
           86|     else
           87|       showWarnings config.warnings baseSystem;
             |                    ^
           88|

       … while calling anonymous lambda
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/attrsets.nix:1182:17:
         1181|         mapAttrs (
         1182|           name: value:
             |                 ^
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/attrsets.nix:1183:85:
         1182|           name: value:
         1183|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1184|         );

       … while calling anonymous lambda
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:273:71:
          272|           # For definitions that have an associated option
          273|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          274|

       … while evaluating the attribute 'value'
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:1084:7:
         1083|     // {
         1084|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1085|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `warnings':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/nixos/modules/system/boot/systemd.nix':

       … from call site
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:1110:80:
         1109|               }
         1110|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1111|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:1203:5:
         1202|   dischargeProperties =
         1203|     def:
             |     ^
         1204|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:1204:5:
         1203|     def:
         1204|     if def._type or "" == "merge" then
             |     ^
         1205|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:770:21:
          769|             inherit (module) file;
          770|             inherit value;
             |                     ^
          771|           }) module.config

       … from call site
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/nixos/modules/system/boot/systemd.nix:530:11:
          529|       ++ (mkNetOnlineWarns "socket" cfg.sockets)
          530|       ++ (mkNetOnlineWarns "timer" cfg.timers)
             |           ^
          531|       ++ (mkNetOnlineWarns "path" cfg.paths)

       … while calling 'mkNetOnlineWarns'
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/nixos/modules/system/boot/systemd.nix:504:20:
          503|         mkNetOnlineWarns =
          504|           typeStr: defs: lib.concatLists (lib.mapAttrsToList (mkOneNetOnlineWarn typeStr) defs);
             |                    ^
          505|         mkMountNetOnlineWarns =

       … while calling the 'concatLists' builtin
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/nixos/modules/system/boot/systemd.nix:504:26:
          503|         mkNetOnlineWarns =
          504|           typeStr: defs: lib.concatLists (lib.mapAttrsToList (mkOneNetOnlineWarn typeStr) defs);
             |                          ^
          505|         mkMountNetOnlineWarns =                                                                                                                                                                                                                                                                                                                               14:33:12 [19/9034]

       … while calling anonymous lambda
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/attrsets.nix:1079:35:
         1078|   */
         1079|   mapAttrsToList = f: attrs: map (name: f name attrs.${name}) (attrNames attrs);
             |                                   ^
         1080|

       … from call site
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/attrsets.nix:1079:41:
         1078|   */
         1079|   mapAttrsToList = f: attrs: map (name: f name attrs.${name}) (attrNames attrs);
             |                                         ^
         1080|

       … while calling 'mkOneNetOnlineWarn'
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/nixos/modules/system/boot/systemd.nix:498:26:
          497|         mkOneNetOnlineWarn =
          498|           typeStr: name: def:
             |                          ^
          499|           lib.optional (

       … from call site
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/nixos/modules/system/boot/systemd.nix:499:11:
          498|           typeStr: name: def:
          499|           lib.optional (
             |           ^
          500|             lib.elem "network-online.target" def.after

       … while calling 'optional'
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/lists.nix:777:20:
          776|   */
          777|   optional = cond: elem: if cond then [ elem ] else [ ];
             |                    ^
          778|

       … while evaluating a branch condition
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/lists.nix:777:26:
          776|   */
          777|   optional = cond: elem: if cond then [ elem ] else [ ];
             |                          ^
          778|

       … in the left operand of the AND (&&) operator
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/nixos/modules/system/boot/systemd.nix:501:13:
          500|             lib.elem "network-online.target" def.after
          501|             && !(lib.elem "network-online.target" (def.wants ++ def.requires ++ def.bindsTo))
             |             ^
          502|           ) "${name}.${typeStr} is ordered after 'network-online.target' but doesn't depend on it";

       … while calling the 'elem' builtin
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/nixos/modules/system/boot/systemd.nix:500:13:
          499|           lib.optional (
          500|             lib.elem "network-online.target" def.after
             |             ^
          501|             && !(lib.elem "network-online.target" (def.wants ++ def.requires ++ def.bindsTo))

       … from call site
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/attrsets.nix:1079:48:
         1078|   */
         1079|   mapAttrsToList = f: attrs: map (name: f name attrs.${name}) (attrNames attrs);
             |                                                ^
         1080|

       … while calling anonymous lambda
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/types.nix:832:30:
          831|                 loc: defs:
          832|                 mapAttrs (n: v: v.value) (
             |                              ^
          833|                   filterAttrs (n: v: v ? value) (

       … while evaluating the attribute 'value'
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:1148:41:
         1147|
         1148|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |                                         ^
         1149|   };

       … from call site
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:1134:11:
         1133|         if all (def: type.check def.value) defsFinal then
         1134|           type.merge loc defsFinal
             |           ^
         1135|         else

       … while calling 'merge'
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/types.nix:1238:18:
         1237|           merge =
         1238|             loc: defs:
             |                  ^
         1239|             (base.extendModules {

       … while evaluating the attribute 'config'
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:359:9:
          358|         options = checked options;
          359|         config = checked (removeAttrs config [ "_module" ]);
             |         ^
          360|         _module = checked (config._module);

       … while calling the 'seq' builtin
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:359:18:
          358|         options = checked options;
          359|         config = checked (removeAttrs config [ "_module" ]);
             |                  ^
          360|         _module = checked (config._module);

       … while calling the 'throw' builtin
         at /nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/lib/modules.nix:331:13:
          330|           else
          331|             throw baseMsg
             |             ^
          332|         else

       error: The option `systemd.timers.tzupdate.interval' does not exist. Definition values:
       - In `/nix/store/cza9663brscqxd4m49931ly5nswkhnjk-source/nixos/modules/services/misc/tzupdate.nix': "hourly"
```

### Additional context

❯ cat flake.lock
{
  "nodes": {
    "home-manager": {
      "inputs": {
        "nixpkgs": [
          "nixpkgs"
        ]
      },
      "locked": {
        "lastModified": 1745627989,
        "narHash": "sha256-mOCdFmxocBPae7wg7RYWOtJzWMJk34u9493ItY0dVqw=",
        "owner": "nix-community",
        "repo": "home-manager",
        "rev": "4d2d32231797bfa7213ae5e8ac89d25f8caaae82",
        "type": "github"
      },
      "original": {
        "owner": "nix-community",
        "ref": "master",
        "repo": "home-manager",
        "type": "github"
      }
    },
    "nixos-hardware": {
      "locked": {
        "lastModified": 1745503349,
        "narHash": "sha256-bUGjvaPVsOfQeTz9/rLTNLDyqbzhl0CQtJJlhFPhIYw=",
        "owner": "NixOS",
        "repo": "nixos-hardware",
        "rev": "f7bee55a5e551bd8e7b5b82c9bc559bc50d868d1",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "master",
        "repo": "nixos-hardware",
        "type": "github"
      }
    },
    "nixpkgs": {
      "locked": {
        "lastModified": 1745669430,
        "narHash": "sha256-h0GEsHsHgGHLWL8zS1wsnTjN8aS58+dSF7PcGwKCj/8=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "74467fad0a8dd0555794999f876686d6bbbde034",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "master",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "home-manager": "home-manager",
        "nixos-hardware": "nixos-hardware",
        "nixpkgs": "nixpkgs",
        "sops-nix": "sops-nix"
      }
    },
    "sops-nix": {
      "inputs": {
        "nixpkgs": [
          "nixpkgs"
        ]
      },
      "locked": {
        "lastModified": 1745310711,
        "narHash": "sha256-ePyTpKEJTgX0gvgNQWd7tQYQ3glIkbqcW778RpHlqgA=",
        "owner": "Mic92",
        "repo": "sops-nix",
        "rev": "5e3e92b16d6fdf9923425a8d4df7496b2434f39c",
        "type": "github"
      },
      "original": {
        "owner": "Mic92",
        "ref": "master",
        "repo": "sops-nix",
        "type": "github"
      }
    }
  },
  "root": "root",
  "version": 7
}

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.21, NixOS, 25.05 (Warbler), 25.05.20250408.60273ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`

### Notify maintainers

@doronbehar @yajo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/402016

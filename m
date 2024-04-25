From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Systemd's RoutingPolicyRule FirewallMark is either an int or string
Date: Thu, 25 Apr 2024 13:06:30 +0000
Message-ID: <306775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306775
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The documentation of systemd.network says that the ([RoutingPolicyRule](https://www.freedesktop.org/software/systemd/man/latest/systemd.network.html#%5BRoutingPolicyRule%5D%20Section%20Options) section) field FirewallMark can have a value of type int or string. This is available since version 235.

As of unstable right now, the type validator [does not accept strings of the form "integer/integer"](https://github.com/NixOS/nixpkgs/blob/nixpkgs-unstable/nixos/modules/system/boot/networkd.nix#L760).

### Expected behavior

Defining option `routingPolicyRuleConfig.FirewallMark = "524288/16711680";` should not result in a type check error.
Optional: Allow hex representation since this mark is functionally a bitfield (and bitmask) and hex improves visual acuity.

### Additional context

The reported error is not clear on the exact issue. Nix evaluation actually gives me the int range assertion before asserting that the provided value is an integer.

click to open
```text
[ .. ]
… while evaluating definitions from `/nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/nixos/modules/system/boot/networkd.nix':

       … from call site

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/lib/modules.nix:823:137:

          822|         defs' = concatMap (m:
          823|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          824|         ) defs;

       … while calling 'dischargeProperties'

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/lib/modules.nix:894:25:

          893|   */
          894|   dischargeProperties = def:
             |                         ^
          895|     if def._type or "" == "merge" then

       … from call site

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/nixos/modules/system/boot/networkd.nix:2845:53:

         2844|     cfg = config.systemd.network;
         2845|     mkUnit = f: def: { inherit (def) enable; text = f def; };
             |                                                     ^
         2846|   in mkMerge [

       … while calling 'networkToUnit'

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/nixos/lib/systemd-network-units.nix:82:19:

           81|
           82|   networkToUnit = def:
             |                   ^
           83|     commonMatchText def + optionalString (def.linkConfig != { }) ''

       … from call site

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/nixos/lib/systemd-network-units.nix:118:11:

          117|       ${attrsToSection x.addressConfig}
          118|     '') + flip concatMapStrings def.routingPolicyRules (x: ''
             |           ^
          119|       [RoutingPolicyRule]

       … while calling 'flip'

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/lib/trivial.nix:138:16:

          137|   */
          138|   flip = f: a: b: f b a;
             |                ^
          139|

       … from call site

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/lib/trivial.nix:138:19:

          137|   */
          138|   flip = f: a: b: f b a;
             |                   ^
          139|

       … while calling 'concatMapStrings'

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/lib/strings.nix:60:25:

           59|   */
           60|   concatMapStrings = f: list: concatStrings (map f list);
             |                         ^
           61|

       … while calling anonymous lambda

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/nixos/lib/systemd-network-units.nix:118:57:

          117|       ${attrsToSection x.addressConfig}
          118|     '') + flip concatMapStrings def.routingPolicyRules (x: ''
             |                                                         ^
          119|       [RoutingPolicyRule]

       … from call site

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/nixos/lib/systemd-network-units.nix:120:9:

          119|       [RoutingPolicyRule]
          120|       ${attrsToSection x.routingPolicyRuleConfig}
             |         ^
          121|     '') + flip concatMapStrings def.routes (x: ''

       … while calling 'attrsToSection'

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/nixos/lib/systemd-lib.nix:130:20:

          129|
          130|   attrsToSection = as:
             |                    ^
          131|     concatStrings (concatLists (mapAttrsToList (name: value:

       … from call site

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/nixos/lib/systemd-lib.nix:131:33:

          130|   attrsToSection = as:
          131|     concatStrings (concatLists (mapAttrsToList (name: value:
             |                                 ^
          132|       map (x: ''

       … while calling 'mapAttrsToList'

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/lib/attrsets.nix:614:5:

          613|     # Attribute set to map over.
          614|     attrs:
             |     ^
          615|     map (name: f name attrs.${name}) (attrNames attrs);

       … while calling 'g'

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/lib/attrsets.nix:701:19:

          700|           g =
          701|             name: value:
             |                   ^
          702|             if isAttrs value && cond value

       … from call site

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/lib/attrsets.nix:704:20:

          703|               then recurse (path ++ [name]) value
          704|               else f (path ++ [name]) value;
             |                    ^
          705|         in mapAttrs g;

       … while calling anonymous lambda

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `systemd.network.networks."30-applications".routingPolicyRules."[definition 3-entry 1]".routingPolicyRuleConfig':

       … while calling anonymous lambda

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/lib/modules.nix:844:17:

          843|       if isDefined then
          844|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |                 ^
          845|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … from call site

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/lib/modules.nix:844:22:

          843|       if isDefined then
          844|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |                      ^
          845|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … while calling 'check'

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/lib/types.nix:930:55:

          929|     # Augment the given type with an additional type check function.
          930|     addCheck = elemType: check: elemType // { check = x: elemType.check x && check x; };
             |                                                       ^
          931|

       … from call site

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/lib/types.nix:930:78:

          929|     # Augment the given type with an additional type check function.
          930|     addCheck = elemType: check: elemType // { check = x: elemType.check x && check x; };
             |                                                                              ^
          931|

       … while calling 'checkUnitConfig'

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/nixos/lib/systemd-lib.nix:112:36:

          111|
          112|   checkUnitConfig = group: checks: attrs: let
             |                                    ^
          113|     # We're applied at the top-level type (attrsOf unitOption), so the actual

       … while calling anonymous lambda

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/nixos/lib/systemd-lib.nix:121:25:

          120|     )) attrs;
          121|     errors = concatMap (c: c group defs) checks;
             |                         ^
          122|   in if errors == [] then true

       … from call site

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/nixos/lib/systemd-lib.nix:121:28:

          120|     )) attrs;
          121|     errors = concatMap (c: c group defs) checks;
             |                            ^
          122|   in if errors == [] then true

       … while calling 'assertRange'

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/nixos/lib/systemd-lib.nix:95:40:

           94|
           95|   assertRange = name: min: max: group: attr:
             |                                        ^
           96|     optional (attr ? ${name} && !(min <= attr.${name} && max >= attr.${name}))

       … from call site

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/nixos/lib/systemd-lib.nix:96:5:

           95|   assertRange = name: min: max: group: attr:
           96|     optional (attr ? ${name} && !(min <= attr.${name} && max >= attr.${name}))
             |     ^
           97|       "Systemd ${group} field `${name}' is outside the range [${toString min},${toString max}]";

       … while calling 'optional'

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/lib/lists.nix:359:20:

          358|   */
          359|   optional = cond: elem: if cond then [elem] else [];
             |                    ^
          360|

       error: cannot compare a string with an integer
```
### Notify maintainers

Notifying @picnoir as result of git blame looking for first substantial change containing this code.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.78, NixOS, 23.11 (Tapir), 23.11.20240218.e0da498`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306775

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pay-respects: add `runtimeRules` and `aiIntegration` options
Date: Sat, 25 Jan 2025 15:41:31 +0000
Message-ID: <357425.rc1929565227@nixpkgs.nixlore.dev>
In-Reply-To: <357425.patch.0b329e444e09@nixpkgs.nixlore.dev>
References: <357425@nixpkgs.nixlore.dev> <357425.patch.0b329e444e09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357425#discussion_r1929565227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/pay-respects.nix b/nixos/modules/programs/pay-respects.nix
> @@ -7,32 +7,72 @@
> [...]
> +    str
> +    submodule
> +    ;
> +
>    cfg = config.programs.pay-respects;
>  
> +  settingsFormat = pkgs.formats.toml { };
> +  inherit (settingsFormat) generate type;

This line breaks evaluation of my config because it is now no longer possible to have nixpkgs.overlays behind a lib.mkIf without causing an infinite recursion.

```
error:
       … while calling the 'seq' builtin
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:334:18:
          333|         options = checked options;
          334|         config = checked (removeAttrs config [ "_module" ]);
             |                  ^
          335|         _module = checked (config._module);

       … while evaluating a branch condition
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:273:9:
          272|       checkUnmatched =
          273|         if config._module.check && config._module.freeformType == null && merged.unmatchedDefns != [] then
             |         ^
          274|           let

       … in the left operand of the AND (&&) operator
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:273:72:
          272|       checkUnmatched =
          273|         if config._module.check && config._module.freeformType == null && merged.unmatchedDefns != [] then
             |                                                                        ^
          274|           let

       … in the left operand of the AND (&&) operator
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:273:33:
          272|       checkUnmatched =
          273|         if config._module.check && config._module.freeformType == null && merged.unmatchedDefns != [] then
             |                                 ^
          274|           let

       … from call site
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:273:12:
          272|       checkUnmatched =
          273|         if config._module.check && config._module.freeformType == null && merged.unmatchedDefns != [] then
             |            ^
          274|           let

       … while calling anonymous lambda
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/attrsets.nix:1204:18:
         1203|         mapAttrs
         1204|           (name: value:
             |                  ^
         1205|             if isAttrs value && cond value

       … from call site
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/attrsets.nix:1207:18:
         1206|             then recurse (path ++ [ name ]) value
         1207|             else f (path ++ [ name ]) value);
             |                  ^
         1208|     in

       … while calling anonymous lambda
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:254:72:
          253|           # For definitions that have an associated option
          254|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          255|

       … while evaluating the attribute 'value'
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:846:9:
          845|     in warnDeprecation opt //
          846|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          847|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `_module.check':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:881:5:
          880|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          881|     mergedValue =
             |     ^
          882|       if isDefined then

       … while evaluating a branch condition
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:882:7:
          881|     mergedValue =
          882|       if isDefined then
             |       ^
          883|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal

       … while evaluating the attribute 'values'
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:875:9:
          874|       in {
          875|         values = defs''';
             |         ^
          876|         inherit (defs'') highestPrio;

       … while evaluating a branch condition
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:871:11:
          870|           # Avoid sorting if we don't have to.
          871|           if any (def: def.value._type or "" == "order") defs''.values
             |           ^
          872|           then sortProperties defs''.values

       … while calling the 'any' builtin
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:871:14:
          870|           # Avoid sorting if we don't have to.
          871|           if any (def: def.value._type or "" == "order") defs''.values
             |              ^
          872|           then sortProperties defs''.values

       … while evaluating the attribute 'values'
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:974:7:
          973|     in {
          974|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          975|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:974:16:
          973|     in {
          974|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |                ^
          975|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:861:17:
          860|         # Process mkMerge and mkIf properties.
          861|         defs' = concatMap (m:
             |                 ^
          862|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling anonymous lambda
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:861:28:
          860|         # Process mkMerge and mkIf properties.
          861|         defs' = concatMap (m:
             |                            ^
          862|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling the 'map' builtin
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:862:11:
          861|         defs' = concatMap (m:
          862|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |           ^
          863|         ) defs;

       … while evaluating definitions from `/nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/nixos/modules/rename.nix':

       … from call site
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:862:128:
          861|         defs' = concatMap (m:
          862|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                ^
          863|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:933:25:
          932|   */
          933|   dischargeProperties = def:
             |                         ^
          934|     if def._type or "" == "merge" then

       … from call site
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:939:11:
          938|         if def.condition then
          939|           dischargeProperties def.content
             |           ^
          940|         else

       … while calling 'dischargeProperties'
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:933:25:
          932|   */
          933|   dischargeProperties = def:
             |                         ^
          934|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:937:7:
          936|     else if def._type or "" == "if" then
          937|       if isBool def.condition then
             |       ^
          938|         if def.condition then

       … while calling the 'isBool' builtin
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:937:10:
          936|     else if def._type or "" == "if" then
          937|       if isBool def.condition then
             |          ^
          938|         if def.condition then

       … while evaluating the attribute 'condition'
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:1038:15:
         1037|     { _type = "if";
         1038|       inherit condition content;
             |               ^
         1039|     };

       … while evaluating the attribute 'condition'
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:1038:15:
         1037|     { _type = "if";
         1038|       inherit condition content;
             |               ^
         1039|     };

       … while evaluating the attribute 'condition'
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:1038:15:
         1037|     { _type = "if";
         1038|       inherit condition content;
             |               ^
         1039|     };

       … in the right operand of the AND (&&) operator
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:1110:27:
         1109|   mkAliasIfDef = option:
         1110|     mkIf (isOption option && option.isDefined);
             |                           ^
         1111|

       … while evaluating the attribute 'isDefined'
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:851:23:
          850|         definitionsWithLocations = res.defsFinal;
          851|         inherit (res) isDefined;
             |                       ^
          852|         # This allows options to be correctly displayed using `${options.path.to.it}`

       … while evaluating the attribute 'isDefined'
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:891:5:
          890|
          891|     isDefined = defsFinal != [];
             |     ^
          892|

       (6 duplicate frames omitted)

       … while calling the 'zipAttrsWith' builtin
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:608:9:
          607|       rawDefinitionsByName =
          608|         zipAttrsWith
             |         ^
          609|           (n: concatLists)

       … while calling the 'map' builtin
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:610:12:
          609|           (n: concatLists)
          610|           (map
             |            ^
          611|             (module:

       … in the condition of the assert statement
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:574:9:
          573|       checkedConfigs =
          574|         assert
             |         ^
          575|           all

       … while calling the 'all' builtin
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:575:11:
          574|         assert
          575|           all
             |           ^
          576|             (c:

       … while calling the 'concatLists' builtin
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:640:19:
          639|           loc = prefix ++ [name];
          640|           defns = pushedDownDefinitionsByName.${name} or [];
             |                   ^
          641|           defns' = rawDefinitionsByName.${name} or [];

       … while calling anonymous lambda
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:600:21:
          599|               mapAttrs
          600|                 (n: value:
             |                     ^
          601|                   map (config: { inherit (module) file; inherit config; }) (pushDownProperties value)

       … while calling the 'map' builtin
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:601:19:
          600|                 (n: value:
          601|                   map (config: { inherit (module) file; inherit config; }) (pushDownProperties value)
             |                   ^
          602|                 )

       … from call site
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:601:77:
          600|                 (n: value:
          601|                   map (config: { inherit (module) file; inherit config; }) (pushDownProperties value)
             |                                                                             ^
          602|                 )

       … while calling 'pushDownProperties'
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:913:24:
          912|   */
          913|   pushDownProperties = cfg:
             |                        ^
          914|     if cfg._type or "" == "merge" then

       … while calling the 'map' builtin
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:917:7:
          916|     else if cfg._type or "" == "if" then
          917|       map (mapAttrs (n: v: mkIf cfg.condition v)) (pushDownProperties cfg.content)
             |       ^
          918|     else if cfg._type or "" == "override" then

       … from call site
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:917:52:
          916|     else if cfg._type or "" == "if" then
          917|       map (mapAttrs (n: v: mkIf cfg.condition v)) (pushDownProperties cfg.content)
             |                                                    ^
          918|     else if cfg._type or "" == "override" then

       … while calling 'pushDownProperties'
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:913:24:
          912|   */
          913|   pushDownProperties = cfg:
             |                        ^
          914|     if cfg._type or "" == "merge" then

       … while calling the 'concatMap' builtin
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:915:7:
          914|     if cfg._type or "" == "merge" then
          915|       concatMap pushDownProperties cfg.contents
             |       ^
          916|     else if cfg._type or "" == "if" then

       … while evaluating the attribute 'contents'
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:1048:15:
         1047|     { _type = "merge";
         1048|       inherit contents;
             |               ^
         1049|     };

       … while calling the 'map' builtin
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/nixos/modules/programs/pay-respects.nix:178:10:
          177|       ]
          178|       ++ map (rule: {
             |          ^
          179|         etc."xdg/pay-respects/rules/${rule.command}.toml".source = generate "${rule.command}.toml" rule;

       … from call site
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/nixos/modules/programs/pay-respects.nix:180:10:
          179|         etc."xdg/pay-respects/rules/${rule.command}.toml".source = generate "${rule.command}.toml" rule;
          180|       }) cfg.runtimeRules
             |          ^
          181|     );

       … while calling anonymous lambda
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/attrsets.nix:1204:18:
         1203|         mapAttrs
         1204|           (name: value:
             |                  ^
         1205|             if isAttrs value && cond value

       … while evaluating a branch condition
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/attrsets.nix:1205:13:
         1204|           (name: value:
         1205|             if isAttrs value && cond value
             |             ^
         1206|             then recurse (path ++ [ name ]) value

       … in the left operand of the AND (&&) operator
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/attrsets.nix:1205:30:
         1204|           (name: value:
         1205|             if isAttrs value && cond value
             |                              ^
         1206|             then recurse (path ++ [ name ]) value

       … while calling the 'isAttrs' builtin
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/attrsets.nix:1205:16:
         1204|           (name: value:
         1205|             if isAttrs value && cond value
             |                ^
         1206|             then recurse (path ++ [ name ]) value

       … while calling anonymous lambda
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:683:37:
          682|
          683|       matchedOptions = mapAttrs (n: v: v.matchedOptions) resultsByName;
             |                                     ^
          684|

       … while evaluating the attribute 'matchedOptions'
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:653:15:
          652|             in {
          653|               matchedOptions = evalOptionValue loc opt defns';
             |               ^
          654|               unmatchedDefns = [];

       … from call site
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:653:32:
          652|             in {
          653|               matchedOptions = evalOptionValue loc opt defns';
             |                                ^
          654|               unmatchedDefns = [];

       … while calling 'evalOptionValue'
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:817:31:
          816|      config value. */
          817|   evalOptionValue = loc: opt: defs:
             |                               ^
          818|     let

       … in the left operand of the update (//) operator
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:845:28:
          844|
          845|     in warnDeprecation opt //
             |                            ^
          846|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;

       … from call site
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:842:9:
          841|       warnDeprecation =
          842|         warnIf (opt.type.deprecationMessage != null)
             |         ^
          843|           "The type `types.${opt.type.name}' of option `${showOption loc}' defined in ${showFiles opt.declarations} is deprecated. ${opt.type.deprecationMessage}";

       … while calling 'warnIf'
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/trivial.nix:832:18:
          831|   */
          832|   warnIf = cond: msg: if cond then warn msg else x: x;
             |                  ^
          833|

       … while evaluating a branch condition
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/trivial.nix:832:23:
          831|   */
          832|   warnIf = cond: msg: if cond then warn msg else x: x;
             |                       ^
          833|

       … from call site
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:651:23:
          650|           if length optionDecls == length decls then
          651|             let opt = fixupOptionType loc (mergeOptionDecls loc decls);
             |                       ^
          652|             in {

       … while calling 'fixupOptionType'
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:994:26:
          993|   # TODO: Merge this into mergeOptionDecls
          994|   fixupOptionType = loc: opt:
             |                          ^
          995|     if opt.type.getSubModules or null == null

       … while evaluating a branch condition
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:995:5:
          994|   fixupOptionType = loc: opt:
          995|     if opt.type.getSubModules or null == null
             |     ^
          996|     then opt // { type = opt.type or types.unspecified; }

       … while evaluating the attribute 'type.getSubModules'
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/types.nix:229:51:
          228|       inherit
          229|         name check merge emptyValue getSubOptions getSubModules substSubModules
             |                                                   ^
          230|         typeMerge functor deprecationMessage nestedTypes descriptionClass;

       … from call site
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/nixos/modules/programs/pay-respects.nix:34:20:
           33|
           34|   settingsFormat = pkgs.formats.toml { };
             |                    ^
           35|   inherit (settingsFormat) generate type;

       … while calling anonymous lambda
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:513:35:
          512|       context = name: ''while evaluating the module argument `${name}' in "${key}":'';
          513|       extraArgs = mapAttrs (name: _:
             |                                   ^
          514|         addErrorContext (context name)

       … while evaluating the module argument `pkgs' in "/nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/nixos/modules/programs/pay-respects.nix":

       … from call site
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:515:28:
          514|         addErrorContext (context name)
          515|           (args.${name} or config._module.args.${name})
             |                            ^
          516|       ) (functionArgs f);

       … while calling anonymous lambda
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/types.nix:669:31:
          668|         loc: defs:
          669|           zipAttrsWith (name: defs:
             |                               ^
          670|             let merged = mergeDefinitions (loc ++ [name]) elemType defs;

       … while evaluating the attribute 'optionalValue.value'
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:893:5:
          892|
          893|     optionalValue =
             |     ^
          894|       if isDefined then { value = mergedValue; }

       … while evaluating a branch condition
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:894:7:
          893|     optionalValue =
          894|       if isDefined then { value = mergedValue; }
             |       ^
          895|       else {};

       … while evaluating the attribute 'values'
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:875:9:
          874|       in {
          875|         values = defs''';
             |         ^
          876|         inherit (defs'') highestPrio;

       … while evaluating a branch condition
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:871:11:
          870|           # Avoid sorting if we don't have to.
          871|           if any (def: def.value._type or "" == "order") defs''.values
             |           ^
          872|           then sortProperties defs''.values

       … while calling the 'any' builtin
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:871:14:
          870|           # Avoid sorting if we don't have to.
          871|           if any (def: def.value._type or "" == "order") defs''.values
             |              ^
          872|           then sortProperties defs''.values

       … while calling anonymous lambda
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:871:19:
          870|           # Avoid sorting if we don't have to.
          871|           if any (def: def.value._type or "" == "order") defs''.values
             |                   ^
          872|           then sortProperties defs''.values

       … while evaluating the attribute 'value._type'
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:972:73:
          971|       highestPrio = foldl' (prio: def: min (getPrio def) prio) 9999 defs;
          972|       strip = def: if def.value._type or "" == "override" then def // { value = def.value.content; } else def;
             |                                                                         ^
          973|     in {

       … while evaluating the attribute 'value.content'
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:1053:24:
         1052|     { _type = "override";
         1053|       inherit priority content;
             |                        ^
         1054|     };

       … from call site
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/nixos/modules/misc/nixpkgs.nix:88:7:
           87|       in
           88|       import ../../.. (
             |       ^
           89|         {

       … while calling anonymous lambda
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/pkgs/top-level/impure.nix:14:1:
           13|
           14| { # We put legacy `system` into `localSystem`, if `localSystem` was not passed.
             | ^
           15|   # If neither is passed, assume we are building packages on the current

       … from call site
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/pkgs/top-level/impure.nix:87:1:
           86|
           87| import ./. (builtins.removeAttrs args [ "system" ] // {
             | ^
           88|   inherit config overlays localSystem;

       … while calling anonymous lambda
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/pkgs/top-level/default.nix:19:1:
           18|
           19| { # The system packages will be built on. See the manual for the
             | ^
           20|   # subtle division of labor between these two `*System`s and the three

       … from call site
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/pkgs/top-level/default.nix:76:5:
           75|   checked =
           76|     throwIfNot (lib.isList overlays) "The overlays argument to nixpkgs must be a list."
             |     ^
           77|     lib.foldr (x: throwIfNot (lib.isFunction x) "All overlays passed to nixpkgs must be functions.") (r: r) overlays

       … while calling 'throwIfNot'
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/trivial.nix:902:22:
          901|   */
          902|   throwIfNot = cond: msg: if cond then x: x else throw msg;
             |                      ^
          903|

       … while evaluating a branch condition
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/trivial.nix:902:27:
          901|   */
          902|   throwIfNot = cond: msg: if cond then x: x else throw msg;
             |                           ^
          903|

       … while calling the 'isList' builtin
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/pkgs/top-level/default.nix:76:17:
           75|   checked =
           76|     throwIfNot (lib.isList overlays) "The overlays argument to nixpkgs must be a list."
             |                 ^
           77|     lib.foldr (x: throwIfNot (lib.isFunction x) "All overlays passed to nixpkgs must be functions.") (r: r) overlays

       … from call site
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/nixos/modules/misc/nixpkgs.nix:90:32:
           89|         {
           90|           inherit (cfg) config overlays;
             |                                ^
           91|         }

       … while calling anonymous lambda
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/attrsets.nix:1204:18:
         1203|         mapAttrs
         1204|           (name: value:
             |                  ^
         1205|             if isAttrs value && cond value

       … from call site
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/attrsets.nix:1207:18:
         1206|             then recurse (path ++ [ name ]) value
         1207|             else f (path ++ [ name ]) value);
             |                  ^
         1208|     in

       … while calling anonymous lambda
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:254:72:
          253|           # For definitions that have an associated option
          254|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          255|

       … while evaluating the attribute 'value'
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:846:9:
          845|     in warnDeprecation opt //
          846|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          847|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `nixpkgs.overlays':

       (10 duplicate frames omitted)

       … while evaluating definitions from `/nix/store/2qffhg1bp1rpyw8ca6aflryfs6sa3r7z-source/modules/no-graphics-packages.nix':

       (7 duplicate frames omitted)

       … from call site
         at /nix/store/2qffhg1bp1rpyw8ca6aflryfs6sa3r7z-source/modules/no-graphics-packages.nix:27:21:
           26|
           27|   config = lib.mkIf config.environment.noGraphicsPackages {
             |                     ^
           28|     assertions = [

       … while calling anonymous lambda
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/attrsets.nix:1204:18:
         1203|         mapAttrs
         1204|           (name: value:
             |                  ^
         1205|             if isAttrs value && cond value

       … from call site
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/attrsets.nix:1207:18:
         1206|             then recurse (path ++ [ name ]) value
         1207|             else f (path ++ [ name ]) value);
             |                  ^
         1208|     in

       … while calling anonymous lambda
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:254:72:
          253|           # For definitions that have an associated option
          254|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          255|

       … while evaluating the attribute 'value'
         at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:846:9:
          845|     in warnDeprecation opt //
          846|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          847|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `environment.noGraphicsPackages':

       (8 duplicate frames omitted)

       error: infinite recursion encountered
       at /nix/store/nyrf4ja77xfz272h02lhfvkw878w85vw-source/lib/modules.nix:641:20:
          640|           defns = pushedDownDefinitionsByName.${name} or [];
          641|           defns' = rawDefinitionsByName.${name} or [];
             |                    ^
          642|           optionDecls = filter
```

From: "ndean-bdaii" <ndean-bdaii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug] Custom tree-sitter grammars broken
Date: Mon, 18 Nov 2024 18:15:47 +0000
Message-ID: <356274.c2483787530@nixpkgs.nixlore.dev>
In-Reply-To: <356274@nixpkgs.nixlore.dev>
References: <356274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356274#issuecomment-2483787530
X-GitHub-Login: ndean-bdaii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is my current `--show-trace`:
```

 ✘  ~  switch -- --show-trace
warning: Git tree '/home/ndean/projects/ops-dotfiles' is dirty
> Building home configuration
warning: Git tree '/home/ndean/projects/ops-dotfiles' is dirty
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'home-manager-generation'
         whose name attribute is located at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/build-support/trivial-builders/default.nix:59:17:
           58|         enableParallelBuilding = true;
           59|         inherit buildCommand name;
             |                 ^
           60|         passAsFile = [ "buildCommand" ]

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:19:19:
           18|       value = commonAttrs // {
           19|         outPath = builtins.getAttr outputName strict;
             |                   ^
           20|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'activation-script'
         whose name attribute is located at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'text' of derivation 'activation-script'
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/build-support/trivial-builders/default.nix:102:17:
          101|       ({
          102|         inherit text executable checkPhase allowSubstitutes preferLocalBuild;
             |                 ^
          103|         passAsFile = [ "text" ]

       … while calling the 'concatStringsSep' builtin
         at /nix/store/0z9iacpi5fl8r7rkc8wqsvwfc6aa6ag9-source/modules/home-environment.nix:674:13:
          673|           if sortedCommands ? result then
          674|             concatStringsSep "\n" (map mkCmd sortedCommands.result)
             |             ^
          675|           else

       … while calling 'mkCmd'
         at /nix/store/0z9iacpi5fl8r7rkc8wqsvwfc6aa6ag9-source/modules/home-environment.nix:667:17:
          666|       let
          667|         mkCmd = res: ''
             |                 ^
          668|             _iNote "Activating %s" "${res.name}"

       … while evaluating the attribute 'data'
         at /nix/store/0z9iacpi5fl8r7rkc8wqsvwfc6aa6ag9-source/modules/lib/dag.nix:89:43:
           88|     in if sorted ? result then {
           89|       result = map (v: { inherit (v) name data; }) sorted.result;
             |                                           ^
           90|     } else

       … while evaluating the attribute 'data'
         at /nix/store/0z9iacpi5fl8r7rkc8wqsvwfc6aa6ag9-source/modules/lib/dag.nix:83:9:
           82|         name = n;
           83|         data = v.data;
             |         ^
           84|         after = v.after ++ dagBefore dag n;

       … from call site
         at /nix/store/0z9iacpi5fl8r7rkc8wqsvwfc6aa6ag9-source/modules/lib/dag.nix:83:16:
           82|         name = n;
           83|         data = v.data;
             |                ^
           84|         after = v.after ++ dagBefore dag n;

       … while calling anonymous lambda
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/attrsets.nix:1204:18:
         1203|         mapAttrs
         1204|           (name: value:
             |                  ^
         1205|             if isAttrs value && cond value

       … from call site
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/attrsets.nix:1207:18:
         1206|             then recurse (path ++ [ name ]) value
         1207|             else f (path ++ [ name ]) value);
             |                  ^
         1208|     in

       … while calling anonymous lambda
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/modules.nix:254:72:
          253|           # For definitions that have an associated option
          254|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          255|

       … while evaluating the attribute 'value'
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/modules.nix:816:9:
          815|     in warnDeprecation opt //
          816|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          817|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `home.activation.installPackages.data':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/modules.nix:851:5:
          850|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          851|     mergedValue =
             |     ^
          852|       if isDefined then

       … while evaluating a branch condition
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/modules.nix:852:7:
          851|     mergedValue =
          852|       if isDefined then
             |       ^
          853|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal

       … while evaluating the attribute 'values'
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/modules.nix:845:9:
          844|       in {
          845|         values = defs''';
             |         ^
          846|         inherit (defs'') highestPrio;

       … while evaluating a branch condition
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/modules.nix:841:11:
          840|           # Avoid sorting if we don't have to.
          841|           if any (def: def.value._type or "" == "order") defs''.values
             |           ^
          842|           then sortProperties defs''.values

       … while calling the 'any' builtin
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/modules.nix:841:14:
          840|           # Avoid sorting if we don't have to.
          841|           if any (def: def.value._type or "" == "order") defs''.values
             |              ^
          842|           then sortProperties defs''.values

       … while evaluating the attribute 'values'
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/modules.nix:944:7:
          943|     in {
          944|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          945|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/modules.nix:944:16:
          943|     in {
          944|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |                ^
          945|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/modules.nix:831:17:
          830|         # Process mkMerge and mkIf properties.
          831|         defs' = concatMap (m:
             |                 ^
          832|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling anonymous lambda
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/modules.nix:831:28:
          830|         # Process mkMerge and mkIf properties.
          831|         defs' = concatMap (m:
             |                            ^
          832|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling the 'map' builtin
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/modules.nix:832:11:
          831|         defs' = concatMap (m:
          832|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |           ^
          833|         ) defs;

       … while evaluating definitions from `/nix/store/0z9iacpi5fl8r7rkc8wqsvwfc6aa6ag9-source/modules/home-environment.nix':

       … from call site
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/modules.nix:832:128:
          831|         defs' = concatMap (m:
          832|           map (value: { inherit (m) file; inherit value; }) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                ^
          833|         ) defs;

       … while calling 'dischargeProperties'
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/modules.nix:903:25:
          902|   */
          903|   dischargeProperties = def:
             |                         ^
          904|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/modules.nix:904:5:
          903|   dischargeProperties = def:
          904|     if def._type or "" == "merge" then
             |     ^
          905|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/modules.nix:614:53:
          613|                 (n: value:
          614|                   [{ inherit (module) file; inherit value; }]
             |                                                     ^
          615|                 )

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:19:19:
           18|       value = commonAttrs // {
           19|         outPath = builtins.getAttr outputName strict;
             |                   ^
           20|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'home-manager-path'
         whose name attribute is located at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'passAsFile' of derivation 'home-manager-path'
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/build-support/trivial-builders/default.nix:60:9:
           59|         inherit buildCommand name;
           60|         passAsFile = [ "buildCommand" ]
             |         ^
           61|           ++ (derivationArgs.passAsFile or [ ]);

       … while evaluating the attribute 'passAsFile'
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/build-support/buildenv/default.nix:87:5:
           86|     # XXX: The size is somewhat arbitrary
           87|     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
             |     ^
           88|   }

       … while evaluating a branch condition
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/build-support/buildenv/default.nix:87:18:
           86|     # XXX: The size is somewhat arbitrary
           87|     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
             |                  ^
           88|   }

       … in the argument of the not operator
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/build-support/buildenv/default.nix:87:48:
           86|     # XXX: The size is somewhat arbitrary
           87|     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
             |                                                ^
           88|   }

       … while calling the 'lessThan' builtin
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/build-support/buildenv/default.nix:87:48:
           86|     # XXX: The size is somewhat arbitrary
           87|     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
             |                                                ^
           88|   }

       … while calling the 'stringLength' builtin
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/build-support/buildenv/default.nix:87:21:
           86|     # XXX: The size is somewhat arbitrary
           87|     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
             |                     ^
           88|   }

       … while calling the 'toJSON' builtin
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/build-support/buildenv/default.nix:82:12:
           81|             nativeBuildInputs buildInputs;
           82|     pkgs = builtins.toJSON chosenOutputs;
             |            ^
           83|     extraPathsFrom = lib.optional includeClosures (writeClosure pathsForClosure);

       … while evaluating list element at index 66

       … while evaluating attribute 'paths'
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/build-support/buildenv/default.nix:57:5:
           56|   chosenOutputs = map (drv: {
           57|     paths =
             |     ^
           58|       # First add the usual output(s): respect if user has chosen explicitly,

       … while evaluating list element at index 0
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/build-support/buildenv/default.nix:57:5:
           56|   chosenOutputs = map (drv: {
           57|     paths =
             |     ^
           58|       # First add the usual output(s): respect if user has chosen explicitly,

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:19:19:
           18|       value = commonAttrs // {
           19|         outPath = builtins.getAttr outputName strict;
             |                   ^
           20|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'neovim-0.10.2'
         whose name attribute is located at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'generatedWrapperArgs' of derivation 'neovim-0.10.2'
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/neovim/wrapper.nix:160:27:
          159|       inherit python3Env rubyEnv;
          160|       inherit wrapperArgs generatedWrapperArgs;
             |                           ^
          161|       luaRcContent = rcContent;

       … while evaluating list element at index 3

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:19:19:
           18|       value = commonAttrs // {
           19|         outPath = builtins.getAttr outputName strict;
             |                   ^
           20|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'vim-pack-dir'
         whose name attribute is located at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'passAsFile' of derivation 'vim-pack-dir'
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/build-support/trivial-builders/default.nix:60:9:
           59|         inherit buildCommand name;
           60|         passAsFile = [ "buildCommand" ]
             |         ^
           61|           ++ (derivationArgs.passAsFile or [ ]);

       (6 duplicate frames omitted)

       … while calling the 'map' builtin
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/build-support/buildenv/default.nix:56:19:
           55| let
           56|   chosenOutputs = map (drv: {
             |                   ^
           57|     paths =

       … from call site
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/vim/plugins/vim-utils.nix:206:16:
          205|       name = "vim-pack-dir";
          206|       paths = (lib.flatten (lib.mapAttrsToList packageLinks packages));
             |                ^
          207|     };

       … while calling 'flatten'
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/lists.nix:431:13:
          430|   */
          431|   flatten = x:
             |             ^
          432|     if isList x

       … while calling the 'concatMap' builtin
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/lists.nix:433:10:
          432|     if isList x
          433|     then concatMap (y: flatten y) x
             |          ^
          434|     else [x];

       … while calling anonymous lambda
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/lists.nix:433:21:
          432|     if isList x
          433|     then concatMap (y: flatten y) x
             |                     ^
          434|     else [x];

       … from call site
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/lists.nix:433:24:
          432|     if isList x
          433|     then concatMap (y: flatten y) x
             |                        ^
          434|     else [x];

       … while calling 'flatten'
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/lists.nix:431:13:
          430|   */
          431|   flatten = x:
             |             ^
          432|     if isList x

       … while evaluating a branch condition
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/lists.nix:432:5:
          431|   flatten = x:
          432|     if isList x
             |     ^
          433|     then concatMap (y: flatten y) x

       … while calling the 'isList' builtin
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/lists.nix:432:8:
          431|   flatten = x:
          432|     if isList x
             |        ^
          433|     then concatMap (y: flatten y) x

       … while calling anonymous lambda
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/attrsets.nix:1095:10:
         1094|     attrs:
         1095|     map (name: f name attrs.${name}) (attrNames attrs);
             |          ^
         1096|

       … from call site
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/attrsets.nix:1095:16:
         1094|     attrs:
         1095|     map (name: f name attrs.${name}) (attrNames attrs);
             |                ^
         1096|

       … while calling 'packageLinks'
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/vim/plugins/vim-utils.nix:178:33:
          177|   let
          178|     packageLinks = packageName: {start ? [], opt ? []}:
             |                                 ^
          179|     let

       … from call site
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/vim/plugins/vim-utils.nix:202:38:
          201|     in
          202|       [ packdirStart packdirOpt ] ++ lib.optional (allPython3Dependencies python3.pkgs != []) python3link;
             |                                      ^
          203|   in

       … while calling 'optional'
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/lists.nix:784:20:
          783|   */
          784|   optional = cond: elem: if cond then [elem] else [];
             |                    ^
          785|

       … while evaluating a branch condition
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/lists.nix:784:26:
          783|   */
          784|   optional = cond: elem: if cond then [elem] else [];
             |                          ^
          785|

       … from call site
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/vim/plugins/vim-utils.nix:202:52:
          201|     in
          202|       [ packdirStart packdirOpt ] ++ lib.optional (allPython3Dependencies python3.pkgs != []) python3link;
             |                                                    ^
          203|   in

       … while calling 'allPython3Dependencies'
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/vim/plugins/vim-utils.nix:187:32:
          186|       allPlugins = lib.unique (startWithDeps ++ depsOfOptionalPlugins);
          187|       allPython3Dependencies = ps:
             |                                ^
          188|         lib.flatten (builtins.map (plugin: (plugin.python3Dependencies or (_: [])) ps) allPlugins);

       … from call site
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/vim/plugins/vim-utils.nix:188:9:
          187|       allPython3Dependencies = ps:
          188|         lib.flatten (builtins.map (plugin: (plugin.python3Dependencies or (_: [])) ps) allPlugins);
             |         ^
          189|       python3Env = python3.withPackages allPython3Dependencies;

       … while calling 'flatten'
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/lists.nix:431:13:
          430|   */
          431|   flatten = x:
             |             ^
          432|     if isList x

       … while evaluating a branch condition
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/lists.nix:432:5:
          431|   flatten = x:
          432|     if isList x
             |     ^
          433|     then concatMap (y: flatten y) x

       … while calling the 'isList' builtin
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/lists.nix:432:8:
          431|   flatten = x:
          432|     if isList x
             |        ^
          433|     then concatMap (y: flatten y) x

       … while calling the 'map' builtin
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/vim/plugins/vim-utils.nix:188:22:
          187|       allPython3Dependencies = ps:
          188|         lib.flatten (builtins.map (plugin: (plugin.python3Dependencies or (_: [])) ps) allPlugins);
             |                      ^
          189|       python3Env = python3.withPackages allPython3Dependencies;

       … while calling the 'foldl'' builtin
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/vim/plugins/vim-utils.nix:186:20:
          185|       startWithDeps = findDependenciesRecursively start;
          186|       allPlugins = lib.unique (startWithDeps ++ depsOfOptionalPlugins);
             |                    ^
          187|       allPython3Dependencies = ps:

       … from call site
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/vim/plugins/vim-utils.nix:185:23:
          184|       depsOfOptionalPlugins = lib.subtractLists opt (findDependenciesRecursively opt);
          185|       startWithDeps = findDependenciesRecursively start;
             |                       ^
          186|       allPlugins = lib.unique (startWithDeps ++ depsOfOptionalPlugins);

       … while calling 'findDependenciesRecursively'
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/vim/plugins/vim-utils.nix:158:33:
          157|
          158|   findDependenciesRecursively = plugins: lib.concatMap transitiveClosure plugins;
             |                                 ^
          159|

       … while calling the 'concatMap' builtin
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/vim/plugins/vim-utils.nix:158:42:
          157|
          158|   findDependenciesRecursively = plugins: lib.concatMap transitiveClosure plugins;
             |                                          ^
          159|

       … while calling 'transitiveClosure'
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/vim/plugins/vim-utils.nix:153:23:
          152|   # transitive closure of plugin dependencies (plugin needs to be a derivation)
          153|   transitiveClosure = plugin:
             |                       ^
          154|     [ plugin ] ++ (

       … while calling the 'foldl'' builtin
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/vim/plugins/vim-utils.nix:155:7:
          154|     [ plugin ] ++ (
          155|       lib.unique (builtins.concatLists (map transitiveClosure plugin.dependencies or []))
             |       ^
          156|     );

       … while calling anonymous lambda
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/lists.nix:1793:25:
         1792|   */
         1793|   unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [];
             |                         ^
         1794|

       … while evaluating a branch condition
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/lists.nix:1793:28:
         1792|   */
         1793|   unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [];
             |                            ^
         1794|

       … while calling the 'elem' builtin
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/lists.nix:1793:31:
         1792|   */
         1793|   unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [];
             |                               ^
         1794|

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:19:19:
           18|       value = commonAttrs // {
           19|         outPath = builtins.getAttr outputName strict;
             |                   ^
           20|         drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'vimplugin-treesitter-grammar-norg'
         whose name attribute is located at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'installQueries' of derivation 'vimplugin-treesitter-grammar-norg'
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/neovim/utils.nix:210:7:
          209|       # See also https://github.com/NixOS/nixpkgs/pull/344849#issuecomment-2381447839
          210|       installQueries = !isNvimGrammar grammar;
             |       ^
          211|

       … in the argument of the not operator
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/neovim/utils.nix:210:25:
          209|       # See also https://github.com/NixOS/nixpkgs/pull/344849#issuecomment-2381447839
          210|       installQueries = !isNvimGrammar grammar;
             |                         ^
          211|

       … from call site
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/neovim/utils.nix:210:25:
          209|       # See also https://github.com/NixOS/nixpkgs/pull/344849#issuecomment-2381447839
          210|       installQueries = !isNvimGrammar grammar;
             |                         ^
          211|

       … while calling 'isNvimGrammar'
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/neovim/utils.nix:180:23:
          179|       nvimGrammars = lib.mapAttrsToList (name: value: value.origGrammar) vimPlugins.nvim-treesitter.grammarPlugins;
          180|       isNvimGrammar = x: builtins.elem x nvimGrammars;
             |                       ^
          181|

       … while calling the 'elem' builtin
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/neovim/utils.nix:180:26:
          179|       nvimGrammars = lib.mapAttrsToList (name: value: value.origGrammar) vimPlugins.nvim-treesitter.grammarPlugins;
          180|       isNvimGrammar = x: builtins.elem x nvimGrammars;
             |                          ^
          181|

       … while calling anonymous lambda
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/attrsets.nix:1095:10:
         1094|     attrs:
         1095|     map (name: f name attrs.${name}) (attrNames attrs);
             |          ^
         1096|

       … from call site
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/attrsets.nix:1095:16:
         1094|     attrs:
         1095|     map (name: f name attrs.${name}) (attrNames attrs);
             |                ^
         1096|

       … while calling anonymous lambda
         at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/neovim/utils.nix:179:48:
          178|
          179|       nvimGrammars = lib.mapAttrsToList (name: value: value.origGrammar) vimPlugins.nvim-treesitter.grammarPlugins;
             |                                                ^
          180|       isNvimGrammar = x: builtins.elem x nvimGrammars;

       error: attribute 'origGrammar' missing
       at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/neovim/utils.nix:179:55:
          178|
          179|       nvimGrammars = lib.mapAttrsToList (name: value: value.origGrammar) vimPlugins.nvim-treesitter.grammarPlugins;
             |                                                       ^
          180|       isNvimGrammar = x: builtins.elem x nvimGrammars;
┏━ 1 Errors: 
 ⋮ 
┃          at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/neovim/utils.nix:210:25:
┃           209|       # See also https://github.com/NixOS/nixpkgs/pull/344849#issuecomment-2381447839
┃           210|       installQueries = !isNvimGrammar grammar;
┃              |                         ^
┃           211|
┃ 
┃        … from call site
┃          at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/neovim/utils.nix:210:25:
┃           209|       # See also https://github.com/NixOS/nixpkgs/pull/344849#issuecomment-2381447839
┃           210|       installQueries = !isNvimGrammar grammar;
┃              |                         ^
┃           211|
┃ 
┃        … while calling 'isNvimGrammar'
┃          at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/neovim/utils.nix:180:23:
┃           179|       nvimGrammars = lib.mapAttrsToList (name: value: value.origGrammar) vimPlugins.nvim-treesitter.grammarPlugins;
┃           180|       isNvimGrammar = x: builtins.elem x nvimGrammars;
┃              |                       ^
┃           181|
┃ 
┃        … while calling the 'elem' builtin
┃          at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/neovim/utils.nix:180:26:
┃           179|       nvimGrammars = lib.mapAttrsToList (name: value: value.origGrammar) vimPlugins.nvim-treesitter.grammarPlugins;
┃           180|       isNvimGrammar = x: builtins.elem x nvimGrammars;
┃              |                          ^
┃           181|
┃ 
┃        … while calling anonymous lambda
┃          at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/attrsets.nix:1095:10:
┃          1094|     attrs:
┃          1095|     map (name: f name attrs.${name}) (attrNames attrs);
┃              |          ^
┃          1096|
┃ 
┃        … from call site
┃          at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/lib/attrsets.nix:1095:16:
┃          1094|     attrs:
┃          1095|     map (name: f name attrs.${name}) (attrNames attrs);
┃              |                ^
┃          1096|
┃ 
┃        … while calling anonymous lambda
┃          at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/neovim/utils.nix:179:48:
┃           178|
┃           179|       nvimGrammars = lib.mapAttrsToList (name: value: value.origGrammar) vimPlugins.nvim-treesitter.grammarPlugins;
┃              |                                                ^
┃           180|       isNvimGrammar = x: builtins.elem x nvimGrammars;
┃ 
┃        error: attribute 'origGrammar' missing
┃        at /nix/store/n1g84klfb0h3bpwyvc59lcy5ca58h36w-source/pkgs/applications/editors/neovim/utils.nix:179:55:
┃           178|
┃           179|       nvimGrammars = lib.mapAttrsToList (name: value: value.origGrammar) vimPlugins.nvim-treesitter.grammarPlugins;
┃              |                                                       ^
┃           180|       isNvimGrammar = x: builtins.elem x nvimGrammars;
┣━━━                                                            
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 13:07:45 after 5s
Error: 
   0: Command exited with status Exited(1)

Location:
   src/commands.rs:151
```
For the record, I use `neorg` as well, and have been digging away at settings in the `neorg` plugin in the `nixvim` module, with little success so far.

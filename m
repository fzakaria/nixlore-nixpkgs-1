From: "Nowaaru" <Nowaaru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix module options should no longer be lazily evaluated alongside a user's configuration.
Date: Thu, 21 Mar 2024 05:57:23 +0000
Message-ID: <297749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297749
X-GitHub-Login: Nowaaru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Is your feature request related to a problem? Please describe.**
When writing a Nix module, the `options` field is lazily evaluated with the same depth as the matching configuration. This leads to a more-than-troublesome red herring problem when debugging modules.

**Describe the solution you'd like**
The `options` field in a flake module should be evaluated strictly, and with that, Nix should let the developer know that their option type is incorrect instead of outputting a generic (effectively) trace-less error message. Lazily evaluating a type schema only makes the user think about what they could be possibly doing wrong *now* when they error (as documented), not what they did fifteen minutes ago when writing the schema.

**Describe alternatives you've considered**
When evaluating an invalid function where the problem is directly tied to a passed argument, Nix should point out the troublesome argument instead of outputting a generic (effectively) trace-less error message.

**Additional context**
In my case, I was developing a [mod manager](https://github.com/Nowaaru/nix-mod-manager) using NeoVim with the [oxalica/nil](https://github.com/oxalica/nil) LSP and it does ***not*** **support completing flake outputs**. When developing my module, I was using `with lib;` alongside the function body and `with options` when defining options.

All of a sudden, I hit a roadblock when I was trying to fetch the value of a user-set option and when I indexed the attribute set I ended up with an error in my hands. The error was `error: value is a function while a set was expected`. The value I was passing was definitely **not** a function as `<home-manager>.lib.dag.entryAnywhere` takes only one argument; when trying to trace the type of the passed value it would log "set" but still error afterwards. The error messages led up to the `inherit buildCommand name;` line, yet everything in-between was generally useless as it never pointed to **where** the problem was in my file, only what file the problem was in [nmm/default.nix](https://github.com/Nowaaru/nix-mod-manager/blob/f2fb468a62248167719f9fb1895acfbfe75dbc21/default.nix).

I was so confused to the point that I had thought that Nix had severely bugged out and somehow transformed any value I tried to set into a function, but that wasn't the case at all. Instead, it turns out that either `lib` or `lib.options` has a `mod` function and I had ended up importing the `mods` type, not the `mod` type. I **quite literally** could never have found out if I was a surface-level user that daily-drove Nix. The `--show-trace` was only detrimental as it only filled my console with two heights of a whole lot of unnecessary and the error message was as cryptic as ever.

the loudest, yet most useless stack trace known to man
```
❯ nix flake lock --update-input nnmm; home-manager switch --show-trace --flake $DIARY#lastation;
warning: Git tree '/home/noire/.diary' is dirty
warning: Git tree '/home/noire/.diary' is dirty
trace: true
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'home-manager-generation'
         whose name attribute is located at /nix/store/zaza7mgggz4m5h6z18kajabf4wciaj47-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'

         at /nix/store/zaza7mgggz4m5h6z18kajabf4wciaj47-source/pkgs/build-support/trivial-builders/default.nix:68:16:

           67|         enableParallelBuilding = true;
           68|         inherit buildCommand name;
             |                ^
           69|         passAsFile = [ "buildCommand" ]

       … while evaluating derivation 'activation-script'
         whose name attribute is located at /nix/store/zaza7mgggz4m5h6z18kajabf4wciaj47-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'text' of derivation 'activation-script'

         at /nix/store/zaza7mgggz4m5h6z18kajabf4wciaj47-source/pkgs/build-support/trivial-builders/default.nix:103:16:

          102|       ({
          103|         inherit text executable checkPhase allowSubstitutes preferLocalBuild;
             |                ^
          104|         passAsFile = [ "text" ]

       … while calling 'mkCmd'

         at /nix/store/4pkq7jkg67g1y4252kp7ckqfbygri8bh-source/modules/home-environment.nix:660:17:

          659|       let
          660|         mkCmd = res: ''
             |                 ^
          661|             _iNote "Activating %s" "${res.name}"

       … while calling anonymous lambda
now
         at /nix/store/zaza7mgggz4m5h6z18kajabf4wciaj47-source/lib/attrsets.nix:749:18:

          748|         mapAttrs
          749|           (name: value:
             |                  ^
          750|             if isAttrs value && cond value

       … from call site

         at /nix/store/zaza7mgggz4m5h6z18kajabf4wciaj47-source/lib/attrsets.nix:752:18:

          751|             then recurse (path ++ [ name ]) value
          752|             else f (path ++ [ name ]) value);
             |                  ^
          753|     in

       … while calling anonymous lambda

         at /nix/store/zaza7mgggz4m5h6z18kajabf4wciaj47-source/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `home.activation.nix-mod-manager-deploy.data':

       … while calling anonymous lambda

         at /nix/store/zaza7mgggz4m5h6z18kajabf4wciaj47-source/lib/modules.nix:824:28:

          823|         # Process mkMerge and mkIf properties.
          824|         defs' = concatMap (m:
             |                            ^
          825|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `<unknown-file>':

       … from call site

         at /nix/store/zaza7mgggz4m5h6z18kajabf4wciaj47-source/lib/modules.nix:825:137:

          824|         defs' = concatMap (m:
          825|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          826|         ) defs;

       … while calling 'dischargeProperties'

         at /nix/store/zaza7mgggz4m5h6z18kajabf4wciaj47-source/lib/modules.nix:896:25:

          895|   */
          896|   dischargeProperties = def:
             |                         ^
          897|     if def._type or "" == "merge" then

       … while calling anonymous lambda

         at /nix/store/zaza7mgggz4m5h6z18kajabf4wciaj47-source/lib/attrsets.nix:749:18:

          748|         mapAttrs
          749|           (name: value:
             |                  ^
          750|             if isAttrs value && cond value

       … while calling anonymous lambda

         at /nix/store/zaza7mgggz4m5h6z18kajabf4wciaj47-source/lib/modules.nix:676:37:

          675|
          676|       matchedOptions = mapAttrs (n: v: v.matchedOptions) resultsByName;
             |                                     ^
          677|

       … from call site

         at /nix/store/zaza7mgggz4m5h6z18kajabf4wciaj47-source/lib/modules.nix:646:32:

          645|             in {
          646|               matchedOptions = evalOptionValue loc opt defns';
             |                                ^
          647|               unmatchedDefns = [];

       … while calling 'evalOptionValue'

         at /nix/store/zaza7mgggz4m5h6z18kajabf4wciaj47-source/lib/modules.nix:780:31:

          779|      config value. */
          780|   evalOptionValue = loc: opt: defs:
             |                               ^
          781|     let

       … from call site

         at /nix/store/zaza7mgggz4m5h6z18kajabf4wciaj47-source/lib/modules.nix:805:9:

          804|       warnDeprecation =
          805|         warnIf (opt.type.deprecationMessage != null)
             |         ^
          806|           "The type `types.${opt.type.name}' of option `${showOption loc}' defined in ${showFiles opt.declarations} is deprecated. ${opt.type.deprecationMessage}";

       … while calling 'warnIf'

         at /nix/store/zaza7mgggz4m5h6z18kajabf4wciaj47-source/lib/trivial.nix:352:18:

          351|   */
          352|   warnIf = cond: msg: if cond then warn msg else x: x;
             |                  ^
          353|

       … from call site

         at /nix/store/zaza7mgggz4m5h6z18kajabf4wciaj47-source/lib/modules.nix:644:23:

          643|           if length optionDecls == length decls then
          644|             let opt = fixupOptionType loc (mergeOptionDecls loc decls);
             |                       ^
          645|             in {

       … while calling 'fixupOptionType'

         at /nix/store/zaza7mgggz4m5h6z18kajabf4wciaj47-source/lib/modules.nix:957:26:

          956|   # TODO: Merge this into mergeOptionDecls
          957|   fixupOptionType = loc: opt:
             |                          ^
          958|     if opt.type.getSubModules or null == null

       error: value is a function while a set was expected
```
I was led astray while debugging because the error only popped up when I was indexing the user's configuration `(cfg)`, not the option definition - this led me to focus on the `config` set when the problem lied in the `options` set.

It **also** turns out that `options` is only evaluated as far as the config is defined, so you will **never** know whether it's the type you made that is incorrect or the input you gave is incorrect unless you are aware of the kind of error message that is supposed to be outputted on both sides; *especially* if you only dabble in Nix.

**Priorities**

Add :+1: to [issues you find important](https://github.com/NixOS/nix/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297749

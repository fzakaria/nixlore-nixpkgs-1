From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module attrNames is strict in option declaration
Date: Mon, 26 Feb 2024 09:50:08 +0000
Message-ID: <291536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291536
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Every attribute in the options tree produces an attribute in `config`, so it is not necessary to evaluate the option declarations themselves in order to produce `config` (ie `attrNames config`).

Checking the option declarations could be considered a feature (and if you don't have a freeformType, you can already disable `_module.check`). However, checks should always occur _last_, or we risk infinite recursions.
That said, with **`freeformType`**, we have no excuse for `_module.check = true`-like strictness, because it there's nothing to check.

### Steps To Reproduce

See https://github.com/NixOS/nixpkgs/compare/master...hercules-ci:nixpkgs:lib-modules-lazy-option-decl
Excerpt:
```nix
  options = {
    dontEvaluateMe =
      throw "This option declaration should not be evaluated, because we only need to know that the attribute exists.";
    result = mkOption { };
  };
  config = {
    result = config ? dontEvaluateMe;
  };
```
Trace
```
$ nix-instantiate -E 'import ./default.nix { modules = [ ./lazy-option.nix ];}' -A 'config.result' --eval-only --json
error:
       … while evaluating the attribute 'config'

         at /home/user/h/nixpkgs/lib/modules.nix:322:9:

          321|         options = checked options;
          322|         config = checked (removeAttrs config [ "_module" ]);
             |         ^
          323|         _module = checked (config._module);

       … while calling the 'seq' builtin

         at /home/user/h/nixpkgs/lib/modules.nix:322:18:

          321|         options = checked options;
          322|         config = checked (removeAttrs config [ "_module" ]);
             |                  ^
          323|         _module = checked (config._module);

       … while evaluating a branch condition

         at /home/user/h/nixpkgs/lib/modules.nix:261:9:

          260|       checkUnmatched =
          261|         if config._module.check && config._module.freeformType == null && merged.unmatchedDefns != [] then
             |         ^
          262|           let

       … in the right operand of the AND (&&) operator

         at /home/user/h/nixpkgs/lib/modules.nix:261:72:

          260|       checkUnmatched =
          261|         if config._module.check && config._module.freeformType == null && merged.unmatchedDefns != [] then
             |                                                                        ^
          262|           let

       … while evaluating the attribute 'unmatchedDefns'

         at /home/user/h/nixpkgs/lib/modules.nix:688:7:

          687|       # Transforms unmatchedDefnsByName into a list of definitions
          688|       unmatchedDefns =
             |       ^
          689|         if configs == []

       … while calling the 'concatLists' builtin

         at /home/user/h/nixpkgs/lib/modules.nix:695:11:

          694|         else
          695|           concatLists (mapAttrsToList (name: defs:
             |           ^
          696|             map (def: def // {

       … while calling anonymous lambda

         at /home/user/h/nixpkgs/lib/attrsets.nix:653:10:

          652|     attrs:
          653|     map (name: f name attrs.${name}) (attrNames attrs);
             |          ^
          654|

       … from call site

         at /home/user/h/nixpkgs/lib/attrsets.nix:653:16:

          652|     attrs:
          653|     map (name: f name attrs.${name}) (attrNames attrs);
             |                ^
          654|

       … while calling anonymous lambda

         at /home/user/h/nixpkgs/lib/modules.nix:695:46:

          694|         else
          695|           concatLists (mapAttrsToList (name: defs:
             |                                              ^
          696|             map (def: def // {

       … while calling anonymous lambda

         at /home/user/h/nixpkgs/lib/modules.nix:681:22:

          680|         # Propagate all unmatched definitions from nested option sets
          681|         mapAttrs (n: v: v.unmatchedDefns) resultsByName
             |                      ^
          682|         # Plus the definitions for the current prefix that don't have a matching option

       … while calling anonymous lambda

         at /home/user/h/nixpkgs/lib/modules.nix:629:39:

          628|
          629|       resultsByName = mapAttrs (name: decls:
             |                                       ^
          630|         # We're descending into attribute ‘name’.

       … while calling anonymous lambda

         at /home/user/h/nixpkgs/lib/modules.nix:636:14:

          635|           optionDecls = filter
          636|             (m: m.options?_type
             |              ^
          637|                 && (m.options._type == "option"

       error: This option should not be evaluated
```
### Expected behavior

Option declarations are not evaluated until they are needed.

`evalModules` does not turn the options or configs into a list where each item is keyed by an attribute path. Rather it is defined inductively, where each depth of config is just a `//` of options (and configs, in case of freeformType).

### Additional context

- Encountered in real-world use, where an option was declared by referencing a `lib` option in the same module; somewhat similar to the test case.

### Notify maintainers

@infinisil @roberth

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291536

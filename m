From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] lib/tests/modules.sh: Report failure location and improve format
Date: Mon, 12 Aug 2024 11:54:01 +0000
Message-ID: <334117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334117
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

See commit messages for details, but notably

<blockquote>

- Clear separation between failures
- Move error regex close to error message, which is at the bottom
  of a fairly long trace
- Move most relevant and consistent info to bottom of terminal:
  the location of the failure.
  Some editors including vscode heuristically resolve file paths
  on Ctrl+click.
- Less wordy - easy to glance
- Capitalized prefixes to distinguish from Nix's own logging

</blockquote>

Example log output (without color):
```
$ ./lib/tests/modules.sh
----------------------------------------
ACTUAL:
$ nix-instantiate -E 'import ./default.nix { modules = [ ./gvariant.nix ];}' -A 'config.assertion' --eval-only --json
true
EXPECTED: result matching '^tru$'
TEST FAILED at ./lib/tests/modules.sh:138
----------------------------------------

----------------------------------------
ACTUAL: exit code 0, output:
$ nix-instantiate -E 'import ./default.nix { modules = [ ./specialArgs-lib.nix ];}' -A 'config.result' --eval-only --json
"ok"
EXPECTED: non-zero exit code
TEST FAILED at ./lib/tests/modules.sh:140
----------------------------------------

----------------------------------------
ACTUAL:
$ nix-instantiate -E 'import ./default.nix { modules = [ ./types-attrTag.nix ];}' -A 'config.intStrings.syntaxError3' --eval-only --json
error:
       … while calling anonymous lambda
         at /home/user/h/nixpkgs/lib/types.nix:583:22:
          582|       merge = loc: defs:
          583|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                      ^
          584|             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue

       … while evaluating the attribute 'value'
         at /home/user/h/nixpkgs/lib/modules.nix:869:27:
          868|     optionalValue =
          869|       if isDefined then { value = mergedValue; }
             |                           ^
          870|       else {};

       … while calling the 'throw' builtin
         at /home/user/h/nixpkgs/lib/modules.nix:860:12:
          859|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;
          860|         in throw "A definition for option `${showOption loc}' is not of type `${type.description}'. Definition values:${showDefs allInvalid}"
             |            ^
          861|       else

       error: A definition for option `intStrings.syntaxError3' is not of type `attribute-tagged union'. Definition values:
       - In `/home/user/h/nixpkgs/lib/tests/modules/types-attrTag.nix':
           {
             a = true;
             b = true;
           }
EXPECTED: error matching 'A definition or option .intStrings\.syntaxError3. is not of type .attribute-tagged union'
TEST FAILED at ./lib/tests/modules.sh:155
----------------------------------------

====== module tests ======
247 Pass
3 Fail

```
`modules.sh` diff to produce the above errors
```diff
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 3a23766a17f5..cea2d9067eb3 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -135,9 +135,9 @@ checkConfigOutput '^true$' config.result ./test-mergeAttrDefinitionsWithPrio.nix
 checkConfigOutput '^true$' config.result ./module-argument-default.nix
 
 # gvariant
-checkConfigOutput '^true$' config.assertion ./gvariant.nix
+checkConfigOutput '^tru$' config.assertion ./gvariant.nix
 
-checkConfigOutput '"ok"' config.result ./specialArgs-lib.nix
+checkConfigError '"ok"' config.result ./specialArgs-lib.nix
 
 # https://github.com/NixOS/nixpkgs/pull/131205
 # We currently throw this error already in `config`, but throwing in `config.wrong1` would be acceptable.
@@ -152,7 +152,7 @@ checkConfigError '.*A definition for option .bad. is not of type .non-empty .lis
 checkConfigOutput '^true$' config.okChecks ./types-attrTag.nix
 checkConfigError 'A definition for option .intStrings\.syntaxError. is not of type .attribute-tagged union' config.intStrings.syntaxError ./types-attrTag.nix
 checkConfigError 'A definition for option .intStrings\.syntaxError2. is not of type .attribute-tagged union' config.intStrings.syntaxError2 ./types-attrTag.nix
-checkConfigError 'A definition for option .intStrings\.syntaxError3. is not of type .attribute-tagged union' config.intStrings.syntaxError3 ./types-attrTag.nix
+checkConfigError 'A definition or option .intStrings\.syntaxError3. is not of type .attribute-tagged union' config.intStrings.syntaxError3 ./types-attrTag.nix
 checkConfigError 'A definition for option .intStrings\.syntaxError4. is not of type .attribute-tagged union' config.intStrings.syntaxError4 ./types-attrTag.nix
 checkConfigError 'A definition for option .intStrings\.mergeError. is not of type .attribute-tagged union' config.intStrings.mergeError ./types-attrTag.nix
 checkConfigError 'A definition for option .intStrings\.badTagError. is not of type .attribute-tagged union' config.intStrings.badTagError ./types-attrTag.nix
```
## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/334117
base-commit: 2d8b5bc8b35dd0c61f8254ebf5102ef861ae574e

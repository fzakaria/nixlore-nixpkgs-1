From: "GustawXYZ" <GustawXYZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/mk-python-derivation: error: attribute 'disabled' missing
Date: Fri, 06 Jun 2025 23:26:22 +0000
Message-ID: <414609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414609
X-GitHub-Login: GustawXYZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

nixos-unstable and nixos-25.05

### Describe the bug

After updating my NixOS configuration flake to either 25.05 or unstable I'm getting `error: attribute 'disabled' missing` in multiple places in the configuration.

I checked the `python/mk-python-derivation.nix` where the error apepars and it looks to contain a recent change from https://github.com/NixOS/nixpkgs/pull/376419 which I believe may be related to evaluation of my whole configuration being broken.

### Steps to reproduce

clone https://github.com/GustawXYZ/minimal_flake and run `nixos-rebuild dry-activate --flake .#mysystem`

### Expected behaviour

configuration would build

### Screenshots

_No response_

### Relevant log output

```console
nix-repl> :lf .
warning: Git tree '/persist/flake' is dirty
Added 18 variables.

nix-repl> nixosConfigurations.myhost.config.services.displayManager.environment
error:
       … while evaluating the attribute 'value'
         at /nix/store/yq3hi63knlj4sgzl9hi6hnzrjmz9swkb-source/lib/modules.nix:1084:7:
         1083|     // {
         1084|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1085|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `services.displayManager.environment':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/yq3hi63knlj4sgzl9hi6hnzrjmz9swkb-source/lib/modules.nix:1131:5:
         1130|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1131|     mergedValue =
             |     ^
         1132|       if isDefined then

       … while evaluating definitions from `/nix/store/yq3hi63knlj4sgzl9hi6hnzrjmz9swkb-source/nixos/modules/services/display-managers/gdm.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'disabled' missing
       at /nix/store/0sg4h9ihh33mpg0lsc8idsir4zb9p2xj-source/pkgs/development/interpreters/python/mk-python-derivation.nix:482:11:
          481|         extendDerivation (
          482|           drv.disabled
             |           ^
          483|           -> throw "${removePrefix namePrefix drv.name} not supported for interpreter ${python.executable}"
```

### Additional context

While I love nix, it's annoying how unstable the stable Nixos is :(

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.05 (Warbler), 25.05.20250522.55d1f92`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/2g8wdl6qgkpk9dhj9rir7zkf9nxnjqzw-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/414609

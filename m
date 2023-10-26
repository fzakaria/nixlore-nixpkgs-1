From: "treyfortmuller" <treyfortmuller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Eval failure: postgrey socket options
Date: Thu, 26 Oct 2023 00:24:22 +0000
Message-ID: <263479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263479
X-GitHub-Login: treyfortmuller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The [`services/mail/postgrey.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/mail/postgrey.nix) module exposes a `socket` option which is a `types.either` of two `submodule`s [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/mail/postgrey.nix#L10). If your options selection satisfy the `unixSocket` submodule, it evals just fine. If your options selection satisfy the `inetSocket` submodule, it fails to eval due to missing attributes (the missing attribute is associated with the `inetSocket` options).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Place the following in your `configuration.nix` and rebuild switch
```
    services.postgrey = {
      enable = true;
      socket = {
        addr = "127.0.0.1";
        port = 10030;
      };
    };
```
2. `sudo nixos-rebuild switch` - eval failure on an option which should not be in play for this submodule.
```
[trey@nixos:~/sources]$ sudo nixos-rebuild switch
building Nix...
building the system configuration...
error: The option `services.postgrey.socket.addr' does not exist. Definition values:
       - In `/home/trey/sources/nixos-config/base-configuration.nix': "127.0.0.1"
(use '--show-trace' to show detailed location information)
```
---

Alternatively, here's a minimal repro of the eval issue on the repl (I'm using `oneOf` rather than `either` but `oneOf` is just a `fold` over `either` in [`type.nix`](https://github.com/NixOS/nixpkgs/blob/master/lib/types.nix#L885)).

Here's the successful case:
```
nix-repl> :p (with lib; evalModules {modules = [{config.foo.baz="yay!"; options.foo=mkOption {type=types.oneOf [(types.submodule {options.baz=mkOption {type=types.str;};}) (types.submodu
le {options.bar=mkOption {type=types.int;};})];};}];}).config

{ foo = { baz = "yay!"; }; }
```
and now switching our options selection to the bar submodule:
```
nix-repl> :p (with lib; evalModules {modules = [{config.foo.bar=42; options.foo=mkOption {type=types.oneOf [(types.submodule {options.baz=mkOption {type=types.str;};}) (types.submodule {options.bar=mkOption {type=types.int;};})];};}];}).config

{ foo = «error: error: The option `foo.bar' does not exist. Definition values:
       - In `<unknown-file>': 42»; }
```
### Expected behavior
Either submodule's options should satisfy the type checks here - I was able to reproduce the exact same issue in a module of my own using `types.oneOf` rather than `types.either`.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

I'm not particularly concerned with `postgrey` itself (I actually don't know what it is or what it does) - its just the only upstream example of an options type setup similar to one I was trying to achieve (an algebraic type of sorts with `oneOf submodule`).

* The [`submodule` documentation](https://nixos.org/manual/nixos/stable/#section-option-types-submodule) specifically calls out using submodules with `listOf` and `attrsOf` but not `oneOf`. Is there some constraint that makes this intractable from a type checking perspective?
* This [discourse discussion](https://discourse.nixos.org/t/problems-with-types-oneof-and-submodules/15197/2) seems to be about the same issue.

### Notify maintainers

@bendlas is the original author on this module.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.106, NixOS, 22.11 (Raccoon), 22.11.3635.ea96b4af614`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11"`
 - channels(trey): `""`
 - nixpkgs: `/home/trey/sources/anduril-nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263479

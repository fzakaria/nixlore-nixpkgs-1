From: "thoelze1" <thoelze1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/xmonad: fails to compile xmonad.hs config
Date: Thu, 03 Apr 2025 22:45:00 +0000
Message-ID: <395878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395878
X-GitHub-Login: thoelze1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The xmonad module fails to compile the supplied `xmonad.hs` config.

Version: nixos 24.11.

Expected behavior: Running `nixos-rebuild` with a system configuration including the xmonad module and an `xmonad.hs` config (as per https://nixos.wiki/wiki/XMonad) results in a bootable system where xmonad has been compiled with `xmonad.hs`.

Actual behavior: Running `nixos-rebuild` succeeds in building a system where xmonad is the window manager, but fails to compile into xmonad the `xmonad.hs` config specified in the `configuration.nix`: edits I made do not take effect (changing default terminal) and there are errors reported in the logs (`journalctl -t xmonad`).

My system definition is a flake.nix:

```
{
  description = "A simple NixOS flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.11";
    kmonad = {
      url = "git+https://github.com/kmonad/kmonad?submodules=1&dir=nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, kmonad, ... }@inputs: {
    nixosConfigurations.myhost = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./configuration.nix
        kmonad.nixosModules.default
      ];
    };
  };
}
```
that invokes a `configuration.nix` with the minimal xmonad definition from the wiki:

```
{ config, lib, pkgs, ... }:

{
  # ...
  services.xserver = {
    enable = true;
    windowManager.xmonad = {
      enable = true;
      enableConfiguredRecompile = true;
      config = builtins.readFile ./xmonad.hs;
      enableContribAndExtras = true;
    };
  };
  # ...
}
```

where the `xmonad.hs` is:

```
import XMonad
import XMonad.Config.Desktop

main = xmonad desktopConfig
        { terminal = "ghostty"
        }
```

`journalctl -t xmonad` shows errors:

```
Mar 03 17:34:18 myhost xmonad[1390]: XMonad is recompiling and replacing itself with another XMonad process because the current process is called "xmonad" but the compiled configuration should be called "xmonad-x86_64-linux"
Mar 03 17:34:18 myhost xmonad[1390]: XMonad will use ghc to recompile, because neither "/home/myuser/.config/xmonad/build" nor "/home/myuser/.config/xmonad/stack.yaml" exists.
Mar 03 17:34:18 myhost xmonad[1390]: XMonad skipping recompile because it is not forced (e.g. via --recompile), and neither xmonad.hs nor any *.hs / *.lhs / *.hsc files in lib/ have been changed.
Mar 03 17:34:19 myhost xmonad[1390]: xmonad: X11 error: BadAtom (invalid Atom parameter), request code=18, error code=5
```

Other notes:
- `M-q` (`xmonad --recompile`) is unable to find `xmonad.hs`
- I explicitly removed all haskell compilers and libraries from my system packages in `configuration.nix`
- In the past I installed `cabal-install` system wide, so there are some haskell libraries sitting in the nix store
- I also made an [issue on the NixOS discourse](https://discourse.nixos.org/t/system-with-minimal-xmonad-configuration-fails/61126)
- In the past I installed xmonad as a system-package, but removed it from my system packages in `configuration.nix`
- `configuration.nix` fails to build if `xmonad.enableContribAndExtras` is disabled

### Steps to reproduce

Build a nixos system using the xmonad module:
```
  services.xserver = {
    enable = true;
    windowManager.xmonad = {
      enable = true;
      enableConfiguredRecompile = true;
      config = builtins.readFile ./xmonad.hs;
      enableContribAndExtras = true;
    };
```
with a custom xmonad.hs:
```
import XMonad
import XMonad.Config.Desktop

main = xmonad desktopConfig
        { terminal = "ghostty"
        }
```
The default terminal of the installed system is not ghostty and there are errors in the logs (`journalctl -t xmonad`)

### Expected behaviour

Running `nixos-rebuild` with a system configuration including the xmonad module and an `xmonad.hs` config (as per https://nixos.wiki/wiki/XMonad) results in a bootable system where xmonad has been compiled with `xmonad.hs`.

### Screenshots

_No response_

### Relevant log output

```console
Mar 03 17:34:18 myhost xmonad[1390]: XMonad is recompiling and replacing itself with another XMonad process because the current process is called "xmonad" but the compiled configuration should be called "xmonad-x86_64-linux"
Mar 03 17:34:18 myhost xmonad[1390]: XMonad will use ghc to recompile, because neither "/home/myuser/.config/xmonad/build" nor "/home/myuser/.config/xmonad/stack.yaml" exists.
Mar 03 17:34:18 myhost xmonad[1390]: XMonad skipping recompile because it is not forced (e.g. via --recompile), and neither xmonad.hs nor any *.hs / *.lhs / *.hsc files in lib/ have been changed.
Mar 03 17:34:19 myhost xmonad[1390]: xmonad: X11 error: BadAtom (invalid Atom parameter), request code=18, error code=5
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.72, NixOS, 24.11 (Vicuna), 24.11.20250119.107d5ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/sbnwhhx7zjp45n53bkmnj4whg79aw8pq-source`

### Notify maintainers

@Lassulus 
@xaverdh
@ivanbrennan 
@slotThe 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/395878

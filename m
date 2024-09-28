From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: External API for loadModule
Date: Sat, 28 Sep 2024 18:16:31 +0000
Message-ID: <345156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345156
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got asked to create an issue by deprecation warning.

What I want to accomplish is to be able to set nixos config from home-manager modules. E.g. I have home-manager option `MrQubo.bluetooth.enable` which should set `services.mpris-proxy.enable` in user's config and `hardware.bluetooth.enable` in nixos' config.

Here's an example user's config (`user.nix`):
```nix
{
  home.stateVersion = "21.01";

  osConfig.fileSystems."testtest" = {
    device = "test";
    fsType = "ext4";
  };
}
```
I think that the feature I want to have in nixpkgs is to be able to load module and do something with it before producing final module that will be imported. Though, maybe there's a better option to accomplish what I want.

Below is an explanation how I implemented what I want by using deprecated functions.

Here's how I import `osConfig` from `user.nix` file (`nixos-impl.nix`):
```nix
moduleArgs@{ lib, ... }:

let

  # Like unifyModuleSyntax, but also imports paths and calls functions if necessary
  loadModule = args: fallbackFile: fallbackKey: m:
    if lib.isFunction m then
      lib.unifyModuleSyntax fallbackFile fallbackKey (lib.applyModuleArgs fallbackKey m args)
    else if lib.isAttrs m then
      if m._type or "module" == "module" then
        lib.unifyModuleSyntax fallbackFile fallbackKey m
      else if m._type == "if" || m._type == "override" then
        loadModule args fallbackFile fallbackKey { config = m; }
      else
        throw (
          "Could not load a value as a module, because it is of type ${lib.strings.escapeNixString m._type}"
          + lib.optionalString (fallbackFile != lib.unknownModule) ", in file ${toString fallbackFile}."
          + lib.optionalString (m._type == "configuration") " If you do intend to import this configuration, please only import the modules that make up the configuration. You may have to create a `let` binding, file or attribute to give yourself access to the relevant modules.\nWhile loading a configuration into the module system is a very sensible idea, it can not be done cleanly in practice."
           # Extended explanation: That's because a finalized configuration is more than just a set of modules. For instance, it has its own `specialArgs` that, by the nature of `specialArgs` can't be loaded through `imports` or the the `modules` argument. So instead, we have to ask you to extract the relevant modules and use those instead. This way, we keep the module system comparatively simple, and hopefully avoid a bad surprise down the line.
        )
    else if lib.isList m then
      let defs = [{ file = fallbackFile; value = m; }]; in
      throw "Module imports can't be nested lists. Perhaps you meant to remove one level of lists? Definitions: ${lib.showDefs defs}"
    else lib.unifyModuleSyntax (toString m) (toString m) (lib.applyModuleArgsIfFunction (toString m) (import m) args);

in {
  config = (loadModule moduleArgs ./user.nix "users:user.nix" ./user.nix).config.osConfig or {};
}
```
`loadModule` was copy-pasted from nixpkgs as this function is not available externally.

For testing purposes, here's the home-manager part and whole os configuration file:
`hm-impl.nix`:
```nix
{ lib, ... }:

let

  osConfigOptionModule = { lib, ... }: {
    options.osConfig = lib.mkOption { };
  };

in {
  imports = [
    <home-manager/nixos>
  ];

  config = {
    users.users.user = {
      isNormalUser = true;
    };

    home-manager.users.user = {
      imports = [
        osConfigOptionModule
        ./user.nix
      ];
    };
  };
}
```
`configuration.nix`:
```nix
{
  imports = [
    ./nixos-impl.nix
    ./hm-impl.nix
  ];

  fileSystems."/" = {
    device = "/dev/sda";
    fsType = "ext4";
  };

  boot.loader.grub.enable = false;
  boot.loader.systemd-boot.enable = true;

  system.stateVersion = "24.05";
}
```
This can be tested with
`nixos-rebuild -I nixos-config=$(pwd)/configuration.nix dry-build --show-trace`
Or it's possible to inspect config in repl via
`nix repl -I nixos-config=$(pwd)/configuration.nix --show-trace --file '<nixpkgs/nixos>'`.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345156

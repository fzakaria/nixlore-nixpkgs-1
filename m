From: "AdrienLemaire" <AdrienLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: inshellisense
Date: Wed, 15 Jan 2025 09:33:48 +0000
Message-ID: <373999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373999
X-GitHub-Login: AdrienLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Using the [hydenix](https://github.com/richen604/hydenix) configuration, the system runs in 24.11, but I install unstable packages on top of it. Works fine for all packages except inshellisense.

Building inshellisense with the 24.11 version works fine.

### Relevant log output
```console
hydenix on  master [$!] on ☁️   took 5s 🕙 10:16:15 ➜ sudo nixos-rebuild switch --flake .#xps13-9320
warning: Git tree '/home/dori/Projects/Perso/hydenix' is dirty
building the system configuration...
warning: Git tree '/home/dori/Projects/Perso/hydenix' is dirty
evaluation warning: dori profile: You have enabled hyprland.systemd.enable or listed plugins in hyprland.plugins but do not have any configuration in hyprland.settings or hyprland.extraConfig. This is almost certainly a mistake.
error: builder for '/nix/store/1fhn0g2inwbavx3q92z65chyc6f8zp9z-inshellisense-0.0.1-rc.18.drv' failed with exit code 1;
       last 25 log lines:
       > npm error ../../../nan/nan_persistent_12_inl.h:12:40: note: 'class Nan::Persistent<v8::Function>' declared here
       > npm error    12 | template<typename T, typename M> class Persistent :
       > npm error       |                                        ^~~~~~~~~~
       > npm error ../src/unix/pty.cc: At global scope:
       > npm error /nix/store/qwrzxkqmsspprgq9s5j8bcr45lkign4k-nodejs-22.11.0-source/src/node.h:1232:7: warning: cast between incompatible function types from 'void (*)(Nan::ADDON_REGISTER_FUNCTION_ARGS_TYPE)' {aka 'void (*)(v8::Local<v8::Object>)'} to 'node::addon_register_func' {aka 'void (*)(v8::Local<v8::Object>, v8::Local<v8::Value>, void*)'} [-Wcast-function-type]
       > npm error  1232 |       (node::addon_register_func) (regfunc),                          \
       > npm error       |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > npm error /nix/store/qwrzxkqmsspprgq9s5j8bcr45lkign4k-nodejs-22.11.0-source/src/node.h:1266:3: note: in expansion of macro 'NODE_MODULE_X'
       > npm error  1266 |   NODE_MODULE_X(modname, regfunc, NULL, 0)  // NOLINT (readability/null_usage)
       > npm error       |   ^~~~~~~~~~~~~
       > npm error ../src/unix/pty.cc:839:1: note: in expansion of macro 'NODE_MODULE'
       > npm error   839 | NODE_MODULE(pty, init)
       > npm error       | ^~~~~~~~~~~
       > npm error make: *** [pty.target.mk:112: Release/obj.target/pty/src/unix/pty.o] Error 1
       > npm error gyp ERR! build error
       > npm error gyp ERR! stack Error: `make` failed with exit code: 2
       > npm error gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/fkyp1bm5gll9adnfcj92snyym524mdrj-nodejs-22.11.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:216:23)
       > npm error gyp ERR! System Linux 6.11.2-zen1
       > npm error gyp ERR! command "/nix/store/fkyp1bm5gll9adnfcj92snyym524mdrj-nodejs-22.11.0/bin/node" "/nix/store/fkyp1bm5gll9adnfcj92snyym524mdrj-nodejs-22.11.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
       > npm error gyp ERR! cwd /build/source/node_modules/@homebridge/node-pty-prebuilt-multiarch
       > npm error gyp ERR! node -v v22.11.0
       > npm error gyp ERR! node-gyp -v v10.2.0
       > npm error gyp ERR! not ok
       > npm error Log files were not written due to an error writing to the directory: /nix/store/6x7v2kqq8jjsm72drydw8jhn8d30b563-inshellisense-0.0.1-rc.18-npm-deps/_logs
       > npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
       For full logs, run 'nix log /nix/store/1fhn0g2inwbavx3q92z65chyc6f8zp9z-inshellisense-0.0.1-rc.18.drv'.
error: 1 dependencies of derivation '/nix/store/p7j4654cqsf53wp5hix37vslb4gpiavv-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/99kfksyn1c7nfihc38qixy92z7d1bpld-nixos-system-xps13-9320-24.11.20241023.2768c7d.drv' failed to build
```
### Additional context
```nix
{ inputs, pkgs, userPkgs, ... }:
{
  environment.systemPackages = with userPkgs; [
    # TERMINALS
    inputs.ghostty.packages.x86_64-linux.default

    # SHELLS
    nushell

    # COMPLETION TOOLS
    zoxide
    carapace
    pkgs.inshellisense #          <=  with pkgs (24.11), builds pass
    # inshellisense               <= with userPkgs (unstable), build fails 
  ];
}
```
flake.nix
```nix
{
  description = "template for hydenix";

  inputs = {
    # User's nixpkgs - for user packages
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    hydenix = {
      url = "github:richen604/hydenix/dev";
    };
    ghostty = {
      url = "github:ghostty-org/ghostty";
    };
  };

  outputs =
    { ... }@inputs:
    let
      system = "x86_64-linux";

      # User's pkgs instance
      pkgs = import inputs.nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };

      hydenixConfig = inputs.hydenix.lib.mkConfig {
        userConfig = import ./config.nix;
        extraInputs = inputs;
        # Pass user's pkgs to be used alongside hydenix's pkgs (eg. userPkgs.kitty)
        extraPkgs = pkgs;
      };
    in
    {

      nixosConfigurations.${hydenixConfig.userConfig.host} = hydenixConfig.nixosConfiguration;

      packages.${system} = {
        # Packages below load your config in ./config.nix

        # defaults to nix-vm - nix run .
        default = hydenixConfig.nix-vm.config.system.build.vm;

        # NixOS build packages - nix run .#hydenix / sudo nixos-rebuild switch/test --flake .#hydenix
        hydenix = hydenixConfig.nixosConfiguration.config.system.build.toplevel;

        # Home activation packages - nix run .#hm / nix run .#hm-generic / home-manager switch/test --flake .#hm or .#hm-generic
        hm = hydenixConfig.homeConfigurations.${hydenixConfig.username}.activationPackage;
        hm-generic = hydenixConfig.homeConfigurations."${hydenixConfig.username}-generic".activationPackage;

        # EXPERIMENTAL VM BUILDERS - nix run .#arch-vm / nix run .#fedora-vm
        arch-vm = hydenixConfig.arch-vm;
        fedora-vm = hydenixConfig.fedora-vm;
      };
    };
}
```
### System metadata

 ➜ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.2-zen1, NixOS, 24.11 (Vicuna), 24.11.20241023.2768c7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/lsy6c2f9alj2gkjj36h754kk63x6701l-source`

### Notify maintainers

@malob
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373999

From: "codethief" <codethief@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: i3: Creates empty folder ~/.config/i3 on bootup, causing ~/.i3 to be ignored
Date: Fri, 28 Mar 2025 19:20:32 +0000
Message-ID: <394083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394083
X-GitHub-Login: codethief
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Setting `services.xserver.windowManager.i3.enable = true` will cause an empty directory `~/.config/i3` to be created in the user's home directory during boot-up¹, irrespective of whether the user tells the i3-config-wizard GUI to generate an i3 config or not.

If, independently of that, a config is created by the user in `~/.i3/config`, it will be ignored since `~/.config/i3` takes precedence over `~/.i3` as per `man i3`. (Irritatingly, this seems to be the case even if `~/.config/i3` is empty, i.e. does not actually contain a file `config`.)

I have been trying to understand where exactly this behavior of creating an empty folder `~/.config/i3` comes from but so far I am none the wiser.

---

¹) This can be confirmed by e.g. creating a user activation script and playing around a bit with different combinations of `ls -l ~/.config` and `sleep XX`. In particular, if a user activation script is used to set up dotfiles like `.i3/config` in the home dir in the first place, there ends up being a race.


### Steps to reproduce

Run the following `flake.nix` e.g. using `nix run github:nix-community/nixos-generators -- --format vm --flake ./#default --run`. Once i3 has started, tell the i3-config-wizard *not* to generate a config, fire up a terminal and check `ls -l ~/.config`.

```nix
{
  description = "Minimal NixOS configuration with X server and i3";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";
  };

  outputs = { self, nixpkgs }:
  let
    system = "x86_64-linux";
    pkgs = import nixpkgs { inherit system; };
  in
  {
    nixosConfigurations.default = nixpkgs.lib.nixosSystem {
      inherit system;
      modules = [
        ({ config, pkgs, ... }: {
          i18n.defaultLocale = "en_US.UTF-8";
          console = {
            useXkbConfig = true;
          };

          networking.hostName = "nixos";
          networking.networkmanager.enable = true;

          users.users.alice = {
            createHome = true;
            isNormalUser = true;
            extraGroups = [ "wheel" ];
            packages = with pkgs; [
              firefox
              git
              vim
            ];
          };

          system.stateVersion = "24.11";

          services.displayManager = {
            enable = true;
            autoLogin = {
              enable = true;
              user = "alice";
            };

            defaultSession = "none+i3";
          };

          services.xserver = {
            enable = true;

            windowManager.i3 = {
              enable = true;
              extraPackages = with pkgs; [
                dmenu
                i3status
              ];
            };
          };
        })
      ];
    };
  };
}
```


### Expected behaviour

The user's ~/.config dir should be left untouched.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.0-31-generic, Ubuntu, 22.04.5 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/n5zhvsrwjrlyaimd3cp7s70j401iycx5-source`
```


### Notify maintainers

@modulistic @fpletz 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/394083

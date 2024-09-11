From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Evaluation failure with both userborn and mastodon
Date: Wed, 11 Sep 2024 10:30:58 +0000
Message-ID: <341179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341179
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Turning on both `services.mastodon.enable =true` and `services.userborn.enable = true` causes an evaluation failure.

### Steps To Reproduce
Steps to reproduce the behavior:
```nix
# flake.nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };
  outputs = { self, nixpkgs }: {
    nixosConfigurations.test = nixpkgs.lib.nixosSystem {
      modules = [
        ({ config, pkgs, ... }: {
          services.userborn.enable = true;
          services.mastodon =  {
            enable = true;
            # some options required by mastodon
            localDomain = "test";
            streamingProcesses = 1;
            smtp.fromAddress = "test";
          };
          nixpkgs.hostPlatform = { system = "x86_64-linux"; };
          system.stateVersion = "24.05";
        })
      ];
    };
  };
}
```
```console
$ nix build .#nixosConfigurations.test.config.system.build.vm --show-trace --no-eval-cache
...
       … from call site
         at /nix/store/6inj491lsap4ia7mmvn2gbh53jb27zq0-source/nixos/modules/services/system/userborn.nix:98:44:
           97|       # home.
           98|       tmpfiles.settings.home-directories = lib.mapAttrs' (
             |                                            ^
           99|         username: opts:

       … while calling 'mapAttrs''
         at /nix/store/6inj491lsap4ia7mmvn2gbh53jb27zq0-source/lib/attrsets.nix:1057:5:
         1056|     f:
         1057|     set:
             |     ^
         1058|     listToAttrs (map (attr: f attr set.${attr}) (attrNames set));

       … while calling the 'listToAttrs' builtin
         at /nix/store/6inj491lsap4ia7mmvn2gbh53jb27zq0-source/lib/attrsets.nix:1058:5:
         1057|     set:
         1058|     listToAttrs (map (attr: f attr set.${attr}) (attrNames set));
             |     ^
         1059|

       … while evaluating the `name` attribute of an element of the list passed to builtins.listToAttrs
         at /nix/store/6inj491lsap4ia7mmvn2gbh53jb27zq0-source/lib/attrsets.nix:984:15:
          983|     value:
          984|     { inherit name value; };
             |               ^
          985|

       error: expected a string but found a set: { type = "derivation"; __ignoreNulls = true; __structuredAttrs = false; all = «thunk»; args = [ "-e" /nix/store/6inj491lsap4ia7mmvn2gbh53jb27zq0-source/pkgs/stdenv/generic/default-builder.sh ]; buildInputs = [ { type = «thunk»; __ignoreNulls = true; __structuredAttrs = false; all = «thunk»; allowSubstitutes = false; «56 attributes elided» } { «65 attributes elided» } ]; «44 attributes elided» }
       at /nix/store/6inj491lsap4ia7mmvn2gbh53jb27zq0-source/lib/attrsets.nix:984:15:
          983|     value:
          984|     { inherit name value; };
             |               ^
          985|
```
### Expected behavior

Successful evaluation.

### Root cause

`users.users.mastodon.home` is a derivation instead of a string.

1. The userborn module does not respect the `users.users.<name>.createHome` option.
2. The type of `users.users.<name>.home` is `path` instead of string.

### Notify maintainers

@nikstur

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341179

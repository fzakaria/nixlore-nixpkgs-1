From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] `filterAttrsRecursive` improvements, `filterAttrsRecursiveTopDown` and `filterAttrsRecursiveBottomUp`
Date: Thu, 21 Dec 2023 01:08:05 +0000
Message-ID: <275753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275753
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Context

Especially with [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md), there's sometimes a desired to filter both `null` and `{}` values, such that you end up with none in the result.

Unfortunately a `lib.filterAttrsRecursive (_: v: v != null && v != {})` doesn't work:
```nix
nix-repl> :p filterAttrsRecursive (_: v: v != null && v != {}) {
            foo.bar = null;                                      
          }                                                      
{ foo = { }; }
```
Instead what has somewhat established itself is to (ab)use `converge` to iteratively call `filterAttrsRecursive` as many times as is necessary for the result to not change anymore:
```nix
nix-repl> :p converge (filterAttrsRecursive (_: v: v != null && v != {})) {
            foo.bar = null;                                                 
          }                                                                 
{ }
```
This _works_, but it's inefficient, because it recurses into the value many times.

## Description of changes

To address this, this PR introduces a variant of `filterAttrsRecursive` that has the expected behavior`:
```nix
nix-repl> :p filterAttrsRecursiveBottomUp (_: v: v != null && v != {}) {  
            foo.bar = null;                                               
          }                                                               
{ }
```
Furthermore, the previous `filterAttrsRecursive` gets aliased to `filterAttrsRecursiveTopDown`

And finally, all instances of `converge . filterAttrsRecursive` are replaced with `filterAttrsRecursiveBottomUp`, bringing us a step closer towards deprecating `converge`

## Things done

- [x] Tests
- [x] Documentation
- [x] Checked that all changed modules still evaluate to the same using
  ```
  $ nix-instantiate nixos --arg configuration ./configuration.nix -A system --show-trace
  ```
  configuration.nix```nix
  {
    boot.loader.grub.device = "nodev";
    fileSystems."/".device = "/devst";
    system.stateVersion = "23.11";
  
    services.home-assistant.enable = true;
    services.home-assistant.config = {};
  
    services.parsedmarc.enable = true;
    services.parsedmarc = {
      provision = {
        localMail = {
          enable = true;
          hostname = "monitoring.example.com";
        };
        geoIp = false;
      };
      # Needed because the module has a bug..
      settings.smtp.to = [];
    };
  
    services.syncthing.enable = true;
    services.kanidm.enableClient = true;
    services.kanidm.clientSettings.uri = "";
    services.frigate.enable = true;
    services.frigate.hostname = "";
    services.frigate.settings.cameras = {};
    services.bookstack.enable = true;
    services.bookstack.appKeyFile = "/";
    services.keycloak.enable = true;
    services.keycloak.settings.hostname = "";
    services.keycloak.database.passwordFile = "/";
    services.monica.enable = true;
    services.monica.hostname = "monica";
    services.monica.appKeyFile = "/";
    services.snipe-it.enable = true;
    services.snipe-it.hostName = "snipe";
    services.snipe-it.appKeyFile = "/";
  
    nixpkgs.config.permittedInsecurePackages = [
      "openssl-1.1.1w"
    ];
    nixpkgs.config.allowUnfree = true;
  }
  ```
---

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/275753
base-commit: 1d3f8479825293b6a4c661d72870c66fa9a0d4a4

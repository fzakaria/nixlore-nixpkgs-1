From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vm build via linux-builder vm sometimes fails on macOS when copying files to nix-store-image
Date: Sat, 02 Mar 2024 06:31:54 +0000
Message-ID: <292737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292737
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. On an M1 mac, have a linux-builder vm running. I have one configured in my system configuration via
    ```
    nix.linux-builder = with pkgs; {
      enable = true;
      ephemeral = true;
      maxJobs = 4;
    };
    ```
2. Build the following flake via `nix build .#linux-builder.config.system.build.macos-builder-installer`
    ```
    {
      inputs = {
        home-manager.url     = "github:nix-community/home-manager/release-23.11";
        nixpkgs.url          = "github:NixOS/nixpkgs/nixos-23.11"               ;
        nixpkgs-darwin.url   = "github:NixOS/nixpkgs/nixpkgs-23.11-darwin"      ;
        nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable"          ;
      };

      outputs = inputs@{ self, nixpkgs, ... }: {
        linux-builder = let
          system = "aarch64";
        in nixpkgs.lib.nixosSystem {
          modules = [
            ({ lib, ... }: {
              imports = [ "${nixpkgs}/nixos/modules/profiles/macos-builder.nix" ];
              nix.registry = lib.mapAttrs (key: value: { flake = value; }) inputs;
              nixpkgs.hostPlatform = "${system}-linux";
              system.stateVersion = "23.11";
              virtualisation.host.pkgs = nixpkgs.legacyPackages."${system}-darwin";
            })
          ];
        };
      };
    }
    ```
3. The build fails during a call to `cptofs` when buiding `nix-store-image.drv`, with the error `ERROR: cptofs failed. diskSize might be too small for closure.`.

### Build log

See [this gist](https://gist.github.com/pitkling/5765ac9d2aa69c0a77839c23ed70f94b) for the log.

### Additional context

I put together the above flake as a minimal failing example. Note that most of the flake inputs are not even used, but when commenting one of them out, the flake builds again. In intermediate steps I had even more strange behavior. For example, the actual flake where I first had this issue is in a git repository. If I delete the `.git` directory, it builds.

Currently I would already be happy to know whether this is reproducible by other people or whether it is a problem on my side?

### Notify maintainers

@roberth, @Gabriella439 
Since this seemingly happens inside the macosx-builder. But not sure whether this is the actual culprit…

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.01 MiB download, 0.05 MiB unpacked):
  /nix/store/1g904ji4xfqzh475f4jpp4b2v6wrhg5y-stdenv-darwin
copying path '/nix/store/1g904ji4xfqzh475f4jpp4b2v6wrhg5y-stdenv-darwin' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.3.0, macOS 14.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/1w3f098kdy51qnyqfmmvvcqlq5d90jbc-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292737

From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd dependency cycles should be able to cause a build failure
Date: Sat, 30 Nov 2024 13:43:41 +0000
Message-ID: <360426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360426
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When *systemd* encounters a dependency cycle it will resolve it by removing an edge from the dependency graph (kinda at random), which can make a system sporadically unbootable.
While this is reflected in *journald*, users who are not actually reading their *journal* (and let's be honest, that's 99% of us unless something is broken) will never be aware of this, and even if they do they will only be aware of it after it happened.

If however during the build of a NixOS system there was a setting (similar to `systemd.enableStrictShellChecks`) that failed at build-time if the dependency graph contained a cycle (`systemd-analyze verify` seems to be able to do this) then this could be tested and worked towards, such that instead of rendering a system potentially unbootable there will be a failure to build, ideally with an error message that users can recognize and act upon.

## Steps To Reproduce

Steps to reproduce the behavior:

1. create dependency cycle
1. boot machine
1. check logs

full reproducer
```nix
# flake.nix
{
  # if you don't have a nixpkgs in your registry you can add a url here
  inputs.nixpkgs = {};

  outputs =
    { nixpkgs, ... }:
    {
      nixosConfigurations.test = nixpkgs.lib.nixosSystem
      {
        system = builtins.currentSystem;
        modules =
        [
          "${nixpkgs}/nixos/modules/virtualisation/build-vm.nix"
          ({ pkgs, ... }:
          {
            services.getty.autologinUser = "root";
            systemd.services =
              let
                service = dependency:
                {
                  wantedBy = [ "multi-user.target" ];
                  before = [ "multi-user.target" ];
                  wants = [ "${dependency}.service" ];
                  after = [ "${dependency}.service" ];
                  serviceConfig =
                  {
                    Type = "oneshot";
                    RemainAfterExit = true;
                    DynamicUser = true;
                    ExecStart = "${pkgs.coreutils}/bin/true";
                  };
                };
              in
                {
                  a = service "b";
                  b = service "c";
                  c = service "a";
                };
          })
        ];
      };
    };
}
```
Which can be started as:
```bash
# printing extra info so that this can be used verbatim to test whether a potential PR fails the build, and how
nix run --impure --print-build-logs -v --show-trace .#nixosConfigurations.test.config.system.build.vm
```
On either VGA or serial you can now run (the recursive-errors makes the exit code non-zero):
```console
# systemd-analyze verify --no-pager --recursive-errors=yes default.target
b.service: Found ordering cycle on c.service/start
b.service: Found dependency on a.service/start
b.service: Found dependency on b.service/start
b.service: Job c.service/start deleted to break ordering cycle starting with b.service/start
```
In the logs you should see something like:
```text
Nov 30 13:31:06 nixos systemd[1]: b.service: Found ordering cycle on c.service/start
Nov 30 13:31:06 nixos systemd[1]: b.service: Found dependency on a.service/start
Nov 30 13:31:06 nixos systemd[1]: b.service: Found dependency on b.service/start
Nov 30 13:31:06 nixos systemd[1]: b.service: Job c.service/start deleted to break ordering cycle starting with b.service/start
```
Note that even running *systemd-analyze* multiple times will yield one of the three units at random, which is part of the problem since this makes the boot non-deterministic hence causing *sporadic* unbootable systems.

## Expected behavior

A way for users to guard against dependency cycles, either by default or optionally.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.11 (Vicuna), 24.11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1-pre20241019-0d55205
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/benaryorg/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/benaryorg/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/benaryorg/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/benaryorg/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/as91jvwsr3vy8ahr9lqqvjfzfl2z336g-lix-2.91.1-pre20241019-0d55205/share`
 - nixpkgs: `/nix/store/idq1bmwwy9rlkc21hccvx42wlwpxsx1f-source`

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360426

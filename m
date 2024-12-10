From: "emmertex" <emmertex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: immich / redis
Date: Tue, 10 Dec 2024 01:01:15 +0000
Message-ID: <363768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363768
X-GitHub-Login: emmertex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build immich using this head
* master 2f3930f291dc {ares,bsnes-hd,higan}: update (#353102)

## Build log

Build Log
```
building Nix...
building the system configuration...
error:
       … while calling the 'head' builtin
         at /home/nixos/nixpkgs/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while evaluating the attribute 'value'
         at /home/nixos/nixpkgs/lib/modules.nix:846:9:
          845|     in warnDeprecation opt //
          846|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          847|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/home/nixos/nixpkgs/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/home/nixos/nixpkgs/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.redis-immich.serviceConfig':

       … while evaluating definitions from `/home/nixos/nixpkgs/nixos/modules/services/databases/redis.nix':

       … while evaluating the option `services.redis.servers.immich.settings':

       … while evaluating definitions from `/home/nixos/nixpkgs/nixos/modules/services/databases/redis.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: undefined variable 'mkMerge'
       at /home/nixos/nixpkgs/nixos/modules/services/databases/redis.nix:278:29:
          277|           };
          278|           config.settings = mkMerge [
             |                             ^
          279|             {
```
## Additional context

Have been using the PR for immich on all builds up to 1.122.1 with no issue.
First build since 1.122.2

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.62, NixOS, 25.05 (Warbler), 25.05.git.2c8a792facf4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@dotlambda
@Stunkymonkey
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363768

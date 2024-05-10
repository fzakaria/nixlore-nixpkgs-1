From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: nixVersions.unstable has been removed. For bleeding edge (Nix master, roughly weekly updated) use nixVersions.git, otherwise use nixVersions.latest.
Date: Fri, 10 May 2024 15:12:55 +0000
Message-ID: <310615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310615
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update flake to latest nixpkgs-unstable: `nix flake update`
2. run `nix flake check` or `nixos-rebuild switch`

### Expected behavior
The check should pass successfully

### Additional context
My Config: https://github.com/Svenum/nix

Error:
```console
error:                                                                                                                                                                                                                                                                                                                                               
       … while checking flake output 'nixosConfigurations'                                                                                                                                                                                                                                                                                           
                                                                                                                                                                                                                                                                                                                                                     
       … while checking the NixOS configuration 'nixosConfigurations.Yon'                                                                                                                                                                                                                                                                            
         at /nix/store/94gag39fil45c81x34rragrb3radkhyh-source/lib/mkFlake.nix:132:7:                                                                                                                                                                                                                                                                
          131|     {
          132|       ${host.output}.${reverseDomainName} = host.builder ({
             |       ^
          133|         inherit (host) system;

       … while calling the 'head' builtin
         at /nix/store/asymc3nsl739p1wwr0w6xbjnqs3qb94p-source/lib/attrsets.nix:1575:11:
         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/asymc3nsl739p1wwr0w6xbjnqs3qb94p-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `assertions':

       … while evaluating definitions from `/nix/store/0qh681jvni4q65f6jmbkvyld8y8xf4k6-source/nixos/common.nix':

       … while evaluating the option `home-manager.users.sven.assertions':

       … while evaluating definitions from `/nix/store/0qh681jvni4q65f6jmbkvyld8y8xf4k6-source/modules/systemd.nix':

       … while evaluating the option `home-manager.users.sven.home.username':

       … while evaluating definitions from `/nix/store/0qh681jvni4q65f6jmbkvyld8y8xf4k6-source/nixos/common.nix':

       … while evaluating the option `users.users':

       … while evaluating definitions from `/nix/store/asymc3nsl739p1wwr0w6xbjnqs3qb94p-source/nixos/modules/services/system/nix-daemon.nix':

       … while evaluating the option `nix.nrBuildUsers':

       … while evaluating the option `nix.settings':

       … while evaluating definitions from `/nix/store/asymc3nsl739p1wwr0w6xbjnqs3qb94p-source/nixos/modules/services/system/nix-daemon.nix':

       … while evaluating the option `nix.package':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: nixVersions.unstable has been removed. For bleeding edge (Nix master, roughly weekly updated) use nixVersions.git, otherwise use nixVersions.latest.
```

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.7, NixOS, 24.05 (Uakari), 24.05.20240427.58a1abd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/801l7gvdz7yaibhjsxqx82sc7zkakjbq-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310615

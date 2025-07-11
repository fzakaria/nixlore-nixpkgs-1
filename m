From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/users: users.users.root.isNormalUser = true; causes weird eval problem
Date: Fri, 11 Jul 2025 19:37:26 +0000
Message-ID: <424404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424404
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Setting `users.users.root.isNormalUser = true;` causes a non-informative error.
The error message is not related to isNormalUser. I was hunting for duplicate definitions downstream in a users test file but there was none.
The actual problem was that the person set `root.isNormalUser = true;`

### Steps to reproduce

Minimal reproducer:
```nix
  nixos = import ./nixos/lib/eval-config.nix {
    modules = [
      {
        fileSystems."/".device = "/dev/null";
        boot.loader.systemd-boot.enable = true;
      }
      {
        # THIS IS THE NASTY LINE
        users.users.root.isNormalUser = true;
        nixpkgs.system = "x86_64-linux";
      }
    ];
  };
```
```nix-repl
nix-repl> nixos.config.system.build.toplevel
evaluation warning: system.stateVersion is not set, defaulting to 25.05. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
error:
       … while calling the 'head' builtin
         at /home/johannes/git/nixpkgs/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while evaluating the attribute 'value'
         at /home/johannes/git/nixpkgs/lib/modules.nix:1103:7:
         1102|     // {
         1103|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1104|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/home/johannes/git/nixpkgs/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `users.users.root.shell':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `users.users.root.shell' is defined multiple times while it's expected to be unique.

       Definition values:
       - In `/home/johannes/git/nixpkgs/nixos/modules/config/users-groups.nix': <derivation bash-interactive-5.2p37>
       - In `/home/johannes/git/nixpkgs/nixos/modules/config/users-groups.nix': <derivation bash-interactive-5.2p37>
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```
### Expected behaviour

- [ ] Add an Assertion
- [ ] make sure NixOS internal definitions are not duplicated, because the user gets a wrong and misleading error message

### Screenshots

_No response_

### Relevant log output
```console
 Definition values:
       - In `/home/johannes/git/nixpkgs/nixos/modules/config/users-groups.nix': <derivation bash-interactive-5.2p37>
       - In `/home/johannes/git/nixpkgs/nixos/modules/config/users-groups.nix': <derivation bash-interactive-5.2p37>
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.11 (Xantusia), 25.11.19800101.ceb24d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.29.1`
 - nixpkgs: `/nix/store/zjg47lnn9zksy2lkd1507cr6ispxizas-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/424404

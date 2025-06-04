From: "nerfingen" <nerfingen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/murmur: attribute lib.toString is missing
Date: Wed, 04 Jun 2025 17:39:52 +0000
Message-ID: <413989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413989
X-GitHub-Login: nerfingen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

If I try to use the murmur module build fails with an error (see log output).
(And I couldn't find this problem mentioned in a different issue)


### Steps to reproduce

set `services.murmur.enable = true;` in a system config and build the system.

### Expected behaviour

The system builds successfully

### Screenshots

_No response_

### Relevant log output

```console
error:
       … while calling the 'head' builtin
         at /nix/store/598bwpbm79mn5d62byhsgh1wqn9b16c2-nixos/nixos/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while evaluating the attribute 'value'
         at /nix/store/598bwpbm79mn5d62byhsgh1wqn9b16c2-nixos/nixos/lib/modules.nix:1084:7:
         1083|     // {
         1084|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1085|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/598bwpbm79mn5d62byhsgh1wqn9b16c2-nixos/nixos/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/598bwpbm79mn5d62byhsgh1wqn9b16c2-nixos/nixos/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.murmur.serviceConfig':

       … while evaluating definitions from `/nix/store/598bwpbm79mn5d62byhsgh1wqn9b16c2-nixos/nixos/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.murmur.preStart':

       … while evaluating definitions from `/nix/store/598bwpbm79mn5d62byhsgh1wqn9b16c2-nixos/nixos/nixos/modules/services/networking/murmur.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'toString' missing
       at /nix/store/598bwpbm79mn5d62byhsgh1wqn9b16c2-nixos/nixos/nixos/modules/services/networking/murmur.nix:15:23:
           14|
           15|     autobanAttempts=${lib.toString cfg.autobanAttempts}
             |                       ^
           16|     autobanTimeframe=${lib.toString cfg.autobanTimeframe}
       Did you mean isString?
```

### Additional context

It seems to be commit `f13ada1223f8 nixos/murmur: Get rid global lib expansion` from the 31st of May

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.11 (Xantusia), 25.11pre805967.62b852f6c674`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/598bwpbm79mn5d62byhsgh1wqn9b16c2-nixos/nixos`

### Notify maintainers


@felixsinger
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
GitHub: https://github.com/NixOS/nixpkgs/issues/413989

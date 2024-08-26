From: "jsimonetti" <jsimonetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Postfix inside systemd-nspawn -U minor permission issue during setup
Date: Mon, 26 Aug 2024 07:33:09 +0000
Message-ID: <337411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337411
X-GitHub-Login: jsimonetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running a postfix service inside a nixos systemd-nspawn container there is a minor permission issue during the PreStart phase.
The script `postfix-setup.service` tries to preserve uid and permission from the maps while issuing a postmap command. The original uid is however the one from the nix store. This uid is a (semi)random uid when the container is started with the extra argument `-U`.
Adding the arguments `-p -o` in https://github.com/NixOS/nixpkgs/blob/797f7dc49e0bc7fab4b57c021cdf68f595e47841/nixos/modules/services/mail/postfix.nix#L754 makes the command ignore these permissions.
(the `postalias` command 4 lines up already has the `-p -o` arguments which have identical effect for the aliases.db)

### Steps To Reproduce
Add the `extraFlags = [ "-U" ];` to a container running a postfix service.

### Expected behavior
the postfix-setup script should not cause an error.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.46, NixOS, 24.05 (Uakari), 24.05.20240822.797f7dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/zcrpxh0i2h3iaahvq6bsm48a0rk5ngr9-5z81la6av4j0ckp0w1949lxiwjyyykks-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337411

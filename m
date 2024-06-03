From: "andeee" <andeee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/sssd: enabled kcm breaks upgrade from nixos-23.11 to nixos-24.05
Date: Mon, 03 Jun 2024 07:04:08 +0000
Message-ID: <316825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316825
X-GitHub-Login: andeee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm currently trying to upgrade my nixos-23.11 to nixos-24.05 and I have a problem with module sssd bc `{ security.sssd.kcm = true }` leads to the following error when doing a `nixos-rebuild dry-build`:
```
       error:
       Failed assertions:
       - The option definition `krb5.libdefaults' in `/nix/store/i1aw9jjgxcvyd642s12kw3iasmarwd42-source/nixos/modules/services/misc/sssd.nix' no longer has any effect; please remove it.
       The option `krb5.libdefaults' has been removed. Use
       `security.krb5.settings.libdefaults' for structured configuration.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. set `{ security.sssd.kcm = true }`
2. run `nixos-rebuild dry-build`
3. watch rebuild fail

### Expected behavior
Rebuild should work as in nixos-23.11

### Screenshots
--

### Additional context
It looks like the krb5 rewrite of setting causes the issue, looks like a minor fix
https://github.com/NixOS/nixpkgs/blob/25b1c9ba2ab16bb95ee74666fa761911b8f67cad/nixos/modules/services/misc/sssd.nix#L148

### Notify maintainers
@bbigras

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.90, NixOS, 23.11 (Tapir), 23.11.20240512.44072e2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316825

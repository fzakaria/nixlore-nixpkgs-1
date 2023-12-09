From: "LDprg" <LDprg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apparmor service fails to start after nixos-rebuild switch
Date: Sat, 09 Dec 2023 16:39:18 +0000
Message-ID: <273164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273164
X-GitHub-Login: LDprg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Apparmour service doesn't reload correctly after a system switch.

### Steps To Reproduce
Steps to reproduce the behavior:
1. change anything in config with apparmor enabled
2. run nixos-rebuild switch
3. view error of apparmor service failing to restart

### Expected behavior
No error, apparmor starting as it should

### Additional context

Here my service log:
```
Dez 09 17:23:37 LD-Laptop systemd[1]: Starting Load AppArmor policies...
Dez 09 17:23:37 LD-Laptop systemd[1]: Finished Load AppArmor policies.
Dez 09 17:27:03 LD-Laptop systemd[1]: Reloading Load AppArmor policies...
Dez 09 17:27:03 LD-Laptop aa-remove-unknown[18667]: ERROR: Unable to read apparmorfs profiles file
Dez 09 17:27:03 LD-Laptop systemd[1]: apparmor.service: Control process exited, code=exited, status=1/FAILURE
Dez 09 17:27:03 LD-Laptop systemd[1]: Reload failed for Load AppArmor policies.
```

### Notify maintainers

@ju1m 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.1-zen1, NixOS, 23.11 (Tapir), 23.11.20231207.b4372c4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/vdap779dm1xfpr35xvfb9a1yiqiw9n89-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273164

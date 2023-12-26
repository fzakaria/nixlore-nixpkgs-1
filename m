From: "rishid" <rishid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tailscale: package is not using option extraUpFlags
Date: Tue, 26 Dec 2023 12:52:14 +0000
Message-ID: <276912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276912
X-GitHub-Login: rishid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Tailscale package is not using the `extraUpFlags` unless `authKeyFile` is set.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable tailscale and set a flag
``` 
  services.tailscale.enable = true;
  services.tailscale.extraUpFlags = ["--ssh" ];
```
2. `nixos-rebuild switch`
3. `ps -ef | grep tailscaled`  ==> no flags are used

### Expected behavior
Flags are used

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Code reference: https://github.com/NixOS/nixpkgs/blob/a2c4338855f665358aabd3a307d640d3ce6abd56/nixos/modules/services/networking/tailscale.nix#L112

extraUpFlags is only used inside the if of auth key not being null check.

### Notify maintainers
@evandeaubl @jwygoda @Enzime 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.68, NixOS, 23.11 (Tapir), 23.11.2130.d65bceaee0fb`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/276912

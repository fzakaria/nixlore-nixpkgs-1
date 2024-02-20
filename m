From: "mprasil" <mprasil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Service configuration for keyd is missing CAP_SETGID
Date: Tue, 20 Feb 2024 09:35:59 +0000
Message-ID: <290161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290161
X-GitHub-Login: mprasil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When service is starting it will print out the following line:
```
WARNING: failed to set effective group to "keyd" (make sure the group exists)
```
This suggests that the service [wants to](https://github.com/rvaiya/keyd/blob/88b9b81b8d6255858b68e408ff5500631c51824d/src/ipc.c#L13-L24) `setgid` into the `keyd` group. However if user tries and adds `users.groups.keyd = {};` into their config, keyd no longer starts properly:
```
keyd[74488]: setgid: Operation not permitted
systemd[1]: keyd.service: Main process exited, code=exited, status=255/EXCEPTION
```
The reason is that the [configuration](https://github.com/NixOS/nixpkgs/blob/e0da498ad77ac8909a980f07eff060862417ccf7/nixos/modules/services/hardware/keyd.nix#L146) is missing `CAP_SETGID`.

This can be resolved by setting following:
```nix
systemd.services.keyd.serviceConfig.CapabilityBoundingSet = [
  "CAP_SETGID"                                               
];                                                           
```
But perhaps that capability should be there by default or conditionally if `keyd` group exists?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable keyd service: `services.keyd.enable = true;`
2. Declare keyd group: `users.groups.keyd = {};`
3. Observe keyd crashing on startup: `journalctl -u keyd`

### Expected behavior
The service starts.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@peterhoeg

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.76, NixOS, 23.11 (Tapir), 23.11.20240213.01885a0`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/290161

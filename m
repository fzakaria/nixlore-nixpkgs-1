From: "StoicDeveloper" <StoicDeveloper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Laptop hibernates with lid closed even when `lidSwitchExternalPower = "ignore"` on unstable
Date: Thu, 01 Aug 2024 20:44:22 +0000
Message-ID: <331602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331602
X-GitHub-Login: StoicDeveloper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When on unstable branch, and `services.logind.lidSwitchExternalPower = "ignore"` is set, closing the laptop lid will trigger the default behaviour. In my case the result was that the computer disconnects from the network, such that it can no longer be controlled from SSH and instead requires manual intervention.

### Steps To Reproduce
Steps to reproduce the behavior:
1. With laptop lid closed, and connected over SSH, start on stable, install unstable branch with `services.logind.lidSwitchExternalPower = "ignore"` in configuration.nix
2. Rebuild, and notice that the computer still works
3. Reboot
4. SSH connection doesn't reopen, and can now only be accessed while the laptop lid is open

### Expected behavior
lidSwitch options will operate as described in the docs. That is, the laptop will not hibernate when closed, and will still be accessible over ssh.


### Additional context
Resetting back to stable branch fixes the problem.

### Notify maintainers

@nh2 

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.42, NixOS, 24.11 (Vicuna), 24.11pre659698.52ec9ac3b123`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331602

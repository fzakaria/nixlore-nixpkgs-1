From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: system instability after `nixos-rebuild switch` on `nixos-unstable`
Date: Sat, 04 May 2024 00:17:37 +0000
Message-ID: <308925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308925
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I upgraded my Nixpkgs as follows:

```
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/58a1abdbae3217ca6b702f03d3b35125d88a2994' (2024-04-27)
  → 'github:NixOS/nixpkgs/63c3a29ca82437c87573e4c6919b09a24ea61b0f' (2024-05-02)
```

and after `nixos-rebuild switch`ing, I experienced the same symptoms on 3 different machines:

* Trying to `ssh` in to the machine took a very long time to give me a shell on the remote host
* The `poweroff` command failed to do anything, printing "Failed to set wall message, ignoring: Connection timed out", and "Call to Reboot failed: Connection timed out"
* `nixos-rebuild switch` printed `stopping the following units: dbus-broker.service, systemd-sysctl.service` (among other, likely to be unrelated, services)

On the system with graphics, `sway` crashed immediately after the switchover.

### Steps To Reproduce

1. Run a NixOS system on 58a1abdbae3217ca6b702f03d3b35125d88a2994
2. From that running system, `nixos-rebuild switch` to 63c3a29ca82437c87573e4c6919b09a24ea61b0f
3. Kaboom

### Expected behavior

No kaboom.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.8, NixOS, 24.05 (Uakari), 24.05.20240502.63c3a29`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/p69bcs7ma6ijj8v9xsrg3nq3nn8ryn95-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308925

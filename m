From: "iamcult" <iamcult@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDDM does not inherit XKB layout
Date: Tue, 30 Apr 2024 02:20:36 +0000
Message-ID: <307882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307882
X-GitHub-Login: iamcult
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using SDDM and Plasma 6 in nixos-unstable, SDDM does not inherit the keyboard layout I have set with `services.xserver.xkb.layout`. It instead uses the default of en-us. I can confirm that the correct layout is set with `localectl status`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable SDDM with `services.displayManager.sddm.enable = true;`
2. Set a keyboard layout with `services.xserver.xkb.layout`
3. Rebuild and reboot into SDDM

### Expected behavior
SDDM inherits the keyboard layout from my system locale.

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.28, NixOS, 24.05 (Uakari), 24.05.20240427.58a1abd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/801l7gvdz7yaibhjsxqx82sc7zkakjbq-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/307882

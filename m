From: "Tubo" <Tubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Large amount of collisions between icon themes (Breeze and Papirus)
Date: Sat, 24 Aug 2024 12:55:44 +0000
Message-ID: <337007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337007
X-GitHub-Login: Tubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After installing `papiprus-icon-theme`, a large amount of warning popped up on rebuild:

One example:
```
warning: collision between `/nix/store/7vcz5xwa48dymc5ph92qm83zrkzgi6p4-breeze-icons-6.5.0/share/icons/breeze-dark/status/64/security-high.svg' and `/nix/store/sgwz86ng93zil1car1il4jcqwycqjlb7-papirus-icon-theme-20240501/share/icons/breeze-dark/status/64/security-high.svg'
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `papirus-icon-theme` to `systemPackages` on Plasma6
2. `nixos-rebuild switch`

### Expected behavior
Rebuild success without warning.

### Additional context
More examples:
```
warning: collision between `/nix/store/7vcz5xwa48dymc5ph92qm83zrkzgi6p4-breeze-icons-6.5.0/share/icons/breeze-dark/status/32/call-missed.svg' and `/nix/store/sgwz86ng93zil1car1il4jcqwycqjlb7-papirus-icon-theme-20240501/share/icons/breeze-dark/status/32/call-missed.svg'
warning: collision between `/nix/store/7vcz5xwa48dymc5ph92qm83zrkzgi6p4-breeze-icons-6.5.0/share/icons/breeze-dark/status/32/call-outgoing.svg' and `/nix/store/sgwz86ng93zil1car1il4jcqwycqjlb7-papirus-icon-theme-20240501/share/icons/breeze-dark/status/32/call-outgoing.svg'
warning: collision between `/nix/store/7vcz5xwa48dymc5ph92qm83zrkzgi6p4-breeze-icons-6.5.0/share/icons/breeze-dark/status/32/rotation-allowed.svg' and `/nix/store/sgwz86ng93zil1car1il4jcqwycqjlb7-papirus-icon-theme-20240501/share/icons/breeze-dark/status/32/rotation-allowed.svg'
warning: collision between `/nix/store/7vcz5xwa48dymc5ph92qm83zrkzgi6p4-breeze-icons-6.5.0/share/icons/breeze-dark/status/32/rotation-locked-landscape.svg' and `/nix/store/sgwz86ng93zil1car1il4jcqwycqjlb7-papirus-icon-theme-20240501/share/icons/breeze-dark/status/32/rotation-locked-landscape.svg'
warning: collision between `/nix/store/7vcz5xwa48dymc5ph92qm83zrkzgi6p4-breeze-icons-6.5.0/share/icons/breeze-dark/status/32/rotation-locked-portrait.svg' and `/nix/store/sgwz86ng93zil1car1il4jcqwycqjlb7-papirus-icon-theme-20240501/share/icons/breeze-dark/status/32/rotation-locked-portrait.svg'
warning: collision between `/nix/store/7vcz5xwa48dymc5ph92qm83zrkzgi6p4-breeze-icons-6.5.0/share/icons/breeze-dark/status/32/task-recurring.svg' and `/nix/store/sgwz86ng93zil1car1il4jcqwycqjlb7-papirus-icon-theme-20240501/share/icons/breeze-dark/status/32/task-recurring.svg'
warning: collision between `/nix/store/7vcz5xwa48dymc5ph92qm83zrkzgi6p4-breeze-icons-6.5.0/share/icons/breeze-dark/status/64/image-missing.svg' and `/nix/store/sgwz86ng93zil1car1il4jcqwycqjlb7-papirus-icon-theme-20240501/share/icons/breeze-dark/status/64/image-missing.svg'
warning: collision between `/nix/store/7vcz5xwa48dymc5ph92qm83zrkzgi6p4-breeze-icons-6.5.0/share/icons/breeze-dark/status/64/security-high.svg' and `/nix/store/sgwz86ng93zil1car1il4jcqwycqjlb7-papirus-icon-theme-20240501/share/icons/breeze-dark/status/64/security-high.svg'
warning: collision between `/nix/store/7vcz5xwa48dymc5ph92qm83zrkzgi6p4-breeze-icons-6.5.0/share/icons/breeze-dark/status/64/security-low.svg' and `/nix/store/sgwz86ng93zil1car1il4jcqwycqjlb7-papirus-icon-theme-20240501/share/icons/breeze-dark/status/64/security-low.svg'
warning: collision between `/nix/store/7vcz5xwa48dymc5ph92qm83zrkzgi6p4-breeze-icons-6.5.0/share/icons/breeze-dark/status/64/security-medium.svg' and `/nix/store/sgwz86ng93zil1car1il4jcqwycqjlb7-papirus-icon-theme-20240501/share/icons/breeze-dark/status/64/security-medium.svg'
```

### Notify maintainers

@romildo @moni-dz 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.47, NixOS, 24.11 (Vicuna), 24.11pre669741.c374d94f1536`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337007

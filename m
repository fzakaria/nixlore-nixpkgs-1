From: "Sicheng-Pan" <Sicheng-Pan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE Connect cannot browse device in Plasma 6
Date: Mon, 13 May 2024 02:30:43 +0000
Message-ID: <311236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311236
X-GitHub-Login: Sicheng-Pan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I cannot browse my android device with KDE Connect in Plasma 6. If I try to open my phone in Dolphin, I receive the following error message.
```
Error when accessing filesystem. sshfs finished with exit code 1 
```

When I compare the nix package definition for [`libsForQt5.kdeconnect-kde`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/kde/kdeconnect-kde.nix#L77) and [`kdePackages.kdeconnect-kde`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/kde/gear/kdeconnect-kde/default.nix#L12), I notice that the older one manually add `sshfs` in the `PATH`:

https://github.com/NixOS/nixpkgs/blob/062ca2a9370a27a35c524dc82d540e6e9824b652/pkgs/applications/kde/kdeconnect-kde.nix#L72-L74

I'm wondering if this could be the source of issue.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Browse device using KDE Connect via Dolphin in Plasma 6

### Expected behavior
I should be able to browse my device in Dolphin

### Additional context
If I remember correctly KDE Connect worked for me in Plasma 5.

### Notify maintainers
@K900 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.9, NixOS, 24.05 (Uakari), 24.05.20240511.062ca2a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/pfc56yr7y3wflvbgnrpscf2n1m4j3xd7-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311236

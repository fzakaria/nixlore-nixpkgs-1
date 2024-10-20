From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma-workspace: substitution broken in plasma-ksplash-ready.service
Date: Sun, 20 Oct 2024 15:16:19 +0000
Message-ID: <350037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350037
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`plasma-ksplash-ready.service: Unable to locate executable '-session': No such file or directory`
```
❯ systemctl --user cat plasma-ksplash-ready.service
# /run/current-system/sw/share/systemd/user/plasma-ksplash-ready.service
[Unit]
Description=KSplash "ready" Stage
Wants=plasma-core.target
After=plasma-core.target
PartOf=graphical-session.target

[Service]
Type=oneshot
ExecStart= --session --reply-timeout=1 --type=method_call --dest=org.kde.KSplash /KSplash org.kde.KSplash.setStage string:ready
Slice=session.slice
```
It causes KDE splash screen to take about 30 seconds until getting into the desktop.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install KDE plasma 6.2.1.1
2. Boot

### Expected behavior
The splash screen usually takes a few seconds to finish.

### Notify maintainers

@K900

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.4, NixOS, 24.11 (Vicuna), 24.11.20241020.eae12a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/cg2ygk1w3mp1wmvi1p03d2lxyqnchs97-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350037

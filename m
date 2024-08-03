From: "lierdakil" <lierdakil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing mdcheck script
Date: Sat, 03 Aug 2024 22:46:10 +0000
Message-ID: <332096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332096
X-GitHub-Login: lierdakil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When `swraid` is enabled, also systemd timer units `mdcheck_start` etc are installed. `mdcheck_start.service` and `mdcheck_continue.service` include references to `/usr/share/mdadm/mdcheck` script. But the script is missing in that location. In fact, it's missing from the mdadm closure entirely.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable swraid
2. `systemctl cat mdcheck_start`, note `ExecStart` referencing `/usr/share/mdadm/mdcheck`
3. Observe that `/usr/share/mdadm/mdcheck` does not, in fact, exist

### Expected behavior

The `ExecStart` path to point to an existing file.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

Nixpkgs 7bba2df68503b68634e0070483ddaf6d59dc6530

### Notify maintainers

I guess @ekleog?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.05 (Uakari), 24.05.20240728.7bba2df`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/vmpqgycgppcl0limg2xsl1sbr6d716jx-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332096

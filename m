From: "devraza" <devraza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Scrutiny tries to start before influxdb has started
Date: Mon, 03 Jun 2024 20:27:09 +0000
Message-ID: <317017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317017
X-GitHub-Login: devraza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When installing scrutiny for the first time, and after rebuilding, scrutiny attempts to start before the database service has started, causing it to fail. This can be easily fixed by manually restarting the scrutiny service, however.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `services.scrutiny.enable = true;` to configuration
2. Rebuild
3. Scrutiny fails to start

### Expected behavior
Scrutiny starts with no issues and without any manual intervention.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/47157273/09125321-6fb2-4e56-9d08-bad82e50b9ac)

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.1-cachyos, NixOS, 24.11 (Vicuña), 24.11.20240527.9ca3f64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/b2xy0gk6sd3fc8zamarfzach5f3wpkvi-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317017

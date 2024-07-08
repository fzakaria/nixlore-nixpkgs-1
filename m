From: "wskeele" <wskeele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: duplicity: Could not initialize backend: No module named 'invoke'
Date: Mon, 08 Jul 2024 14:01:33 +0000
Message-ID: <325551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325551
X-GitHub-Login: wskeele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Duplicity service fails due to missing module

### Steps To Reproduce
Enable duplicity with "services.duplicity.enable = true"

### Expected behavior
Duplicity backups running

### Screenshots
From journalctl:
```
duplicity-start[1616592]: + /nix/store/srikxkvmhpy1qa5r02w8jbh993br8yb3-duplicity-2.2.3/bin/duplicity cleanup scp://<redacted> --force --archive-dir /var/lib/duplicity
duplicity-start[1616600]: BackendException: Could not initialize backend: No module named 'invoke'
```
### Additional context
About to submit a PR for this which just adds the invoke python module and seems to solve the issue

### Notify maintainers
@corngood

### Metadata
```bash
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.33, NixOS, 24.11 (Vicuna), 24.11.20240616.b60ebf5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/5w7nhyvrgsa81h0kyifmbl6j97hvlzh5-source`
```
Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325551

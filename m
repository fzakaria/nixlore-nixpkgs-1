From: "cotswold66" <cotswold66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Restic wrapper does not run as restic user
Date: Sun, 14 Jan 2024 14:44:00 +0000
Message-ID: <280947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280947
X-GitHub-Login: cotswold66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
services.restic.backups.\<name\>.createWrapper creates a restic wrapper using the same environment variables as the systemd service. However, when the systemd unit is created with a non-root user (services.restic.backups.\<name\>.user) the wrapper does not account for the non-root user. As such, the restic-\<name\> command cannot be run by the non-root user and must be run as root.

The workaround is to use restic directly, set the environment variables manually, which allows the non-root user to mount the repo in home directory.

Or, to use as root, and them open a root file browser to browse.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a restic service as a non-root user
2. Unable to use restic-\<name\> as non-root user.
3. ...

### Expected behavior
Using restic-\<name\> mount ~/mnt would mount the repo in ~/mnt and allow browsing with a file manager without requiring root permissions

### Additional context
Add any other context about the problem here.

### Notify maintainers
@ajs124

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.71, NixOS, 23.11 (Tapir), 23.11.20240108.6723fa4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280947

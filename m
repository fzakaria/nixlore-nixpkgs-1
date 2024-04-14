From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-version --json` is missing `configurationRevision`, `--configuration-revision` broken
Date: Sun, 14 Apr 2024 02:12:05 +0000
Message-ID: <303945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303945
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On recent versions of nixpkgs (`nixos-unstable`/`1042fd8b148a9105f3c0aca3a6177fd1d9360ba5`), the following command does not give the expected commit hash even when the machine config comes from a flake under version control, with no local changes:
```
$ nixos-version --configuration-revision
/run/current-system/sw/bin/nixos-version: configuration revision is unknown
```
Similarly the output of `nixos-version --json` also does not contain the expected `configurationRevision` key.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build a machine configuration from a config that is committed to version control with
   ```
   nixos-rebuild boot --use-remote-sudo --flake ~/nixos-config#
   ```
3. Boot the configuration that you have built
4. Observe that the config hashes are missing from the `nixos-version` commands described above

### Expected behavior
Those hashes should be part of the command output.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303945

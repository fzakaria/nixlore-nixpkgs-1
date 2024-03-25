From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unbound variable errors in `genericBuild`
Date: Mon, 25 Mar 2024 03:46:29 +0000
Message-ID: <298830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298830
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Unbound variable errors are inside `stdenv` `setup.sh` and setup hooks, causing build inside `nix-shell` or `nix develop` to fail when `set -u`.

It would be great if we require these setup scripts pass through `ShellCheck` whenever changes are submitted.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `cd` to an empty directory
2. Enter the development shell `nix develop github:NixOS/nixpkgs/nixos-unstable#hello`
3. Run `set -u`
4. Run Bash function `genericBuid`
5. See error `bash: NIX_LOG_FD: unbound variable`
6. Fix the above error by quoting `NIX_LOG_FD` properly in `pkgs/stdenv/generic/setup.sh`, and other unbound errors from setup hooks will pop up.

### Expected behavior
No unbound variables when executing `genericBuild` from a development shell.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@Ninlives @Artturin (author and committer of #230874)
@Ericson2314 (committer who often appears in PRs related to `setup.sh`)

### Metadata
This issue happens to both `nixos-unstable` and `nixos-23.11`.

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-rc2, NixOS, 23.11 (Tapir), 23.11.20231212.cf28ee2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/ch82i0ka6gw80amas17rfy392yyidpsf-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298830

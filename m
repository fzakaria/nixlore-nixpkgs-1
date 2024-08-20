From: "heitorPB" <heitorPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AWS ssm-session-manager-plugin installed with incorrect name
Date: Tue, 20 Aug 2024 17:49:31 +0000
Message-ID: <336121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336121
X-GitHub-Login: heitorPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`aws` expects the [SSM manager plugin](https://docs.aws.amazon.com/systems-manager/latest/userguide/session-manager-working-with-install-plugin.html) to be named `session-manager-plugin` (and reachable in `$PATH`). The `ssm-session-manager-plugin` package installs the plugin with name `sessionmanagerplugin-main`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell nixpkgs#ssm-session-manager-plugin`
2. Check the binary name: `session<TAB>` or go to `/nix/store/a7l38x3i093fnwj2cyn48nzgkxidk25w-ssm-session-manager-plugin-1.2.650.0/bin` and check the file name.

### Expected behavior

The binary named `session-manager-plugin`

### Additional context
Add any other context about the problem here.

### Notify maintainers

@amarshall @martinbaillie

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.11 (Vicuna), 24.11.20240721.68c9ed8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/afawjm6nv8m5aagkcqxlxgrr5qpyh6cm-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336121

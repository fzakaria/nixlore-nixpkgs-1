From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: autopsy : problem with sleuth kit JNI. Test Call failed, missing library being looked up in /tmp
Date: Sun, 01 Sep 2024 18:31:59 +0000
Message-ID: <338870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338870
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
autopsy seems to crash at startup says a file is missing from `/tmp`, a library :
![image](https://github.com/user-attachments/assets/8d9b7707-636c-4ce0-a68b-9c107a8c8673)

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p autopsy`
2. type `autopsy` in terminal
3. ...

### Expected behavior
Should work, and maybe should use `$TMP` or `$TMPDIR`, as it is set to `/run/user/$UID`

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
[This issue may be related or could help](https://github.com/sleuthkit/autopsy/issues/3829)

### Notify maintainers

\@lennartcl (sorry for the wrong ping)

@zebreus

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.4, NixOS, 24.05 (Uakari), 24.05.4169.797f7dc49e0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"agenix, home-manager-24.05.tar.gz, nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338870

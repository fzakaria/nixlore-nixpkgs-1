From: "necauqua" <necauqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: borgbackup: extraCreateArgs (and other args) are broken
Date: Fri, 28 Jun 2024 23:31:22 +0000
Message-ID: <323262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323262
X-GitHub-Login: necauqua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`extraCreateArgs` escapes the args, breaking them because they are not expanded by bash, being passed from systemd through an env var. Easier to understand with the repro:

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up a borgbackup job `test` with `extraCreateArgs = [ "--exclude-caches" ]`
2. `systemctl cat borgbackup-job-test` will have a line `Environment="extraCreateArgs='--exclude-caches'"`
3. `systemctl start borgbackup-job-test` will then fail with `borg create: error: argument ARCHIVE: "'--exclude-caches'": No archive specified`
4. Manually setting extraCreateArgs correctly in the `preHook` works around the issue.

### Expected behavior
It should work as expected, I assume the same issue applies to other extraArgs parameters.

### Notify maintainers

@dotlambda
<!--

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
λ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.9, NixOS, 24.11 (Vicuna), 24.11.20240624.2893f56`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.0`
 - channels(necauqua): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/vsbi6gfwf2bdamw0d0d9xndb1rrxfnbk-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323262

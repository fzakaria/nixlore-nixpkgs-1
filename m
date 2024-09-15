From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yarnInstallHook tmp directory polluting result
Date: Sun, 15 Sep 2024 21:37:14 +0000
Message-ID: <342151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342151
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`yarnInstallHook` is currently using `mktemp -d yarnInstallHook.XXXXXX` this command creates the temporary directory inside the current working directory instead of in `/tmp`.

This can cause the generated directory to be included in the final package, as I'm assuming `yarn pack` accidentally picked it up.
I encountered this while working on https://github.com/NixOS/nixpkgs/pull/342145 and https://github.com/NixOS/nixpkgs/pull/342153

### Expected behavior
The temporary directory is not included in the output

### Possible solutions
- use `mktemp -d`
- use `mktemp -d --suffix=-yarnInstallHook` (output is of the format `/tmp/tmp.XXXXXXXXXX-yarnInstallHook`)
  - note: this isn't really used across nixpkgs
- use something else

### Notify maintainers
@lelgenio

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.51, NixOS, 24.11 (Vicuna), 24.11.20240915.9299cdf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/i6ljzmbd9jk67xnxlwqs7kv3wap56j05-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342151

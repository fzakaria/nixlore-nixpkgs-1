From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Megasync_and_megacmd_refuse_to_build,_because_package_=E2=80=98?= =?utf-8?q?freeimage-unstable-2021-11-01=E2=80=99_is_marked_as_insecure?=
Date: Fri, 23 Feb 2024 18:41:08 +0000
Message-ID: <290949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290949
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Megasync and megacmd won't build, because one of the packages they depend on, ‘freeimage-unstable-2021-11-01’  is marked as insecure. The error reads: 

error: Package ‘freeimage-unstable-2021-11-01’ in /nix/store/gzf4zwcakda1nykn6h0avh45xhjhvsz4-source/pkgs/development/libraries/freeimage/default.nix:72 is marked as insecure, refusing to evaluate.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try building a system which includes the packages `megasync` or `megacmd`
2. Notice that you get an error `error: Package ‘freeimage-unstable-2021-11-01’ in /nix/store/gzf4zwcakda1nykn6h0avh45xhjhvsz4-source/pkgs/development/libraries/freeimage/default.nix:72 is marked as insecure, refusing to evaluate.`

### Expected behavior
I expect to be able to build my system which contains `megasync` and `megacmd`

### Notify maintainers

@michojel 
@alkeryn 
@Synthetica9 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.5, NixOS, 24.05 (Uakari), 24.05.20240218.b98a4e1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(jon): `"nixos"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290949

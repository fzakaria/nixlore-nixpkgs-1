From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 23.11: gcc12 always first in PATH when `nix-shell -p gcc11` or `nix-shell -p gcc13`
Date: Tue, 23 Jan 2024 15:13:17 +0000
Message-ID: <283248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283248
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In the last two weeks, a bug was introduced in NixOS 23.11. It works with the state from 2024-01-06 and not with the state from 2024-01-23.

When I run `nix-shell -p gcc11` or  `nix-shell -p gcc13`, always `gcc12` comes first in PATH. This also happens in an empty environment; when initially no gcc is in PATH. Also pure shells are affected.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p gcc11` or  `nix-shell -p gcc13`
2. `which -a gcc` shows:
  ```
  /nix/store/vylmp73qymnv4siaqn1kl2hghj07hrj8-gcc-wrapper-12.3.0/bin/gcc
  /nix/store/f94yr35af3xdiscbj6cp6kafvmn55gv9-gcc-12.3.0/bin/gcc
  /nix/store/nccy5ljli9i0aglfnh6m74f9f7cdd080-gcc-wrapper-13.2.0/bin/gcc
  /nix/store/rcr4bqw8nd84limc19kh12q68pxqzbyr-gcc-13.2.0/bin/gcc
  /etc/profiles/per-user/<user>/bin/gcc

  ```
### Expected behavior
Only one gcc in the selected version should be added.

### Screenshots
None.

### Additional context
I can verify it on multiple machines from multiple people.

### Notify maintainers

@Synthetica9 @vcunat @Ericson2314

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.1, NixOS, 23.11 (Tapir), 23.11.20240122.d7f206b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(pschuster): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/0zqp13i2jys5amxmyfxjr6kj62m7ncya-source`


```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283248

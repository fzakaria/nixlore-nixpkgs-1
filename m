From: "PygmySurfer" <PygmySurfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zfxtop is packaged for Darwin, but does not work
Date: Tue, 17 Sep 2024 13:55:53 +0000
Message-ID: <342548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342548
X-GitHub-Login: PygmySurfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
zfxtop only supports Linux, but is being packaged for Darwin

### Steps To Reproduce
Steps to reproduce the behavior:

1. Install the package:
```console
nix-shell -p zfxtop
```
2. Execute the program:
```console
[nix-shell:~]$ zfxtop
open /etc/hostname: no such file or directory
```
3. If we create an `/etc/hostname`:
```console
[nix-shell:~]$ zfxtop
open /proc/cpuinfo: no such file or directory
```
### Expected behavior
I wouldn't expect this program to be made available, as it does not support the target operating system.

### Screenshots

### Additional context
From the project's Github: "Note that this is only compatible with the linux kernel and x86 cpus at this time."

### Notify maintainers
@wozeparrot

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
these 2 paths will be fetched (0.01 MiB download, 0.10 MiB unpacked):
  /nix/store/x54apxwffmslyfhkm1621wc6sypmc2b1-DarwinTools-1
  /nix/store/0kqdx61lb79liablhh237h2vxybj4lgx-nix-info
copying path '/nix/store/x54apxwffmslyfhkm1621wc6sypmc2b1-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/0kqdx61lb79liablhh237h2vxybj4lgx-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.6`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/klesperance/.nix-defexpr/channels/nixpkgs`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342548

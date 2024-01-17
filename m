From: "cornerman" <cornerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package jetbrains.idea-community installs wrong version
Date: Wed, 17 Jan 2024 23:14:55 +0000
Message-ID: <281648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281648
X-GitHub-Login: cornerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Installing jetbrains.idea-community from the unstable channel should install version 2023.3.2. But you actually get version 2023.2.2.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-channel --add https://nixos.org/channels/nixos-unstable nixos-unstable
2. nix-env -iA nixos-unstable.jetbrains.idea-community

### Expected behavior
Expected this to install idea version 2023.3.2.

### Screenshots
```console
$ nix-env -iA nixos-unstable.jetbrains.idea-community
installing 'idea-community-2023.3.2'
building '/nix/store/gcazizq0cmykn9a8nz1wgcl4spdq82lk-user-environment.drv'
```
```console
$ idea-community --version
CompileCommand: exclude com/intellij/openapi/vfs/impl/FilePartNodeRoot.trieDescend bool exclude = true
IntelliJ IDEA 2023.2.2 (Community Edition)
Build #IC-232.9921.47
```
```console
$ ls -l $(which idea-community)
lrwxrwxrwx 4 root root 86  1. Jan 1970  /home/cornerman/.nix-profile/bin/idea-community -> /nix/store/1rq8h8zf6l3nxrb7vn3r2000hzrlgb7d-idea-community-2023.3.2/bin/idea-community*
```
### Additional context

### Notify maintainers
@edwtjo @gytis-ivaskevicius @steinybot @AnatolyPopov @tymscar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.11, NixOS, 23.11 (Tapir), 23.11.2962.b8dd8be3c790`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(cornerman): `"nixos-stable-23.11, nixos-unstable"`
 - channels(root): `"nixos-23.11, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281648

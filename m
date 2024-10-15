From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buck2: crashes on aarch64 with a 16k page size
Date: Tue, 15 Oct 2024 06:44:30 +0000
Message-ID: <348698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348698
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On aarch64 systems such as Asahi Linux, or Raspberry pi 5 devices that use a 16k page size buck2 will not run due to jemalloc.
```
<jemalloc>: Unsupported system page size
memory allocation of 64 bytes failed
```
### Steps To Reproduce

On an aarch64 host system with a 16k size, run:
```
nix run 'github:nixos/nixpkgs/master#buck2'
```
### Expected behavior

The `buck2` command and the `buck2 init` command should work.

### Screenshots

### Additional context

### Notify maintainers

@thoughtpolice

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

```
 - system: `"aarch64-linux"`
 - host os: `Linux 6.11.0-400.asahi.fc40.aarch64+16k, Fedora Linux Asahi Remix, 40 (KDE Plasma), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/mln6wr5z539qgldmsm4j1k8k0dm19yvz-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348698

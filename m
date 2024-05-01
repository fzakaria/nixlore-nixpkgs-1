From: "giggio" <giggio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Obsidian fails to start with `The SUID sandbox helper binary was found, but is not configured correctly`
Date: Wed, 01 May 2024 00:06:30 +0000
Message-ID: <308128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308128
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When starting obsidian I got this error:
```
[73448:0430/205321.652818:FATAL:setuid_sandbox_host.cc(158)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that /nix/store/gghjll0dfdrg1nahq9fvm6ii7qrdmld3-electron-28.3.1/libexec/electron/chrome-sandbox is owned by root and has mode 4755.
Trace/breakpoint trap (core dumped)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Obsidian with home-manager
2. Run `obsidian`

### Expected behavior
Obsidian starts.

### Screenshots
Not necessary.

### Additional context
I'm using home-manager. My config is here:
https://github.com/giggio/dotfiles/blob/main/config/home-manager/home.nix

### Workaround

If you run the following command Obsidian is able to start:
```bash
sudo chmod 4755 /nix/store/gghjll0dfdrg1nahq9fvm6ii7qrdmld3-electron-28.3.1/libexec/electron/chrome-sandbox
```
### Notify maintainers

@atila @conradmearns @zaninime @qbit @kashw2 @w-lfchen

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/mh3dkpww5py0fnrihk45pw7hvkj5fxxc-nix-info
copying path '/nix/store/mh3dkpww5py0fnrihk45pw7hvkj5fxxc-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-31-generic, Ubuntu, 24.04 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/giggio/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308128

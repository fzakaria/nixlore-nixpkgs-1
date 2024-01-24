From: "pranavsetpal" <pranavsetpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sage(math): cannot install optional packages
Date: Wed, 24 Jan 2024 22:22:25 +0000
Message-ID: <283620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283620
X-GitHub-Login: pranavsetpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running `sage -i <name_of_package>` normally installs an optional package (https://doc.sagemath.org/html/en/reference/spkg/#optional-packages), but it returns
```
Error: unknown option: -i
```instead.

### Steps To Reproduce
1. Install Sage
2. Run `sage -i`

### Expected behavior
The optional package should install.

### Additional context
I'm currently running sage 10.2 from master, but the same thing happened on sage 10.0 as well. I looked through `nixpkgs/.../sage` and didn't find any explicit code to remove this functionality, so I'm a little confused why it's not available.
Ideally this behavior should be declarative, either how `nvim-treesitter` packages can be installed with `nvim-treesitter.withPlugins`, or via nixos options or package overrides. (This might be considered a feature request, but seeing as I found no explicit mention to not include it, I've set this as a bug right now)

### Notify maintainers
@timokau @7c6f434c @omasanori @collares

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.1, NixOS, 24.05 (Uakari), 24.05.20240121.612f972`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283620

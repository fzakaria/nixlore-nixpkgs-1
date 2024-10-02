From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vento Treesitter grammar crashes Neovim
Date: Wed, 02 Oct 2024 12:45:32 +0000
Message-ID: <345923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345923
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On opening any [Vento](https://vento.js.org/) file using Vento's syntax, Neovim crashes with no errors in the log

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open a file like so
```html
<!DOCTYPE html>
<html lang="en">
        <body>
                <h1>Hello world!</h1>
                {{ include "other_file.vto" }}
        </body>
</html>
```
### Expected behavior
Vento treesitter highlighting works

### Screenshots
n/a

### Additional context
Removing Vento specific syntax like `{{ include "other_file".vto }}` in the above file doesn't cause a crash, so this doesn't appear to be an issue with its injections. This is also not reproducible when installing the grammar through `nvim-treesitter` itself

### Notify maintainers

@figsoda

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/r2hk87rfvc5fpfbl2bj64a3x7mcq9f6c-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.153.1-microsoft-standard-WSL2, NixOS, 24.11 (Vicuna), 24.11.20240929.06cf0e1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/seth/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/seth/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/seth/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/seth/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/cfl6rqw64ndbh2m0qapg410jf4xmycia-lix-2.91.0/share`
 - nixpkgs: `/nix/store/r2hk87rfvc5fpfbl2bj64a3x7mcq9f6c-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345923

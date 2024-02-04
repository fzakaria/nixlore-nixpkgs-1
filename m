From: "libewa" <libewa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Running `nixos-rebuild` throws an error about an empty default.nix for the `nixos-23.11` derivation.
Date: Sun, 04 Feb 2024 12:29:54 +0000
Message-ID: <286271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286271
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running `nixos-rebuild` throws an error about an empty default.nix for the `nixos-23.11` derivation.
### Steps To Reproduce
Run `sudo nixos-rebuild dry-activate` or any other `nixos-rebuild` command.
### Expected behavior
NixOS to rebuild and activating the new configuration.

### Additional context
[NixOS config](https://gist.github.com/libewa/a5ede6672114df5c4deed974150301b5)
[Home-Manager `home.nix`](https://gist.github.com/libewa/3169f2fc02aa56a78bae1cdf2231078d)
### Notify maintainers
you probably don't want me to ping every single nixos maintainer

### Metadata
```console
linus@yoga:~/ > nix-shell -p nix-info --run "nix-info -m"           
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.75, NixOS, 23.11 (Tapir), 23.11.3684.f4a8d6d5324c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.3`
error:
       … while calling the 'concatStringsSep' builtin

         at «string»:1:1:

            1| builtins.concatStringsSep ", "
             | ^
            2|                              (map (ch: ch.name)

       … while calling the 'map' builtin

         at «string»:2:31:

            1| builtins.concatStringsSep ", "
            2|                              (map (ch: ch.name)
             |                               ^
            3|                                (import "/nix/var/nix/profiles/per-user/root/channels/manifest.nix"))

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: syntax error, unexpected end of file

       at /nix/store/28gf2417jpqcp0zazn0rh0nqr5xw7g58-env-manifest.nix:1:1:

            1|
             | ^

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286271

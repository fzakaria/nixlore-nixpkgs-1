From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `lib.hiPrio` gets erased after calling `override` or `overrideAttrs`
Date: Sun, 30 Jun 2024 16:57:11 +0000
Message-ID: <323624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323624
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`lib.hiPrio` and related functions update `meta` using [simple merging](https://github.com/NixOS/nixpkgs/blob/cd6602819bb0f13b32d6b923a7c46602ee6591f3/lib/meta.nix#L41-L42).

If a package later has an override applied, though, the updated `meta` is discarded. This can be really surprising, particularly to those less well-versed in nix.

### Steps To Reproduce
Try this in a REPL:
```
(pkgs.lib.hiPrio pkgs.cowsay).meta.priority
# => -10

((pkgs.lib.hiPrio pkgs.cowsay).overrideAttrs { }).meta.priority or "priority is not set"
# => "priority is not set"

# also impacts `override`
((pkgs.lib.hiPrio pkgs.cowsay).override { }).meta.priority or "priority is not set"
# => "priority is not set"
```
### Expected behavior
Functions that "mutate" derivations should do so using `overrideAttrs`, so that later invocations of `overrideAttrs` don't discard information.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.22.0`
 - nixpkgs: `/nix/store/rhg90jpryc286xn9xjy6qjiaap6pjgdc-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323624

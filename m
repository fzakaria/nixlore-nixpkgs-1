From: "thomaseizinger" <thomaseizinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reference to `elixir` is not substitued in `elixir-ls` launch script
Date: Fri, 18 Oct 2024 04:17:47 +0000
Message-ID: <349446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349446
X-GitHub-Login: thomaseizinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I am trying to use `elixir-ls` within `zed` and it fails to launch with:
```
/nix/store/sq172vrw9sai9yqjk2ph44qmrngnjyv5-elixir-ls-0.21.1/lib/launch.sh:108: command not found: elixir
```
That particular line corresponds to this line here in the upstream repository:

https://github.com/elixir-lsp/elixir-ls/blob/3a77d8c899c9dc7f94c9b4345b2eb24f99a62c7c/scripts/launch.sh#L117

And indeed, when I look at what is in my Nix store in that script, I see the following:
```bash
# ... other lines omitted

echo "" | elixir "$SCRIPTPATH/quiet_install.exs" >/dev/null || exit 1
#         ^^^^^^ This fails.

# ... other lines omitted
```
It appears as though the following needs to be extended to also replace this reference to `elixir` with an absolute path:

https://github.com/NixOS/nixpkgs/blob/dc2e0028d274394f73653c7c90cc63edbb696be1/pkgs/development/beam-modules/elixir-ls/default.nix#L57-L60

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install zed from their repository (`zed-editor.url = "github:zed-industries/zed/nightly";` and `zed-editor.packages.${pkgs.system}.default`
2. Install `elixir-ls`
3. Attempt to edit an Elixir file

### Expected behavior

The Elixir language server to get started.

### Screenshots

### Additional context

### Notify maintainers

@ankhers @Br1ght0ne @DianaOlympos @gleber @happysalada @minijackson @yurrriq

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.05 (Uakari), 24.05.20241009.d51c286`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixos-hardware"`
 - nixpkgs: `/nix/store/m1szqwijms610n6325mwjswslha4nd92-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349446

From: "godmaire" <godmaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elixir-ls does not have up-to-date script files
Date: Sun, 24 Dec 2023 23:55:05 +0000
Message-ID: <276573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276573
X-GitHub-Login: godmaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`elixir-ls` introduced a `launch.fish` file and made changes to the `launch.sh` file to support the fish shell in 0.17.0.  Even though I have 0.17.10 installed, the old version of the `launch.sh` file is there and the `launch.fish` file is missing entirely.

```
[nix-shell:/var/home/digyx/dotfiles]$ which elixir-ls | cut -d "/" -f -4 | xargs -I % ls -1 "%/lib"
debugger.bat
debugger.sh
elixir_ls_debugger-0.17.10.ez
elixir_ls_utils-0.17.10.ez
elixir_sense-2.0.0.ez
erl2ex_vendored-0.0.10.ez
erlex_vendored-0.2.6.ez
jason_v-1.4.0.ez
language_server-0.17.10.ez
language_server.bat
language_server.sh
launch.sh
path_glob_vendored-0.1.1.ez
```

If the user has `rtx` installed, then it will attempt to activate the `rtx` config with `fish` even though the current active shell is `sh`, causing the launch to fail.  This was [fixed and closed in v0.17.0](https://github.com/elixir-lsp/elixir-ls/issues/967), but the problem still persists in the nix package.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nix-shell -p elixir-ls`
2. Run `which elixir-ls | cut -d "/" -f -4 | xargs -I % ls -1 "%/lib"`
3. See that the `launch.fish` file is missing
4. Run `which elixir-ls | cut -d "/" -f -4 | xargs -I % cat "%/lib/launch.sh"`
5. Compare the output to the one [here in the 0.17.10 release](https://github.com/elixir-lsp/elixir-ls/blob/v0.17.10/scripts/launch.sh).  Note the case statement near the top (line 16) which determines which shell to relaunch in (if any).  The fish option is missing in the nix version, but it's present in the repository.

### Expected behavior
Files are the same as in the `scripts/` directory of the `elixir-ls` repository
https://github.com/elixir-lsp/elixir-ls/tree/v0.17.10/scripts

### Notify maintainers

@ankhers @Br1ght0ne @DianaOlympos @gleber @happysalada @minijackson @yurrriq 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.7-200.fc39.x86_64, Fedora Linux, 39.20231222.0 (Sericea), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/home/digyx/.nix-defexpr/channels/nixpkgs`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276573

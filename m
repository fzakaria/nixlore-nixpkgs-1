From: "yatesco" <yatesco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: <nix + flake newbie> `prettier` cannot find a plugin installed
Date: Sat, 14 Sep 2024 10:36:36 +0000
Message-ID: <341798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341798
X-GitHub-Login: yatesco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`prettier` can't find the plugin even though `node` can after `nix develop`

I've produce a minimum reproducible example here: https://github.com/yatesco/nix-playground/tree/main/prettier-plug-plugin

### Steps To Reproduce
Steps to reproduce the behavior:
1. create a flake that pulls in `nodePackages.prettier` and `nodePackages.prettier-plugin-toml`
2. `nix develop`
3. run `prettier --with-plugin="prettier-plugin-toml`

### Expected behavior
`prettier` should find it

### Screenshots
```
bash-5.2$ prettier example.toml --check --plugin=prettier-plugin-toml
[error] Cannot find package 'prettier-plugin-toml' imported from /Users/coliny/Dev/nix-playground/prettier-plug-plugin/noop.js
```
### Additional context

**I'm a nix newbie** - it's almost certainly me, not you :-). I've installed `nix` and `nix-darwin` and successfully used `home-brew` to install my home environment.

`node` can find the plugin fine:
```
bash-5.2$ node
Welcome to Node.js v20.15.1.
Type ".help" for more information.
> require ('prettier-plugin-toml')
{
  languages: [
    {
      name: 'TOML',
      aceMode: 'toml',
<snip>
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
❯ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
error:
       … <borked>

         at «none»:0: (source not available)

       … while calling the 'import' builtin

         at «string»:1:18:

            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
             |                  ^

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «none»:0: (source not available)
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341798

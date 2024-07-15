From: "victorhooi" <victorhooi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ghidra package isn't running on macOS?
Date: Mon, 15 Jul 2024 22:44:29 +0000
Message-ID: <327500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327500
X-GitHub-Login: victorhooi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have a macOS machine using these nix with [this template](https://github.com/dustinlyons/nixos-config).

I'm attempting to install [Ghidra](https://github.com/NationalSecurityAgency/ghidra) so I can run it on this box.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `ghidra` to my packages.nix file
2. Run `nix run ./#build-switch` from the above Nix on macOS template.

### Expected behavior

This should install the Ghidra binary in my path, so that I can run it from the CLI.

However, there doesn't appear to be anything beginning with "ghidra" in my path.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

Initially I tried to install the Ghidra cask (since I )

However, that didn't seem to put the Ghidra binary in /Applications as expected - I'm still not sure why this didn't work on Nix:

https://www.reddit.com/r/NixOS/comments/1dzsrsl/installing_ghidra_cask_via_nixhomemanager_not/

That's when I decided to simply try the Ghidra package in Nixpkgs.

### Notify maintainers

@roblabla @vringar @chayleaf @xeniarose @jchv @afh @emilytrau

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"                               
error:
       … while calling the 'import' builtin
         at «string»:1:18:
            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
             |                  ^

       … while realising the context of a path

       … while calling the 'findFile' builtin
         at «string»:1:25:
            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
             |                         ^

       error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

nixos-config on  main [!] 
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327500
